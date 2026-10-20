# Write kitchen-models.mdc

Write `~/.cursor/rules/kitchen-models.mdc`, an always-applied rule that sets the model per recipe and per skill. It is the single model config for every harness: Claude Code skills read the same file.

## Steps

### 1. Detect available models

Enumerate the model slugs you can pass to a subagent in this session. If you cannot detect any, ask the user to paste the slugs they have access to. Never write a real slug you have not confirmed is available. `inherit-parent` is always valid and is the default. Never write `inherit-parent` in `~/.cursor/rules/kitchen-models.mdc`. A name with no line uses it.

### 2. Load current state

Collect names. Recipes: file stems of `skills/cook/recipes/*.md`, else `.agents/skills/cook/recipes/*.md`, else `~/.agents/skills/cook/recipes/*.md`. Skills: frontmatter `name` of each `skills/<name>/SKILL.md` and `skills/<group>/<name>/SKILL.md` (same fallbacks under `.agents/skills/` and `~/.agents/skills/`). Skip `/cook` and `/setup`. If a recipe and a skill share a name, label the recipe `recipe <name>`.

Collect named roles. Search each skill's `SKILL.md` and its reference files for lines that mention `kitchen-models.mdc`. Each mention of the form ``the `<role>` line`` names a role, for example `how explorer` and `how explainer` in the `/how` skill. Add each role as a name, in file order. A skill with roles uses its role names instead of its own name.

Set defaults. Each name defaults to its value in the table below. A name not in the table defaults to `inherit-parent`. If `~/.cursor/rules/kitchen-models.mdc` exists, read its `# budget` line and its values as the current choices. Drop any line whose name was not collected.

| Name                             | Default              |
| -------------------------------- | -------------------- |
| authoring-or-modifying-a-skill   | claude-opus-5-5-low  |
| bugfix                           | cursor-grok-4.6-high |
| feature                          | cursor-grok-4.6-high |
| perf                             | cursor-grok-4.6-high |
| commit                           | cursor-grok-4.6-high |
| create-verification-skill        | claude-opus-5-5-low  |
| handoff                          | cursor-grok-4.6-high |
| how explorer                     | cursor-grok-4.6-high |
| how explainer                    | claude-opus-5-5-low  |
| maintain-verification-skill      | claude-opus-5-5-low  |
| principle-domain-modeling        | claude-opus-5-5-low  |
| principle-single-source-of-truth | cursor-grok-4.6-high |
| principle-write-less-code        | cursor-grok-4.6-high |
| ubiquitous-language              | claude-opus-5-5-low  |

### 3. Budget, map, and confirm

**(a) Ask for a budget.** Ask with AskQuestion (Cursor) or AskUserQuestion (Claude Code). Offer these five options with these exact labels, and name the current budget when the rule records one. With no rule, say that `defaults` is the default.

- `defaults — keep suggested reasoning`
- `unlimited — max reasoning`
- `large — xhigh reasoning`
- `medium — high reasoning`
- `small — medium reasoning`

**(b) Apply it.** `defaults` changes no slug. `unlimited`, `large`, `medium`, and `small` set the reasoning token of every real slug to `max`, `xhigh`, `high`, or `medium`. The reasoning token is the last token, or the one before a trailing `fast`, on the ladder `max` > `xhigh` > `high` > `medium` > `low`. If the result is not a detected slug, use the same family's detected slug with the highest reasoning at or below the target, else mark the name as needing a choice. `inherit-parent` does not change.

**(c) Show the names and confirm.** Show every name with its value, marking any real slug not in the detected set as needing a choice. Also list each line step 2 dropped. Ask with AskQuestion (Cursor) or AskUserQuestion (Claude Code) to ask whether to accept as-is or change specific names. Offer the detected slugs plus `inherit-parent`.

### 4. Validate

Every real slug written must be in the detected set. If one is not available, stop and ask again.

### 5. Write the rule

Overwrite the whole file so re-runs stay idempotent. Write a line only for a name with a real slug. Write recipes first, then ungrouped skills, then grouped skills by group then name, each in file order. Shape:

```
---
description: kitchen per-recipe and per-skill model configuration
alwaysApply: true
---
# kitchen model configuration. One line per recipe or skill that delegates. Delete a line to fall back to the default.
# budget: medium (high)

commit: cursor-grok-4.6-high
how explorer: cursor-grok-4.6-high
how explainer: claude-opus-5-5-low
```

### 6. Confirm

Tell the user the rule was written and that it applies to new sessions. Re-running `/setup` updates it.
