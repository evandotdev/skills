---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash, AskUserQuestion]
---

The previous assistant message was:

<<<
I found four issues in the billing service:
1. Retries: it retries failed charges 3 times; the docs say 5. Pick one.
2. Logging: card last-4 digits are logged at INFO. Drop the field or mask it?
3. Dead code: `legacy_invoice.py` has no callers. Delete it.
4. Timeouts: the Stripe client has no timeout. Pick a value (5s, 10s, 30s).
Which should I fix?
>>>

/answer
