"""A Codex statusline provider using newline-delimited MCP over stdio."""

import json
import os
import re
import sqlite3
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor
from contextlib import closing
from pathlib import Path


URI = "ui://multiline/footer"
TOOL = {
    "name": "statusline",
    "title": "Multiline",
    "description": "Show model, usage, workspace, and permissions in a four-line footer.",
    "inputSchema": {"type": "object", "properties": {}},
    "_meta": {
        "openai/ui": {"entrypoints": [{"type": "statusline", "resourceUri": URI}]}
    },
}


pool = ThreadPoolExecutor(max_workers=2)
cache = {}


def cached(key, seconds, fn, *args):
    now = time.monotonic()
    value, deadline, job = cache.get(key, (None, 0, None))
    if job and job.done():
        value, job = job.result(), None
    if not job and now >= deadline:
        job = pool.submit(fn, *args)
        deadline = now + seconds
    if len(cache) >= 64 and key not in cache:
        cache.pop(next(iter(cache)))
    cache[key] = value, deadline, job
    return value


def run(cwd, *args):
    try:
        return subprocess.check_output(args, cwd=cwd, stderr=subprocess.DEVNULL,
                                       stdin=subprocess.DEVNULL, timeout=4, text=True).strip()
    except (OSError, subprocess.SubprocessError, UnicodeError):
        return ""


def git_info(cwd):
    branch = run(cwd, "git", "branch", "--show-current")
    if not branch:
        branch = run(cwd, "git", "rev-parse", "--short", "HEAD")
    stats = run(cwd, "git", "diff", "--no-ext-diff", "--numstat", "HEAD", "--")
    pairs = [line.split("\t")[:2] for line in stats.splitlines()]
    adds, dels = [sum(int(n) for n in col if n.isdecimal()) for col in zip(*pairs)] if pairs else (0, 0)
    return branch, adds, dels


# Match literal Code Mode calls without evaluating JavaScript. Treat quoted
# strings as tokens so brackets or status-like text in step names are ignored.
JS_STRING = r"""(?:"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|`(?:\\.|[^`\\])*`)"""
CODE_PLAN = re.compile(
    rf"""\btools\.update_plan\s*\(\s*\{{\s*(?:(?:{JS_STRING}|[^'"\x60{{}}])*?,\s*)?
         (?:plan|"plan"|'plan')\s*:\s*\[((?:{JS_STRING}|[^\]'"\x60])*)\]""",
    re.VERBOSE,
)
PLAN_STATUS = re.compile(
    rf"""(?:\{{|,)\s*(?:status|"status"|'status')\s*:\s*["'](pending|in_progress|completed)["']|{JS_STRING}"""
)


def plan_updates(call):
    if call.get("type") == "custom_tool_call" and call.get("name") == "exec":
        for match in CODE_PLAN.finditer(call.get("input") or ""):
            plan = match[1]
            statuses = [item[1] for item in PLAN_STATUS.finditer(plan) if item[1]]
            if statuses or not plan.strip():
                yield statuses
    elif call.get("type") == "function_call" and call.get("name") == "update_plan":
        try:
            plan = json.loads(call["arguments"])["plan"]
            statuses = [step["status"] for step in plan]
        except (KeyError, TypeError, ValueError):
            return
        if all(status in ("pending", "in_progress", "completed") for status in statuses):
            yield statuses


def rollout_metrics(rollout):
    """Read the latest MCP namespace catalog and to-do list for the thread."""
    catalog = None
    progress = None
    try:
        with open(rollout, "rb") as records:
            # Skip large histories so a refresh cannot monopolize a worker.
            if os.fstat(records.fileno()).st_size > 16 * 1024 * 1024:
                return None, None
            for line in records:
                if b'"world_state"' not in line and b'update_plan' not in line:
                    continue
                try:
                    record = json.loads(line)
                except (ValueError, UnicodeError):
                    continue
                if record.get("type") == "world_state":
                    tools = record.get("payload", {}).get("state", {}).get("tools")
                    if isinstance(tools, dict):
                        catalog = tools
                elif record.get("type") == "response_item":
                    call = record.get("payload", {})
                    for statuses in plan_updates(call):
                        progress = (statuses.count("completed"), len(statuses)) if statuses else None
    except OSError:
        return None, None
    if catalog is None:
        return None, progress
    namespaces = {
        name: description for name, description in catalog.items()
        if name.startswith("mcp__") and isinstance(description, str)
    }
    catalog_size = len(namespaces), sum(len(name) + len(text) for name, text in namespaces.items())
    return catalog_size, progress


