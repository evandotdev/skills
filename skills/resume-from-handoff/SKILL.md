---
name: resume-from-handoff
description: Find a handoff document written by /handoff and continue the session from it. Use when the user runs /resume-from-handoff or asks to resume from a handoff.
disable-model-invocation: true
---

# Resume from handoff

1. Find handoff docs (`*.md`) in both directories:
   - `<repo-root>/.agents/handoff/`, where `<repo-root>` is resolved as in [handoff](../handoff/SKILL.md).
   - `~/.agents/handoff/`
2. Pick the doc:
   - If the user passed arguments, match them against file names and goals.
   - Exactly one unconsumed doc: use it.
   - Otherwise list docs newest first, with path, mtime, first goal line, and consumed marker. Ask the user to pick.
   - None found: tell the user and stop.
3. Read the doc and every artifact it references. Verify that the stated current state still holds (branch, files, commits). Report any drift.
4. Insert this line at the top of the doc, then a blank line. Keep the rest unchanged. Do not move or delete the doc.

   `Consumed by <harness> at <DDMMYYYY-HHMMSS>`

   `<harness>`: `cursor`, `claude-code`, or `codex`. Use local time.
5. Summarize goal, current state, and next step. Continue with the next step unless the doc lists open questions for the user. Ask those first.

**Reply:** handoff path, goal, current state, drift found, next step.
