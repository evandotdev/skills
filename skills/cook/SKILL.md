---
name: cook
description: Routes a task to one of the user's recipes (personal daily workflows) and runs its steps in order, invoking other skills as steps require. Use when the user runs /cook, names a recipe, or asks to run a workflow from recipes/.
---

# Cook

Pick one recipe from `recipes/` (in this skill's folder) and run it.

## Steps

1. Read every `recipes/*.md`. Each recipe has a title and a `For:` line.
2. Pick the recipe:
   - If the user named a recipe (`/cook <recipe-name>`), use `recipes/<recipe-name>.md`.
   - Otherwise, match the user's request against each `For:` line.
   - If no recipe matches, or more than one matches, list the candidates with their `For:` lines and ask the user to choose. Do not guess.
3. Tell the user which recipe you picked.
4. Create a todo list. Copy the recipe's steps into it verbatim, in order.
5. Run each step in order:
   - Step names a skill (`/skill-name`): read that skill's `SKILL.md` and follow it. If the skill is not installed, stop and tell the user.
   - Step is a plain instruction: do it.
   - Step fails: stop and report the failure. Do not skip to the next step.
6. Report what each step did.
