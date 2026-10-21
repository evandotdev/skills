---
name: answer
description: Extracts the open questions from the last assistant message and walks the user through answering them with an interactive question UI. Use when the user runs /answer or says to answer your questions.
---

# Answer

1. Read the last assistant message. List every question it asks the user, including implicit ones ("should I...", "which...", "want me to..."). Skip rhetorical questions. If none, say so and stop.
2. Turn each into a question with 2-4 mutually exclusive options. Put your recommended option first and mark it "(Recommended)". Use `multiSelect` only when options are not exclusive. Do not add an "Other" option; the UI provides it.
3. Ask with the interactive question tool: `AskUserQuestion` in Claude Code, `AskQuestion` in Cursor. Send at most 4 questions per call; batch the rest in order. Put dependent questions in a later call.
4. If no question tool exists, print a numbered list with lettered options and wait for a reply.
5. Restate the answers in one short list, then continue the original task with them.
