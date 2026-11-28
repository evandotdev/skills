# Delegate

The parent owns the reasoning. Subagents do bulk reads (many files, logs, traces); the parent reads their reports, plus only the files a report leaves open.

- **Model:** the caller's entry in `~/.cursor/rules/kitchen-models.mdc`. A recipe's entry is its file stem.
- **Cursor:** the subagent type the caller names.
- **Claude Code:** an Orca Cursor worker per `/orchestration` at fan-out depth 1 (coordinator only). Orca carries every message between coordinator and worker.

1. Check `orca status --json`. Orca unavailable: report the blocker and continue reading in the parent.
   Cursor workers must run with `--yolo`; `worker-start` has no flag for it. Once per session, ask with the question tool whether Orca **Settings → Agents → Agent permissions** is **Full access**. Not yet: have the user set it before starting workers, else every non-allowlisted command waits for approval.
2. Once per session: `orca orchestration run-create --objective "<task>" --json`.
3. Per subagent: `orca orchestration worker-start --task-title "<title>" --agent cursor --worktree current [--model <model>] --json --spec "<prompt>"`. Every spec adds "Run git as `git -C <worktree> <args>`; no `cd ... &&` chains." A read-only subagent's spec adds "Read-only: do not edit files. Write your return to a report file and send it with `--report-path`."
4. Start every worker, then wait: `orca orchestration check --wait --types worker_done --json`. A worker's output is its report file.
