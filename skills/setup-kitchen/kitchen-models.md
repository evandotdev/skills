# Write kitchen-models.mdc

Write `~/.cursor/rules/kitchen-models.mdc`, an always-applied rule that sets the subagent model per recipe and per skill. It is the single model config for every harness. Each name is an entry with one value per harness: `cursor` (a Cursor model slug), `claude` (a Claude Code `<model-id>-<effort>`, for example `claude-opus-5-6-medium`), and `codex` (a Codex `<model>-<effort>`, for example `gpt-6.3-astra-medium`).

An entry sets the model of subagents its recipe or skill spawns; the skill runs on the session model. Skills that spawn no subagents need no entry.

Skills that generate or author keep a reasoning model. Only handed-off work goes to cheaper models.

## Steps

### 1. Detect available models

Detect the values for the harness you are running in. Keep the other harnesses' values as loaded in step 2, because you cannot detect them here.

- Cursor: enumerate the model slugs you can pass to a subagent in this session. If you cannot detect any, ask the user to paste their available slugs.
- Claude Code: confirm the full model IDs available in this session and their supported efforts (`low`, `medium`, `high`, `xhigh`, `max`). Resolve legacy `<alias>-<effort>` entries to their full model IDs before validating them.
- Codex: enumerate the model slugs and reasoning efforts you can pass to a subagent in this session. If you cannot detect any, ask the user to paste them (`/model` in Codex lists them).

Never write a value you have not confirmed is available. `inherit-parent` is always valid and is the default. Never write `inherit-parent` in the rule. A missing value uses it.

### 2. Load current state

Collect names. The skills root is the parent of this skill's base directory, else `.agents/skills/` in the project, else `~/.agents/skills/`. Recipes: file stems of `<root>/cook/recipes/*.md`. Skills: frontmatter `name` of each `<root>/<name>/SKILL.md`. Skip `/cook` and `/setup-kitchen`. If a recipe and a skill share a name, label the recipe `recipe <name>`.

Collect named roles. Search each skill's `SKILL.md` and its reference files for lines that mention `kitchen-models.mdc`. Each mention of the form ``the `<role>` entry`` names a role, for example `how explorer` in the `/how` skill. Add each role as a name, in file order. A skill with roles uses its role names instead of its own name.

Set defaults. Each name defaults to its values in the table below. A name not in the table defaults to `inherit-parent` for every harness. If `~/.cursor/rules/kitchen-models.mdc` exists, read its `# budget` line and its values as the current choices. An old flat line `<name>: <slug>` is that name's `cursor` value. Drop any entry whose name was not collected.

| Name                           | Cursor                 | Claude                   | Codex                |
| ------------------------------ | ---------------------- | ------------------------ | -------------------- |
| authoring-or-modifying-a-skill | claude-opus-5-6-medium | claude-opus-5-6-medium   | gpt-6.3-astra-medium |
| browser                        | grok-4.7-high-fast     | claude-haiku-5-5-medium  | gpt-6.1-terra-medium |
| bugfix                         | grok-4.7-high-fast     | claude-opus-5-6-low      | gpt-6.3-astra-low    |
| designer                       |                        | claude-sonnet-5-6-medium | gpt-6.1-terra-medium |
| feature                        | grok-4.7-high-fast     | claude-sonnet-5-6-medium | gpt-6.2-sol-medium   |
| figure-it-out                  |                        | claude-opus-5-6-low      | gpt-6.3-astra-low    |
| how explorer                   | composer-2.5-fast      | claude-haiku-5-5-high    | gpt-6.2-sol-low      |
| implement                      | grok-4.7-high-fast     | claude-sonnet-5-6-medium | gpt-6.2-sol-medium   |
| maintain-verification-skill    | claude-opus-5-6-low    | claude-opus-5-6-low      | gpt-6.3-astra-low    |
| perf                           | grok-4.7-high-fast     | claude-opus-5-6-medium   | gpt-6.2-sol-medium   |
| reviewer                       | claude-opus-5-6-medium | claude-opus-5-6-medium   | gpt-6.3-astra-medium |

### 3. Budget, map, and confirm

**(a) Ask for a budget.** Ask with the question tool. Offer these five options with these exact labels, and name the current budget when the rule records one. With no rule, say that `defaults` is the default.

- `defaults — keep suggested reasoning`
- `unlimited — max reasoning`
- `large — xhigh reasoning`
- `medium — high reasoning`
- `small — medium reasoning`

**(b) Apply it to the current harness's values only.** `defaults` changes no value. `unlimited`, `large`, `medium`, and `small` set the reasoning token of every real value to `max`, `xhigh`, `high`, or `medium`. The reasoning token is the last token, or the one before a trailing `fast`, on the ladder `max` > `xhigh` > `high` > `medium` > `low`. For Cursor and Codex, if the result is not a detected slug, use the same family's detected slug with the highest reasoning at or below the target, else mark the name as needing a choice. `inherit-parent` does not change.

**(c) Show the names and confirm.** Show a table of every name with its `cursor`, `claude`, and `codex` values. Mark any current-harness value that was not detected as needing a choice, and list each entry that step 2 dropped. Ask with the question tool whether to accept as-is or change specific names. Offer the detected values plus `inherit-parent`.

### 4. Validate

Every current-harness value written must be in the detected set. If one is unavailable, stop and ask again.

### 5. Write the rule

Overwrite the whole file so re-runs stay idempotent. Write an entry only for a name with at least one real value, and omit any `inherit-parent` value. Write recipes first, then ungrouped skills, then grouped skills by group then name, each in file order. Shape:

```
---
description: kitchen per-recipe and per-skill model configuration
alwaysApply: true
---
# kitchen model configuration. Each entry sets the model of the subagents its recipe or skill spawns, not the skill's own model. Delete a value to inherit the parent's model.
# Cursor: pass the `cursor` value as `model`. Orca or cursor-agent: pass it as `--model`.
# Claude Code: split the final effort suffix from the full model ID. When the Agent tool accepts only aliases, pass the family alias as model if it resolves to the specified ID, and pass the effort separately. If the alias resolves to a different version, report the mismatch. Orca workers: per `/implement` orca.md (the `cursor` value, else the `claude` value).
# Codex: split the `codex` value `<model>-<effort>` and pass the model and reasoning effort to its own subagents.
# File, entry, or value missing for your harness: omit `model` and `effort` (inherits the parent's model).
# Every subagent or worker you start: begin its name or description with its full model slug, `<family>-<version>-<effort>` (inherited: your own), e.g. `haiku-5.5-medium: Find callers`.
# budget: medium (high)

commit:
  cursor: grok-4.7-high
  claude: claude-haiku-5-5-low
how explorer:
  cursor: grok-4.7-high
  claude: claude-haiku-5-5-high
  codex: gpt-6.2-sol-low
```

### 6. Confirm

Tell the user the rule was written and that it applies to new sessions. Re-running `/setup-kitchen` updates it.
