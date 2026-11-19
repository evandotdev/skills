---
name: answer
description: Extracts the open questions from the last assistant message and walks the user through answering them with an interactive question UI. Use when the user runs /answer or says to answer your questions.
---

# Answer

1. Read the last assistant message. List every question it asks the user, including implicit ones ("should I...", "which...", "want me to..."). Skip rhetorical questions. If none, say so and stop.
2. Read each line of the message. A line or nested item (a., b.) that holds its own choice ("pick one", "X or Y?", "pick a value (5s, 10s)") is a sub-question. Start its text with `#<item number> (<short topic>)`, e.g. `#2 (retries / backoff)`. When a list item only groups nested sub-questions, ask the sub-questions and drop the grouping item. Questions with no nested choice stay plain.
3. Turn each question and sub-question into a question with up to 4 mutually exclusive options. Put your recommended option first and mark it "(Recommended)". Use `multiSelect` only when options are not exclusive. Do not add an "Other" option; the UI provides it.
4. Ask with the interactive question tool: `AskUserQuestion` in Claude Code, `AskQuestion` in Cursor. Send each parent and its sub-questions in the same call, so the user answers them together. Send at most 4 questions per call; when more remain, batch them in order in later calls.
5. If no question tool exists, print a numbered list with lettered options and wait for a reply.
6. Drop answers to sub-questions whose item went unselected in the parent. Restate the rest in one short list, then continue the original task with them.
