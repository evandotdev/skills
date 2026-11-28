---
name: delegate
description: Delegates work to subagents and Orca workers. Picks each worker's agent and model from kitchen-models.mdc, starts read-only or implementation workers, and collects their reports. Use whenever spawning subagents, fanning out work, offloading bulk reads, logs, or implementation to workers, or choosing which model a subagent runs on, even when the user does not say "delegate".
---

# Delegate

The parent owns the reasoning. Subagents do bulk reads (many files, logs, traces); the parent reads their reports, plus only the files a report leaves open.

- **Model:** the caller's entry in `~/.cursor/rules/kitchen-models.mdc`. A recipe's entry is its file stem. No caller entry, or outside a skill: implementation uses the `implement` entry, web browsing and Reddit the `browser` entry, code review the `reviewer` entry.
- **Cursor:** the subagent type the caller names.
- **Claude Code:** an Orca worker per `/orchestration`. Workers may start workers per this skill, up to Orca's fan-out depth. Orca carries every message between coordinator and worker.

1. Check `orca status --json`. Orca unavailable: report the blocker and continue reading in the parent.
   Cursor workers must run with `--yolo`; `worker-start` has no flag for it. Once per session, the top-level coordinator asks with the question tool whether Orca **Settings → Agents → Agent permissions** is **Full access**. Not yet: have the user set it before starting workers, else every non-allowlisted command waits for approval.
2. Once per session, top-level coordinator only: `orca orchestration run-create --objective "<task>" --json`. A worker starting workers passes `--parent <its task id>` instead.
3. Per subagent: `orca orchestration worker-start --task-title "<title>" <agent> --worktree current --json --spec-file <prompt file>`. Write each prompt to a file; quoted `--spec` text with `;` pushes the command into the sandbox. `<agent>` from the entry: a `cursor` value gives `--agent cursor --model <cursor>`; else a `claude` value `<alias>-<effort>` gives `--agent claude --model <alias> --effort <effort>`; neither gives `--agent cursor`. Every spec adds "Run git as `git -C <worktree> <args>`; no `cd ... &&` chains." A read-only subagent's spec adds "Read-only: do not edit files. Write your return to a report file and send it with `--report-path`."
4. Start every worker, then wait: `orca orchestration check --wait --types worker_done --json`. A worker's output is its report file.

**Reply:** each worker started, its report path, and any blocker.
