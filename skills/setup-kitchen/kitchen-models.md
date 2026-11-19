# Write kitchen-models.mdc

Write `~/.cursor/rules/kitchen-models.mdc`, an always-applied rule that sets the subagent model per recipe and per skill: the single model config for every harness. Each name is an entry with one value per harness: `cursor` (a Cursor model slug) and `claude` (a Claude Code `<alias>-<effort>`, for example `opus-medium`).

## Steps

### 1. Detect available models

Detect the values for the harness you are running in. Keep the other harness's values as loaded in step 2, because you cannot detect them here.

- Cursor: enumerate the model slugs you can pass to a subagent in this session. If you cannot detect any, ask the user to paste their available slugs.
- Claude Code: the aliases are `opus`, `sonnet`, `haiku`, `fable`, and the efforts are `low`, `medium`, `high`, `xhigh`, `max`.

Never write a value you have not confirmed is available. `inherit-parent` is always valid and is the default. Never write `inherit-parent` in the rule. A missing value uses it.

### 2. Load current state

Collect names. The skills root is the parent of this skill's base directory, else `.agents/skills/` in the project, else `~/.agents/skills/`. Recipes: file stems of `<root>/cook/recipes/*.md`. Skills: frontmatter `name` of each `<root>/<name>/SKILL.md`. Skip `/cook` and `/setup-kitchen`. If a recipe and a skill share a name, label the recipe `recipe <name>`.

Collect named roles. Search each skill's `SKILL.md` and its reference files for lines that mention `kitchen-models.mdc`. Each mention of the form ``the `<role>` entry`` names a role, for example `how explorer` in the `/how` skill. Add each role as a name, in file order. A skill with roles uses its role names instead of its own name.

Set defaults. Each name defaults to its values in the table below. A name not in the table defaults to `inherit-parent` for both harnesses. If `~/.cursor/rules/kitchen-models.mdc` exists, read its `# budget` line and its values as the current choices. An old flat line `<name>: <slug>` is that name's `cursor` value. Drop any entry whose name was not collected.

| Name                             | Cursor               | Claude        |
| -------------------------------- | -------------------- | ------------- |
| authoring-or-modifying-a-skill   | claude-opus-5-5-low  | opus-medium      |
| browser                          | cursor-grok-4.7-high  |               |
| bugfix                           | cursor-grok-4.7-high  | opus-medium      |
| figure-it-out                    | cursor-grok-4.7-high  | opus-medium      |
| feature                          | cursor-grok-4.7-high  | opus-medium      |
| perf                             | cursor-grok-4.7-high  | opus-medium      |
| programmatic-seo                 | cursor-grok-4.7-high  | opus-medium      |
| commit-cc                        | cursor-grok-4.7-high  | sonnet-medium |
| create-verification-skill        | claude-opus-5-5-low  | opus-medium      |
| handoff                          | cursor-grok-4.7-high  | sonnet-medium |
| how explorer                     | composer-2.5-fast    | sonnet-medium |
| implement                        | cursor-grok-4.7-high  |               |
| maintain-verification-skill      | claude-opus-5-5-low  | opus-medium      |
| principle-domain-modeling        | claude-opus-5-5-low  | opus-medium      |
| principle-single-source-of-truth | cursor-grok-4.7-high  | sonnet-medium |
| principle-write-less-code        | cursor-grok-4.7-high  | sonnet-medium |
| ubiquitous-language              | claude-opus-5-5-low  | opus-medium      |

### 3. Budget, map, and confirm

**(a) Ask for a budget.** Ask with the question tool. Offer these five options with these exact labels, and name the current budget when the rule records one. With no rule, say that `defaults` is the default.

- `defaults — keep suggested reasoning`
- `unlimited — max reasoning`
- `large — xhigh reasoning`
- `medium — high reasoning`
- `small — medium reasoning`

**(b) Apply it to the current harness's values only.** `defaults` changes no value. `unlimited`, `large`, `medium`, and `small` set the reasoning token of every real value to `max`, `xhigh`, `high`, or `medium`. The reasoning token is the last token, or the one before a trailing `fast`, on the ladder `max` > `xhigh` > `high` > `medium` > `low`. For Cursor, if the result is not a detected slug, use the same family's detected slug with the highest reasoning at or below the target, else mark the name as needing a choice. `inherit-parent` does not change.

**(c) Show the names and confirm.** Show a table of every name with its `cursor` and `claude` values. Mark any current-harness value that was not detected as needing a choice, and list each entry that step 2 dropped. Ask with the question tool whether to accept as-is or change specific names. Offer the detected values plus `inherit-parent`.

### 4. Validate

Every current-harness value written must be in the detected set. If one is unavailable, stop and ask again.

### 5. Write the rule

Overwrite the whole file so re-runs stay idempotent. Write an entry only for a name with at least one real value, and omit any `inherit-parent` value. Write recipes first, then ungrouped skills, then grouped skills by group then name, each in file order. Shape:

```
---
description: kitchen per-recipe and per-skill model configuration
alwaysApply: true
---
# kitchen model configuration. One entry per recipe or skill that delegates. Delete a value to inherit the parent's model.
# Cursor: pass the `cursor` value as `model`. Orca or cursor-agent: pass it as `--model`.
# Claude Code: split the `claude` value `<alias>-<effort>` and pass `model: <alias>`, `effort: <effort>`.
# File, entry, or value missing for your harness: omit `model` and `effort` (inherits the parent's model).
# budget: medium (high)

commit-cc:
  cursor: cursor-grok-4.7-high
  claude: haiku-low
how explorer:
  cursor: cursor-grok-4.7-high
  claude: haiku-high
```

### 6. Confirm

Tell the user the rule was written and that it applies to new sessions. Re-running `/setup-kitchen` updates it.
