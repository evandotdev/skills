# Write kitchen-models.mdc

Write `~/.cursor/rules/kitchen-models.mdc`, an always-applied rule that sets the model per recipe and per skill.

## Steps

### 1. Detect available models

Enumerate the model slugs you can pass to a `Task` subagent in this session. If you cannot detect any, ask the user to paste the slugs they have access to. Never write a real slug you have not confirmed is available. `inherit-parent` is always valid and is the default. Never write `inherit-parent` in `~/.cursor/rules/kitchen-models.mdc`. A name with no line uses it.

### 2. Load current state

Collect names. Recipes: file stems of `skills/cook/recipes/*.md`, else `.agents/skills/cook/recipes/*.md`, else `~/.agents/skills/cook/recipes/*.md`. Skills: frontmatter `name` of each `*/SKILL.md` in the parent of `cook/recipes`. Skip `/cook` and `/setup`. If a recipe and a skill share a name, label the recipe `recipe <name>`.

Collect named roles. Search each skill's `SKILL.md` and its reference files for lines that mention `kitchen-models.mdc`. Each mention of the form ``the `<role>` line`` names a role, for example `how explorer` and `how explainer` in the `/how` skill. Add each role as a name, in file order. A skill with roles uses its role names instead of its own name.

Set defaults. A skill defaults to the value of its `Default Model:` line in `SKILL.md`. A skill with no such line, and every recipe, defaults to `inherit-parent`. If `~/.cursor/rules/kitchen-models.mdc` exists, read its `# budget` line and its values as the current choices. Drop any line whose name was not collected.

### 3. Budget, map, and confirm

**(a) Ask for a budget.** Use AskQuestion. Offer these four options with these exact labels, and name the current budget when the rule records one. With no rule, say that `medium` is the default.

- `unlimited — max reasoning`
- `large — xhigh reasoning`
- `medium — high reasoning`
- `small — medium reasoning`

**(b) Apply it.** `unlimited`, `large`, `medium`, and `small` set the reasoning token of every real slug to `max`, `xhigh`, `high`, or `medium`. The reasoning token is the last token, or the one before a trailing `fast`, on the ladder `max` > `xhigh` > `high` > `medium` > `low`. If the result is not a detected slug, use the same family's detected slug with the highest reasoning at or below the target, else mark the name as needing a choice. `inherit-parent` does not change.

**(c) Show the names and confirm.** Show every name with its value, marking any real slug not in the detected set as needing a choice. Also list each line step 2 dropped. Use AskQuestion to ask whether to accept as-is or change specific names. Offer the detected slugs plus `inherit-parent`.

### 4. Validate

Every real slug written must be in the detected set. If one is not available, stop and ask again.

### 5. Write the rule

Overwrite the whole file so re-runs stay idempotent. Write a line only for a name with a real slug. Write recipes first, then skills, each in file order. Shape:

```
---
description: kitchen per-recipe and per-skill model configuration
alwaysApply: true
---
# kitchen model configuration. One line per recipe or skill that delegates. Delete a line to fall back to the default.
# budget: medium (high)

commit: cursor-grok-4.6-high-fast
how explorer: cursor-grok-4.6-high-fast
how explainer: claude-sonnet-5-5-medium
```

### 6. Confirm

Tell the user the rule was written and that it applies to new sessions. Re-running `/setup` updates it.
