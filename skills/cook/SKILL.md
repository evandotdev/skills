---
name: cook
description: Routes a task to one of the user's recipes and runs it. Use when the user invokes the cook skill, names a recipe, or asks to run a recipe.
disable-model-invocation: true
---

# Cook

Pick one recipe from `recipes/` in this skill's folder.
Run it.

## Non-negotiables

The Principles section below grounds every trigger. In your reply, name each principle that shaped a decision and the specific choice it changed. Cite only principles whose leaf SKILL.md you read this session.

## Steps

1. Read only the first line of each recipe: `grep -H -m 1 '' recipes/*.md`.
2. Pick one recipe and report it to the user.

- Match the recipe title or user intent.
- Diagnosis or question only, no change asked: use `figure-it-out`.
- If none match, check installed skills (e.g. `/commit-cc`); run a matching skill instead of a recipe.
- If no skill matches either, use `figure-it-out`.

3. Open the todolist/tasklist per Recipes.
4. Feature, perf, or bugfix task only: plan, then implement with subagents. Other tasks (e.g. authoring a skill): skip to step 5 and run every recipe step in this session.

- Run the recipe's steps up to and including its `/make-plan` step, which writes the plan file with this recipe and its next step under Context. A recipe with no `/make-plan` step: run `/interview`, then `/make-plan` with the matching row of Plan scopes. Its TODOs are the remaining recipe steps applied to this task.
- `/implement` with the plan file path. It fans the TODOs out to subagents and runs the remaining recipe steps.
- Any of these returns a blocker: stop `/cook` and return it to the caller with its recommended next steps.

5. Run each step in order:

- Step names a skill (`/skill-name`): invoke it with the harness's skill tool or slash command, matching namespaced names such as `<plugin>:skill-name`. Otherwise read the skill's `SKILL.md` and follow it. If the skill is missing, stop and tell the user.
- Step is a plain instruction: do it.
- Step fails: stop and report the failure. Do not skip to the next step.
- Step spawns a subagent: use the harness's own subagents. Model: the caller's entry in `~/.cursor/rules/kitchen-models.mdc` (a recipe's entry is its file stem); missing, inherit yours. Only you start subagents; a subagent never starts another. Orca workers only when the user asks for an external coding agent, per [/implement](../implement/orca.md).


# Recipes

The picked recipe is `recipes/<title>.md`, with the title in kebab case, hyphens kept and other punctuation dropped. Open a todolist/tasklist whose first items are its steps, copied verbatim, before any task-specific todos. A step you choose not to do stays in the list with a one-line skip: <reason>.

# Plan scopes

For tasks with no recipe of their own. Pass the matching rows to `/make-plan`; a task that spans rows uses each.

| Task            | Investigate                                            | The plan must also hold                                                                                   |
| --------------- | ------------------------------------------------------ | --------------------------------------------------------------------------------------------------------- |
| refactor        | Every caller and test of the code that moves.          | Behavior that must not change and the tests that prove it. Order of moves that keeps each commit working. |
| migration       | The schema, data volume, and every reader and writer.  | Before and after shape, backfill, deploy order, rollback, and the check that proves it worked.            |
| infra or config | The current config and where each environment gets it. | Per-environment change, secrets touched (names only, never values), rollback.                             |
| research        | The sources and tools to query.                        | The question, sources, and the shape of the answer. No code TODOs.                                        |

# Principles

Read the leaf skill in full for any principle you apply. Each entry names when it applies. Each leaf is the principle-<title> skill, with the title in kebab case as in Recipes, unless the entry gives its name.

- **Domain Modeling**: before writing logic, when choosing core types and data structures.
- **Guard Context Window**: when context fills up from large outputs, long files, repeated reads, or fan-out planning.
- **Minimize Reader Load**: when reviewing or shaping hard-to-trace code, or adding layers or state.
- **Single Source of Truth**: when the same choice, value, or rule appears in more than one place, or when you brief a subagent.
- **Write Less Code**: before writing code, when evaluating diff size, or when tempted to add abstractions, layers, or options.

**Reply:** recipe picked, what each step did, and every item the recipe's `**Reply:**` line names.
