---
name: retro
description: Runs a retro on a finished session by calling /learn-harness, /learn-copy, and /learn-taste, then merges their proposals into one list to pick from. Use when the user runs /retro, asks for a retro or post-mortem of a session, or wants to capture what a session taught about the harness, copy, and design at once. Prefer it over a single /learn-* skill when the session touched more than one of those.
---

# Retro

Proposes only; edits nothing until the user picks.

1. Pick the session per [/learn-harness](../learn-harness/SKILL.md): the current one by default, or a named session's log.
2. Run each review on that session and collect its candidates. Skip each review's own question and apply steps, so the user answers once:
   - `/learn-harness` always.
   - `/learn-copy` when the session wrote user-facing text.
   - `/learn-taste` when the session changed UI. Not installed: skip it and point to `/setup-kitchen`.
3. Merge into one numbered list, most severe first. Drop duplicates that target the same file or rule; keep the more specific one. Tag each with its source skill.
4. Ask with the question tool which to apply. Apply each pick per its source skill's rules.

**Reply:** reviews run or skipped with reason, merged candidates with source tags, which were applied.
