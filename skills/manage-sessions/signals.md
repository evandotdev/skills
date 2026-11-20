# Signals

How to detect each signal from a session `.jsonl`.

- **Handoff picked up:** the session wrote a `.agents/handoff/*.md` path (Write tool input or shell redirect) and that file no longer exists. `/resume-from-handoff` deletes the doc on pickup.
- **Handoff not picked up:** same path, file still exists.
- **All tasks resolved:** the last TaskCreate/TaskUpdate/TodoWrite state has every item `completed` or `deleted`. No task calls at all: signal absent, not met.
- **Work committed:** a `git commit` command ran and succeeded.
- **Idle:** days since the last entry's timestamp ≥ 14.
- **Open question:** the last assistant text ends with a question to the user, or the last tool call is the question tool with no answer after it.
- **Dirty edits:** file paths from Edit/Write inputs that appear in `git status --porcelain`.
