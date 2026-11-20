---
name: manage-sessions
description: Lists completed agent sessions for the current workspace across harnesses (Claude Code, Cursor, Codex), judged by picked-up handoffs, resolved tasks, commits, and idle time. Use when the user runs /manage-sessions or asks which sessions are done, finished, stale, or safe to close.
---

List completed sessions. Read-only: never move, edit, or delete session files.

# Params

- `start=` / `end=`: dates (`YYYY-MM-DD`) bounding each session's last activity. Default: all history up to yesterday. Sessions active today are always excluded, as is this session.

# Gather

- Repo root: `dirname "$(git rev-parse --path-format=absolute --git-common-dir)"`. Include every worktree from `git worktree list`.
- Resolve every `~/.<product>/projects/<encoded-cwd>/` per [/handoff](../handoff/SKILL.md) for each worktree path. Each `.jsonl` there is one session.
- Keep sessions whose file mtime falls in `start..end`.

# Signals

A session is **completed** when any signal holds and no disqualifier does. See [signals.md](signals.md) for how to detect each.

| Signal                | Disqualifier                                  |
| --------------------- | --------------------------------------------- |
| Handoff picked up     | Last assistant turn ends on an open question  |
| All tasks resolved    | A handoff it wrote still exists (not picked up)|
| Work committed        | A file it edited is still dirty in git status |
| Idle ≥ 14 days        |                                               |

# Judge

1. Pre-filter in the parent with shell and `jq`: handoff paths, task states, commits, idle days, edited files vs `git status --porcelain`. Decide every session the script settles.
2. Ambiguous sessions only (open-question check, mixed signals): fan out per [delegate.md](../cook/delegate.md), ~10 sessions per read-only worker. Each worker returns one line per session: `id | completed yes/no | reason`.
3. Never read full transcripts in the parent; read only worker reports.

**Reply:** table of completed sessions: harness, session id, first user prompt (≤60 chars), last active date, matching signal. Then a count of sessions skipped as not completed, grouped by disqualifier.
