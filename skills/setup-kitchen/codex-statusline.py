"""A Codex statusline provider using newline-delimited MCP over stdio."""

import json
import os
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
    "description": "Show model, usage, workspace, and permissions in a footer of up to three lines.",
    "inputSchema": {"type": "object", "properties": {}},
    "_meta": {
        "openai/ui": {"entrypoints": [{"type": "statusline", "resourceUri": URI}]}
    },
}


THREAD_NAME_LIMIT = 30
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


def rollout_catalog(rollout):
    try:
        with open(rollout, "rb") as records:
            records.seek(max(0, os.fstat(records.fileno()).st_size - 16 * 1024 * 1024))
            for line in reversed(records.readlines()):
                if b'"world_state"' not in line:
                    continue
                try:
                    record = json.loads(line)
                except (ValueError, UnicodeError):
                    continue
                if record.get("type") != "world_state":
                    continue
                tools = record.get("payload", {}).get("state", {}).get("tools")
                if isinstance(tools, dict):
                    sizes = [len(key) + len(value) for key, value in tools.items()
                             if key.startswith("mcp__") and isinstance(value, str)]
                    return len(sizes), sum(sizes)
    except OSError:
        return None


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
                   WHERE edge.parent_thread_id = ? AND child.archived = 0 AND edge.status = 'open'""",
                (thread_id,),
            ).fetchone()
    except sqlite3.Error:
        return None
    return rollout_catalog(row[0]), agents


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
    name = model.get("id") or model.get("display_name") or "Codex"
    if name.lower().startswith("gpt-"):
        version, _, family = name[4:].lower().partition("-")
        name = f"{family}-{version}" if family else version
    effort = model.get("reasoning_level")
    headline = [(f"{name}-{effort}" if effort else name, "status-model")]
    context_usage = thread.get("usage", {}).get("context", {})
    context = context_usage.get("used_percentage")
    if context is not None:
        headline.append((f"ctx:{context:.0f}%", "status-usage"))

    limits = (state.get("account") or {}).get("rate_limits") or []
    codex_limits = [item for item in limits if item.get("limit_id") == "codex"]
    windows = {}
    for item in codex_limits:
        for slot, default_minutes in (("primary_limit", 300), ("secondary_limit", 10080)):
            if (window := item.get(slot)) and window.get("used_percent") is not None:
                minutes = window.get("window_minutes") or default_minutes
                windows.setdefault(minutes, window)

    usage = []
    countdowns = []
    for minutes, label in ((300, "5h"), (10080, "7d")):
        window = windows.get(minutes)
        if window is None:
            if minutes == 300:
                usage.append(("5h:—", "status-metadata"))
            continue
        usage.append((f"{label}:{window['used_percent']:.0f}%", "status-limit"))
        if (reset := window.get("resets_at")) is not None:
            countdowns.append(reset_countdown(reset))
    if countdowns:
        usage.append((f"(in {'/'.join(countdowns)})", "status-limit"))

    thread_id = thread.get("id")
    metrics = cached(("thread", thread_id), 5, thread_metrics, thread_id) if thread_id else None
    agents = None
    if metrics:
        catalog, agents = metrics
        if catalog:
            count, characters = catalog
            mcp = f"✔{count}mcps"
            if window_size := context_usage.get("context_window_size"):
                share = characters / 4 / window_size * 100
                mcp += f" (ctx:{share:.0f}%)"
            headline.append((mcp + " err:—", "status-metadata"))

    cwd = thread.get("workspace", {}).get("cwd")
    workspace = []
    if cwd:
        home = os.path.expanduser("~")
        path = "~" + cwd[len(home):] if cwd == home or cwd.startswith(home + "/") else cwd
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
    approval = thread.get("approval") or {}
    mode = permissions or approval.get("policy")
    if mode == "Workspace":
        mode = "ws"
    if approval.get("reviewer") in ("auto-review", "auto_review"):
        mode = f"{mode} · auto-review" if mode else "auto-review"
    permissions = f"⏵⏵ {mode}" if mode else ""
    if agents:
        count = f"← {agents} agent{'s' if agents != 1 else ''}"
        permissions = " · ".join(filter(None, (permissions, count)))
    account = "t***n@gmail.com"
    fast_label = f"fast: {fast}"
    thread_name = thread.get("name")
    if thread_name and len(thread_name) > THREAD_NAME_LIMIT:
        thread_name = thread_name[:THREAD_NAME_LIMIT - 1].rstrip() + "…"
    def joined(items, separator=" | "):
        fields = []
        for value, color in items:
            if fields:
                fields.append((separator, "status-metadata"))
            fields.append((value, color))
        return fields

    summary = joined(headline)
    if usage:
        summary += [(" | ", "status-metadata")] + joined(usage, " ")
    details = joined(workspace, " ")
    if thread_name:
        if details:
            details.append((" | ", "status-metadata"))
        details.append((thread_name, "status-thread"))
    modes = [(permissions, "status-mode")] if permissions else []
    modes.extend([(account, "status-metadata"), (fast_label, "status-mode")])
    rows = [row for row in (summary, details, joined(modes)) if row]
    if not state.get("app", {}).get("cli_version"):
        return "\n".join("".join(value for value, _ in row) for row in rows)

    children = [
        {
            "type": "text",
            "props": {"preserveWhitespace": True},
            "children": [colored(value, color) for value, color in row],
        }
        for row in rows
    ]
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
