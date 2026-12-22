---
name: create-skill-eval
description: Writes eval cases for an existing skill into evals/<name>/<case>/ at the repo root, in the `claude plugin eval` layout (prompt.md, case.yaml, graders/). Use when the user invokes the create-skill-eval skill, asks to add, write, or expand evals or test cases for a skill, or wants a skill's behavior pinned down with graders.
---

# Create Skill Eval

1. Read the target skill's `SKILL.md`, its linked references, and any existing cases in `evals/<name>/`. Skip cases that duplicate an existing one.
2. List the skill's rules that change output: branches, limits, ordering, edge cases, the "do nothing" path. One case per rule or rule combination; prefer the case most likely to break.
3. Propose case names (kebab-case, says what is tested) with a one-line expected outcome each. Ask with the question tool which to write.
4. Run `/skill-creator` or `anthropic-skills:skill-creator` and write each case with its Test Cases templates, plus the house rules in [EVAL-FORMAT.md](EVAL-FORMAT.md). Write no case without it.
5. Validate: every case folder has `prompt.md`, `case.yaml` with `name` equal to the folder, and at least one grader; no free text inside the prompt settings block.
6. Ask with the question tool whether to run them with the command in EVAL-FORMAT.md (billed runs).

**Reply:** cases written with their expected outcomes, rules left untested and why.
