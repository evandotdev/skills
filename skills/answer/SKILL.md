---
name: answer
description: Extracts the open questions from the last assistant message and walks the user through answering them with an interactive question UI. Use when the user invokes the answer skill or says to answer your questions.
---

# Answer

1. Read the last assistant message. List every question it asks the user, including implicit ones ("should I...", "which...", "want me to..."). Skip rhetorical questions. If none, say so and stop.
2. Read each line of the message. A line or nested item (a., b.) that holds its own choice ("pick one", "X or Y?", "pick a value (5s, 10s)") is a sub-question. Start its text with `#<item number> (<short topic>)`, e.g. `#2 (retries / backoff)`. When a list item only groups nested sub-questions, ask the sub-questions and drop the grouping item. Questions with no nested choice stay plain.
3. Turn each question and sub-question into a question with up to 4 mutually exclusive options. Put your recommended option first and mark it "(Recommended)". Use `multiSelect` only when options are not exclusive. Do not add an "Other" option; the UI provides it.
4. Ask with the question tool. Keep each parent with its sub-questions when they fit. Wait for answers before sending the next batch.
   - Codex Default mode: call `request_user_input_async`. Keep the turn open until the user replies. The tool's acknowledgment is not an answer.
   - Codex Plan mode: call `request_user_input` with up to 3 questions and 2 or 3 options each.
   - Claude Code: call `AskUserQuestion`. Cursor: call `AskQuestion`.
   - Send up to 4 questions per call unless the tool allows fewer. If the tool lacks `multiSelect`, split independent choices into yes/no questions.
5. If no question tool exists, print a numbered list with lettered options and wait for a reply.
6. Drop answers to sub-questions whose item went unselected in the parent. Restate the rest in one short list, then continue the original task with them.
