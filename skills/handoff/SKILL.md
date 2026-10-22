---
name: handoff
description: Compact the current conversation so another agent can continue the work, including harness-local file paths. Use when the user runs /handoff or asks to hand off a session.
disable-model-invocation: true
---

# Handoff

Write a handoff document of the current conversation so an agent can continue the work. Only include goal(s), key decisions made, output artifacts, current state, next steps, and open questions.

Save to `<repo-root>/.agents/handoff/<harness>-<intent>-<DDMMYYYY-HHMMSS>.md`. `<repo-root>` is the main repository root, also from a worktree: `dirname "$(git rev-parse --path-format=absolute --git-common-dir)"`. Ensure `.agents/handoff/` is in `.gitignore` first.

- `<harness>`: `cursor`, `claude-code`, or `codex`.
- `<intent>`: the user's goal for the next session, in kebab case, 2-6 words.
- `<DDMMYYYY-HHMMSS>`: current local time.

Do not duplicate content already captured in other artifacts (specs, plans, ADRs, issues, commits, diffs). Reference them by path or URL instead.

Redact any sensitive information with `[REDACTED]`, such as API keys, passwords, or personally identifiable information.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the doc accordingly.

List this workspace's harness-local files under output artifacts. Encode the current cwd (the worktree path when not at repo root). Resolve every `~/.<product>/projects/<encoded>/` directory that exists for this cwd, not only the current harness.

| Harness     | Encode cwd                                                        | Product dir |
| ----------- | ----------------------------------------------------------------- | ----------- |
| cursor      | Drop leading `/`. Replace `/` and `.` with `-`. Collapse `--`.    | `~/.cursor` |
| claude-code | Keep leading `/` as `-`. Replace `/` and `.` with `-`. Keep `--`. | `~/.claude` |

Example cwd `/Users/jarvis/personal/project`:

- `~/.cursor/projects/Users-jarvis-personal-project/`
- `~/.claude/projects/-Users-jarvis-personal-project/`

Worktree cwd `.../project/.worktrees/feat-starter-weekly-pricing`:

- `~/.cursor/projects/Users-jarvis-personal-project-worktrees-feat-starter-weekly-pricing/`
- `~/.claude/projects/-Users-jarvis-personal-project--worktrees-feat-starter-weekly-pricing/`

**Reply:** handoff location, key decisions made, user goal(s), commits made if any, open decisions.
