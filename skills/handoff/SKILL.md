---
name: handoff
description: Compact the current conversation so another agent can continue the work. Use when the user runs /handoff or asks to hand off a session.
disable-model-invocation: true
---

# Handoff

Write a handoff document of the current conversation so an agent can continue the work. Only include goal(s), key decisions made, output artifacts, current state, next steps, and open questions.

Save to `<repo-root>/.agents/tmp/<harness>-<chat_uuid>.md`. Ensure `.agents/tmp/` is in `.gitignore` first.

- `<harness>`: `cursor`, `claude-code`, or `codex`.
- `<chat_uuid>`: the current chat ID. If unknown, use the current ISO8601 timestamp.

Do not duplicate content already captured in other artifacts (specs, plans, ADRs, issues, commits, diffs). Reference them by path or URL instead.

Redact any sensitive information with `[REDACTED]`, such as API keys, passwords, or personally identifiable information.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the doc accordingly.

**Reply:** handoff location, key decisions made, user goal(s), commits made if any, open decisions.
