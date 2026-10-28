- Keep all responses brief. No filler words.
- Do not create worktrees, work directly on the `main` branch.
- When adding new skills, make sure they go into the "WIP" section on the installer unless explicitly stated otherwise.

# COMMIT SCOPE GUIDELINES

Add as needed if scope doesn't match below

- `skill`: skills and recipes in general (`/cook`, recipes, skill authoring).
- `principle`: `principle-*` skills.
- `domain`: domain language (`/ubiquitous-language`).
- `git`: git workflow skills (`/commit-cc`).
- `build`: repo setup and install (`/setup`).
- `wip`: skills and recipes still in progress.

# SKILL GUIDELINES

- Skill must exist only in `skills/`
- Path is `skills/<name>/SKILL.md` or `skills/<group>/<name>/SKILL.md`. One group level only. Group folders have no `SKILL.md`.
- Frontmatter `name` matches the leaf directory. Slash command is `/<name>` in Cursor and Claude Code.
- Skills in `skills/` must be listed in the top level README.md under the `skills` heading, grouped by folder, and must be linked to the SKILL.md

# RECIPE GUIDELINES

- All recipes must exist only in `skills/cook/recipes/`
- Recipes must only exist as <recipe_name>.md files, with no nested folders.
- Every recipe must start with a `# <title>` heading on line 1 that names the task it handles. `/cook` routes on this title only.
- Recipes have no frontmatter. Skills keep their frontmatter.
- A recipe may end with a `**Reply:**` line naming what the final report must contain. List only content specific to that recipe.
