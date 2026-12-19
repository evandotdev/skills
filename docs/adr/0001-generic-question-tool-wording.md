# Skills say "the question tool", not per-harness tool names

Skills say "ask with the question tool" and let the agent map it to its harness. Only [/answer](../../skills/answer/SKILL.md) names the per-harness tools and the no-tool fallback.

| Harness     | Question tool     | Result                                                              |
| ----------- | ----------------- | ------------------------------------------------------------------- |
| Claude Code | `AskUserQuestion` | Agent maps "the question tool" to it                                |
| Cursor      | `AskQuestion`     | Agent maps "the question tool" to it                                |
| Codex       | Depends on mode   | Ask asynchronously in Default mode or synchronously in Plan mode |
| No tool     | —                 | `/answer` step 5 fallback: numbered list, lettered options, wait    |

Imported skills (Cloudflare, verification skills) keep their own wording.

## Status

accepted

## Considered Options

- Name tools per harness in every skill — rejected; duplicated and drifts (`resolve-merge-conflicts` named only `AskQuestion` and broke in Claude Code).
- Route every question through `/answer` — rejected; `/answer` extracts questions from the last message, a different job.
- Shared `QUESTION-TOOL.md` linked by every skill — rejected; a link per skill for a phrase agents already understand.

## Consequences

- New skills follow this via a line under SKILL GUIDELINES in `CLAUDE.md`.
- Installed skills in `~/.agents/skills/` are copies; run `npx skills add -g .` to pick up edits.
- A new harness with a different tool name needs only an `/answer` edit.
