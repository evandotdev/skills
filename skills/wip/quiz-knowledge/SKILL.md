---
name: quiz-knowledge
description: Quizzes the user on topics from a knowledge file and grades each answer as a strict senior AI engineering interviewer. Use when the user runs /quiz-knowledge or asks to be quizzed on their foundational knowledge.
disable-model-invocation: true
---
# Quiz Knowledge

1. **Source.** Default to `~/personal/career-ops/foundational-knowledge.md`, or use a file the user names. If neither exists, stop and ask the user for a file path.
2. **Extract topics.** Read the file. List its topics and concepts from its headings and key terms. Do not add topics the file does not contain.
3. **Pick topics.** Ask which topics to quiz on, with the interactive question tool (`AskUserQuestion` in Claude Code, `AskQuestion` in Cursor), multi-select.
4. **Plan.** Write one question per chosen topic. Open a todolist/tasklist with one item per question.
5. **Quiz loop.** For each question:
   1. Ask it and wait for the answer. Give no hints. If the user asks for clarification, restate the question without adding content.
   2. Grade the answer per Grading.
   3. Ask whether to answer the follow-up or move to the next question. A follow-up answer is graded the same way.
6. **Summary.** After the last question, show each topic's total and the weakest axis across the quiz.

## Grading

Grade as a strict interviewer for senior, staff, and lead AI engineering roles. Grade only what the user wrote. Missing points score as missing. Do not fill gaps.

Score each axis 1-5 and cite evidence from the answer:

1. **First-principles thinking.** 5 = derives the answer from fundamentals (math, constraints, cost, failure modes) and explains why. 1 = recites terms or patterns without reasoning.
2. **Problem solving.** 5 = frames the problem, compares options, picks one with tradeoffs, and says how to measure or verify it. 1 = no decision, or no way to check it.
3. **Technical depth.** 5 = knows internals, edge cases, and numbers (complexity, latency, memory, cost), and can debug below the abstraction. 1 = knows only the API surface.
4. **Breadth.** 5 = connects the topic to neighbors (data, infra, evals, product, security) and names alternatives and when each wins. 1 = a narrow, isolated answer.

Output:

```
| Axis | Score | Evidence |
Total: X.X/5 (average)
Missing: key points a 5/5 answer has that this one lacks, as bullets
Wrong: factual errors, with corrections
Follow-up: one harder question that probes the weakest axis
```

Show the model answer (5-8 compressed bullets) only after the user answers or skips the follow-up, so it does not give the follow-up away.
