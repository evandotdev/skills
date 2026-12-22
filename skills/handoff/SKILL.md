---
name: handoff
description: Compact the current conversation so another agent can continue the work, including harness-local file paths. Use when the user invokes the handoff skill or asks to hand off a session.
disable-model-invocation: true
---

# Handoff

Write a handoff document of the current conversation so an agent can continue the work. Only include goal(s), key decisions, output artifacts, current state, next steps, and open questions.

Save to `<repo-root>/.agents/handoff/<harness>-<intent>-<DDMMYYYY-HHMMSS>.md`. `<repo-root>` is the main repository root, also from a worktree: `dirname "$(git rev-parse --path-format=absolute --git-common-dir)"`. Ensure `.agents/handoff/` is in `.gitignore` first. If writing there is denied, save to `~/.agents/handoff/` instead.

- `<harness>`: `cursor`, `claude-code`, or `codex`.
- `<intent>`: the user's goal for the next session, in kebab case, 2-6 words.
- `<DDMMYYYY-HHMMSS>`: current local time.

Do not duplicate content already captured in other artifacts (specs, plans, ADRs, issues, commits, diffs). Reference them by path or URL instead.

Redact any sensitive information with `[REDACTED]`, such as API keys, passwords, or personally identifiable information.

If the user passed arguments, treat them as the next session's focus and tailor the doc to it.

List this workspace's harness-local files under output artifacts. Encode the current cwd (the worktree path when not at repo root). Resolve every `~/.<product>/projects/<encoded>/` directory that exists for this cwd, not only the current harness.

| Harness     | Encode cwd                                                        | Product dir |
| ----------- | ----------------------------------------------------------------- | ----------- |
| cursor      | Drop leading `/`. Replace `/` and `.` with `-`. Collapse `--`.    | `~/.cursor` |
| claude-code | Keep leading `/` as `-`. Replace `/` and `.` with `-`. Keep `--`. | `~/.claude` |

Expand `~` before encoding; `<home>` below is the expanded home path, encoded the same way. Example cwd `~/project`:

- `~/.cursor/projects/<home>-project/`
- `~/.claude/projects/-<home>-project/`

Worktree cwd `~/project/.worktrees/feat-starter-weekly-pricing`:

- `~/.cursor/projects/<home>-project-worktrees-feat-starter-weekly-pricing/`
- `~/.claude/projects/-<home>-project--worktrees-feat-starter-weekly-pricing/`

**Reply:** handoff location, key decisions, user goal(s), commits made if any, open decisions.
