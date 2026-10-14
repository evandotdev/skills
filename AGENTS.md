- Keep all responses brief and concise. No filler words.

# SKILL GUIDELINES

- Skill must exist only inside of `skills/`
- Skills in `skills/` must be listed in the top level README.md under the `skills` heading, and must be linked to the SKILL.md

# RECIPE GUIDELINES

- All recipes must exist only inside of `skills/cook/recipes/`
- Recipes must only exist as <recipe_name>.md files and not contain any nested folders.
- Every recipe must start with a `# <title>` heading on line 1 that names the task it handles. `/cook` routes on this title only.
- Recipes have no frontmatter. Skills keep their frontmatter.
- A recipe only orders steps and links skills.
- A recipe may end with a `**Reply:**` line naming what the final report must contain. List only content specific to that recipe.
