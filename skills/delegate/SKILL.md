---
name: delegate
description: Delegates work to subagents and Orca workers. Picks each worker's agent and model from kitchen-models.mdc, starts read-only or implementation workers, and collects their reports. Use whenever spawning subagents, fanning out work, offloading bulk reads, logs, or implementation to workers, or choosing which model a subagent runs on, even when the user does not say "delegate".
---

# Delegate

The parent owns the reasoning. Subagents do bulk reads (many files, logs, traces); the parent reads their reports, plus only the files a report leaves open.

- **Model:** the caller's entry in `~/.cursor/rules/kitchen-models.mdc`. A recipe's entry is its file stem. No caller entry, or outside a skill: implementation uses the `implement` entry, web browsing and Reddit the `browser` entry, code review the `reviewer` entry.
- **Every harness:** an Orca worker per `/orchestration`, whether the parent is Claude Code, Cursor, Codex, or Grok. Only the main thread starts workers (fan-out depth 1); a worker never starts another Orca worker. Orca carries every message between coordinator and worker.
- **Orca unavailable:** the harness's own subagents, else read in the parent.

1. Check `orca status --json`. Orca unavailable: report the blocker and use the fallback above.
   Cursor workers must run with `--yolo`; `worker-start` has no flag for it. Before the first Cursor worker, the top-level coordinator reads Orca **Settings → Agents → Agent permissions** for Cursor:

   ```sh
   sqlite3 -readonly ~/Library/Application\ Support/orca/profiles/local-default/profile-state.db "select coalesce(json_extract(payload,'$.agentPermissionOverrides.cursor'), json_extract(payload,'$.agentPermissionDefault')) from profile_state_documents where domain='settings'"
   ```

   `full-access`: proceed without asking. Any other value, or the query fails: ask with the question tool whether it is **Full access**. Not yet: have the user set it before starting workers, else every non-allowlisted command waits for approval.
2. Once per session, top-level coordinator only: `orca orchestration run-create --objective "<task>" --json`. A worker starting workers passes `--parent <its task id>` instead.
3. Per subagent: `orca orchestration worker-start --task-title "<title>" <agent> --worktree current --json --spec-file <prompt file>`. Write each prompt to a file; quoted `--spec` text with `;` pushes the command into the sandbox. `<agent>` from the entry: each key is an Orca agent id (`cursor`, `claude`, `codex`, `grok`, ...) and its value a model, with `-<effort>` appended for agents that take effort. Take the first key the entry lists: `<id>: <model>-<effort>` gives `--agent <id> --model <model> --effort <effort>`. No entry gives `--agent cursor`. Every spec adds "Run git as `git -C <worktree> <args>`; no `cd ... &&` chains." Every spec also adds "No user is present. Decide open questions with the recommended answer and list each under key decisions in the report; ask the coordinator through Orca only when blocked." A read-only subagent's spec adds "Read-only: do not edit files. Write your return to a report file and send it with `--report-path`."
4. Start every worker, then wait: `orca orchestration check --wait --types worker_done --json`. A worker's output is its report file.

**Reply:** each worker started, its report path, and any blocker.
