---
name: cook
description: Routes a task to one of the user's recipes and runs it. Use when the user runs /cook, names a recipe, or asks to run a recipe.
---

# Cook

Pick one recipe from this folder (`skills/cook/recipes/` from repository root or `recipes/` in this folder).
Run it.

## Steps

1. Read only the first line of each recipe: `grep -H -m 1 '' recipes/*.md`.
2. Pick the recipe:
   - Match the recipe title, or the closest user intent.
   - If no recipe matches, or more than one matches, do not guess. Ask the user.
3. Tell the user which recipe you picked.
4. Read the picked recipe in full. Create a todo list. Copy the recipe's steps into it verbatim, in order.
5. Run each step in order:
   - Step names a skill (`/skill-name`): read that skill's `SKILL.md` and follow it. If the skill is not installed, stop and tell the user.
   - Step is a plain instruction: do it.
   - Step fails: stop and report the failure. Do not skip to the next step.
6. Report what each step did. If the recipe ends with a `**Reply:**` line, the report must contain every item it names.
