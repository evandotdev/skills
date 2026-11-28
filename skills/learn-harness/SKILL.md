---
name: learn-harness
description: Reviews a finished agent session for moments the agent struggled and proposes fixes to its environment (checks, navigation pointers, reviewer standards, tool access), most severe first. Proposes only; edits nothing until the user picks. Use when the user runs /learn-harness, asks for a retro or post-mortem of a session, or asks why a session was hard and how to make the next one go better.
---
Find where the agent struggled in one session and propose environment fixes so the next run goes better. Fix the environment, not the code. Never edit files until the user picks a candidate.

# Pick the session

- Default: the current session, while its struggles are still in context.
- If the user names a past session, or this one is too long to recall well, read its log. Resolve the log directory per [/handoff](../handoff/SKILL.md); [/manage-sessions](../manage-sessions/SKILL.md) lists candidates.

# Find struggles

List each moment that cost the most: long searches, mistakes a tool could catch, review misses, expensive tool calls, information the agent could not reach. Quote or cite each moment. Drop any candidate you cannot trace to one; never fill a category with generic advice.

# Route each fix


| Struggle                                                     | Fix                                                                                                                       |
| ------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------- |
| Took long to find a file or fact                             | Navigation pointer in a file the agent already reads                                                                      |
| Mechanical mistake (banned API, import shape, file location) | Automated check: lint rule, type, test, pre-commit hook, CI job                                                           |
| Reviewer missed a judgement call                             | Rule in the reviewer's standards doc (e.g. `CODING_STANDARDS.md`, `CONTRIBUTING.md`); propose creating one if none exists |
| `CLAUDE.md` / `AGENTS.md` is large                           | Move its steering into standards or checks (verifiable/deterministic checks - linters, fixers, harness hooks)             |
| Steering lines change no decision                            | Delete the no-ops                                                                                                         |
| Tool call expensive for what it returned                     | Streamline or replace the tool                                                                                            |
| Agent needed information it couldn't reach                   | Widen access: tee dev-server logs to a file, read-only service access                                                     |


- Classify before writing any rule: mechanical gets a check, because a check fails and prose does not. Only judgement calls become prose, and they go to the reviewer, never `CLAUDE.md`/`AGENTS.md`, which load every session.
- If a check exists but is not wired in, the fix is to wire it, not build a new one.
- If the repo has no guardrail (no pre-commit hook and no CI running lint, typecheck, tests), report that as its own finding.
- Write every proposed steering text per the [authoring recipe](../cook/recipes/authoring-or-modifying-a-skill.md) and [/antislop](../antislop/SKILL.md).

# Report

List numbered candidates, most severe first: the session moment, category, the exact fix (file and text or check), and why it prevents a repeat. Ask with the question tool which to apply. Apply only those; try any new check against the repo before it blocks merges.

**Reply:** candidates, which were applied, and each new check's result against the repo.
