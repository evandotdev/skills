---
name: resume-from-handoff
description: Find a handoff document written by the handoff skill and continue the session from it. Use when the user invokes the resume-from-handoff skill or asks to resume from a handoff.
disable-model-invocation: true
---

# Resume from handoff

1. Find handoff docs (`*.md`) in both directories:
   - `<repo-root>/.agents/handoff/`, where `<repo-root>` is `dirname "$(git rev-parse --path-format=absolute --git-common-dir)"`.
   - `~/.agents/handoff/`
2. Pick the doc:
   - If the user passed arguments, match them against file names and goals.
   - Exactly one doc: use it.
   - Otherwise list docs newest first, with path, mtime, and first goal line. Ask the user to pick.
   - None found: tell the user and stop.
3. Read the doc and every artifact it references. Verify the stated current state still holds (branch, files, commits). Report any drift.
4. Delete the doc, unless you are a dispatched Orca worker (the coordinator deletes it). A handoff is read once, and its content is now in this session.
5. Summarize goal, current state, and next step. Continue with the next step unless the doc lists open questions for the user. Ask those first.

**Reply:** handoff path, goal, current state, drift found, next step.
