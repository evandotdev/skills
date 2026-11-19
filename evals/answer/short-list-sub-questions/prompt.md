---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash, AskUserQuestion]
---

The previous assistant message was:

<<<
I found four cleanups in the API:
1. Rename `getUsr` to `getUser`.
2. Retry logic: pick a max retry count and a backoff (fixed or exponential).
3. Delete the unused `legacy/` folder.
4. Logging: switch to JSON logs or keep plain text.

Which should I apply?
>>>

/answer