def thread_metrics(thread_id):
    codex_home = Path(os.environ.get("CODEX_HOME") or Path.home() / ".codex").absolute()
    database = (codex_home / "state_5.sqlite").as_uri()
    try:
        with closing(sqlite3.connect(database + "?mode=ro", uri=True, timeout=0.2)) as db:
            row = db.execute(
                "SELECT rollout_path FROM threads WHERE id = ?", (thread_id,)
            ).fetchone()
            if row is None:
                return None
            agents, = db.execute(
                """SELECT count(*) FROM thread_spawn_edges AS edge
                   JOIN threads AS child ON child.id = edge.child_thread_id
                   WHERE edge.parent_thread_id = ? AND child.archived = 0""",
                (thread_id,),
            ).fetchone()
    except sqlite3.Error:
        return None
    catalog, progress = rollout_metrics(row[0])
    return catalog, agents, progress


def reset_countdown(timestamp):
    minutes = max(0, int((timestamp - time.time() + 59) // 60))
    hours, minutes = divmod(minutes, 60)
    days, hours = divmod(hours, 24)
    if days:
        return f"{days}d{hours}h"
    return f"{hours}h{minutes:02d}m" if hours else f"{minutes}m"


def colored(value, color, **props):
    return {"type": "text", "props": {"color": color, **props}, "children": [value]}


def render(state):
    thread = state.get("thread", {})
    model = thread.get("model", {})
    name = model.get("display_name") or model.get("id") or "Codex"
    effort = model.get("reasoning_level")
    headline = [(f"{name} ({effort})" if effort else name, "status-model")]
    context_usage = thread.get("usage", {}).get("context", {})
    context = context_usage.get("used_percentage")
    if context is not None:
        headline.append((f"ctx: {context:.0f}%", "status-usage"))

    limits = (state.get("account") or {}).get("rate_limits") or []
    codex_limits = [item for item in limits if item.get("limit_id") == "codex"]
    windows = {}
    for item in codex_limits:
        for slot, default_minutes in (("primary_limit", 300), ("secondary_limit", 10080)):
            if (window := item.get(slot)) and window.get("used_percent") is not None:
                minutes = window.get("window_minutes") or default_minutes
                windows.setdefault(minutes, window)

    for minutes, label in ((300, "5h"), (10080, "7d")):
        window = windows.get(minutes)
        if window is None:
            if minutes == 300:
                headline.append(("5h: —", "status-metadata"))
            continue
        field = f"{label}: {window['used_percent']:.0f}%"
        if (reset := window.get("resets_at")) is not None:
            field += f" (in {reset_countdown(reset)})"
        headline.append((field, "status-limit"))

    thread_id = thread.get("id")
    metrics = cached(("thread", thread_id), 5, thread_metrics, thread_id) if thread_id else None
    agents = None
    task = "-/-"
    if metrics:
        catalog, agents, progress = metrics
        if progress:
            completed, total = progress
            task = f"{completed}/{total}"
        if catalog:
            count, characters = catalog
            mcp = f"{count} MCP{'s' if count != 1 else ''}"
            if window_size := context_usage.get("context_window_size"):
                share = characters / 4 / window_size * 100
                mcp += f" (~{share:.1f}% ctx)"
            headline.append((mcp, "status-metadata"))
    headline.insert(1, (f"Task {task}", "status-progress"))

    cwd = thread.get("workspace", {}).get("cwd")
    workspace = []
    if cwd:
        home = os.path.expanduser("~")
        path = "~" + cwd[len(home):] if cwd == home or cwd.startswith(home + "/") else cwd
        parts = path.split("/")
        # Keep the first directory and the destination recognizable.
        start = 2 if parts[0] in ("", "~") else 1
        parts[start:-1] = [part[:3] for part in parts[start:-1]]
        path = "/".join(parts)
        info = cached(cwd, 5, git_info, cwd)
        if info and info[0]:
            branch, adds, dels = info
            workspace = [
                (branch, "status-branch"),
                (path, "status-path"),
                (f"+{adds}", "green"),
                (f"-{dels}", "red"),
            ]
        else:
            workspace = [(path, "status-path")]

    model_tier = model.get("service_tier")
    fast = "on" if model_tier in ("fast", "priority") else "off"
    permissions = (thread.get("permissions") or {}).get("display_name")
    if agents is not None:
        count = f"← {agents} agent{'s' if agents != 1 else ''}"
        permissions = " · ".join(part for part in (permissions, count) if part)
    approval = thread.get("approval") or {}
    approval_policy = approval.get("policy")
    if approval_policy:
        reviewer = approval.get("reviewer")
        if approval_policy == "on-request" and reviewer in ("auto-review", "auto_review"):
            approval_label = "Approve for me (auto-review)"
        else:
            approval_label = f"approval: {approval_policy}"
            if reviewer:
                approval_label += f" ({reviewer})"
        permissions = " · ".join(part for part in (approval_label, permissions) if part)
    account = "t***n@gmail.com"
    fast_label = f"fast: {fast}"
    thread_name = thread.get("name")
    if not state.get("app", {}).get("cli_version"):
        rows = [
            " | ".join([*(value for value, _ in headline), *([thread_name] if thread_name else [])]),
            " ".join(value for value, _ in workspace),
            f"{account} | {fast_label}",
            permissions,
        ]
        return "\n".join(row for row in rows if row)

    fields = []
    for value, color in headline:
        if fields:
            fields.append(colored(" | ", "status-metadata"))
        fields.append(colored(value, color))
    summary = {"type": "text", "props": {"preserveWhitespace": True}, "children": fields}
    top = summary
    if thread_name:
        top = {
            "type": "row",
            "props": {"gap": 2, "justify": "between"},
            "children": [summary, colored(thread_name, "status-thread")],
        }

    children = [top]
    if workspace:
        children.append({
            "type": "row",
            "props": {"gap": 1},
            "children": [colored(value, color) for value, color in workspace],
        })
    children.append({
        "type": "row",
        "props": {"gap": 1},
        "children": [
            colored(account, "status-metadata"),
            colored("|", "status-metadata"),
            colored(fast_label, "status-mode"),
        ],
    })
    if permissions:
        children.append(colored(permissions, "status-mode"))
    return {"type": "col", "props": {"gap": 0}, "children": children}


def respond(method, params):
    if method == "initialize":
        return {
            "protocolVersion": "2025-06-18",
            "capabilities": {"tools": {}, "resources": {}},
            "serverInfo": {"name": "multiline", "version": "1.0"},
        }
    if method == "ping":
        return {}
    if method == "tools/list":
        return {"tools": [TOOL]}
    if method == "tools/call":
        if params.get("name") != TOOL["name"]:
            raise ValueError("Unknown tool name")
        return {
            "content": [{"type": "text", "text": f"The statusline resource is {URI}."}]
        }
    if method == "resources/list":
        return {
            "resources": [
                {"name": "footer", "uri": URI, "mimeType": "application/json"}
            ]
        }
    if method == "resources/templates/list":
        return {"resourceTemplates": []}
    if method == "resources/read":
        if params.get("uri") != URI:
            raise ValueError("Unknown resource URI")
        state = params.get("_meta", {}).get("com.openai/codex-statusline-state", {})
        return {
            "contents": [
                {
                    "uri": URI,
                    "mimeType": "application/json",
                    "text": json.dumps(render(state), ensure_ascii=False),
                }
            ]
        }
    raise KeyError(method)


def main():
    for line in sys.stdin.buffer:
        reply = {"jsonrpc": "2.0", "id": None}
        try:
            request = json.loads(line)
            if not isinstance(request, dict) or not isinstance(
                request.get("method"), str
            ):
                reply["error"] = {"code": -32600, "message": "Invalid request"}
            elif "id" not in request:
                continue
            else:
                reply["id"] = request["id"]
                reply["result"] = respond(request["method"], request.get("params", {}))
        except json.JSONDecodeError:
            reply["error"] = {"code": -32700, "message": "Parse error"}
        except KeyError:
            reply["error"] = {"code": -32601, "message": "Method not found"}
        except (TypeError, ValueError, AttributeError):
            reply["error"] = {"code": -32602, "message": "Invalid parameters"}
        print(json.dumps(reply), flush=True)


if __name__ == "__main__":
    main()
