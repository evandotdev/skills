- Keep all responses brief. No filler words.
- Do not create worktrees, work directly on the `main` branch.
- When adding new skills, put them in the "WIP" section on the installer unless told otherwise.
- When running `/antislop`, apply em dash rewrites without asking. Keep em dashes inside code spans and blocks.

# COMMIT SCOPE GUIDELINES

Add as needed if scope doesn't match below

- `skill`: skills and recipes in general (`/cook`, recipes, skill authoring).
- `principle`: `principle-*` skills.
- `domain`: domain language (`/ubiquitous-language`).
- `git`: git workflow skills (`/commit-cc`).
- `build`: repo setup and install (`/setup-kitchen`, `/setup-claude`).
- `wip`: skills and recipes still in progress.

# SKILL GUIDELINES

- Skill must exist only in `skills/`
- Write home paths as `~`, never the expanded `$HOME` (e.g. `/Users/<name>`).
- Path is `skills/<name>/SKILL.md`. Keep `skills/` flat; groups (WIP, Core, Sales/SEO/GTM) exist only as plugins in `.claude-plugin/marketplace.json`. Add each new skill to one plugin there.
- Frontmatter `name` matches the leaf directory. Slash command is `/<name>` in Cursor and Claude Code.
- If the user specifies a default model during skill create/edit, add the name and model to the defaults table in `skills/setup-kitchen/kitchen-models.md`.
- Write "ask with the question tool", never per-harness tool names; only `/answer` names them ([ADR 0001](docs/adr/0001-generic-question-tool-wording.md)).
- Skills in `skills/` must be listed in the top level README.md under the `skills` heading, grouped by marketplace plugin, and must be linked to the SKILL.md
- Eval cases live in `evals/<name>/` at the repo root, never inside `skills/`, so `npx skills add` does not install them ([ADR 0002](docs/adr/0002-runtime-only-skill-folders.md)). Format and run command: [EVAL-FORMAT.md](skills/create-skill-eval/EVAL-FORMAT.md).

# RECIPE GUIDELINES

- All recipes must exist only in `skills/cook/recipes/`
- Recipes must only exist as <recipe_name>.md files, with no nested folders.
- Every recipe must start with a `# <title>` heading on line 1 that names the task it handles. `/cook` routes on this title only.
- Recipes have no frontmatter. Skills keep their frontmatter.
- A recipe may end with a `**Reply:**` line naming what the final report must contain. List only content specific to that recipe.
