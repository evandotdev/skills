---
name: self-improve
description: Audits this library's own skills for reusable skills and principles that would improve them, ranks each candidate's expected improvement 0-100, and states whether it steers an agent away from or towards the right direction. Use when the user invokes the self-improve skill or asks which skills or principles should be applied to existing skills.
---

- /how over skills used in this agent environment. Do not include skills managed via `pnpx skills ls` or plugin skills. Only from ~/repos/skills (local) or evandotdev/skills (remote)
and answer each question in that repo's `docs/thoughts.md` for every candidate. Never edit that file.
- Never make a `principle-*` skill a target. Principles appear only in the skill(s)/principle(s) column.

1. Which reusable skills/principles can be applied to existing skills in order to improve performance? Propose candidates, and state your reasoning
2. For each candidate, what would be the improvement in skill performance? rank 0-100 the expected improvement in skill performance
3. Based on your reasoning, and what the skill does and what it hopes to achieve, would the proposed change steer an agent away or towards the right direction. State  your thoughts & reasoning on steering direction


Report your findings in a table, 

| target(s) | skill(s)/principle(s) | reasoning | potential improvement (0-100) | Steer Direction | Steer Reason |
| --- | --- | --- | --- | --- | --- |
| learn-harness, learn-copy | guard-context-window | Both say "read its log" for a past session. Those logs are large. | 35 | Away | if using guard-context-window and offloading exploration to a subagent, how would the main agent receive context on what to decide on? especially since kitchen-models.md decides to use less powerful models over well-scoped subtasks |
| learn-harness, learn-copy | single-source-of-truth, dont-use-memories-they-get-stale | Both record what a session settled, and neither says where a decision must not go. An agent can save it as a harness memory instead. | 70 | Towards | memories are specific to each agent, so a decision saved in one is invisible to every other agent and to other people. That defies single source of truth: the repository already has one place per decision i.e. ADRs, GROWTH.md, VOICE.md. Telling the agent to never use memories and record there instead keeps one copy every agent reads. |
| implement, designer | handoff, resume-from-handoff | Both run long and fill the context. A handoff to a fresh session would empty it. | 20 | Away | a handoff document is a summary, and summaries and compaction lose information: the document keeps goals and decisions but drops the failed attempts, the exact errors, and the user's wording, so the next session repeats mistakes this one already ruled out. Keep the work in one session, and point to files instead of summarizing them. |


**Reply:** the findings table, most potential improvement first, with the Steer Direction and Steer Reason for each row.
