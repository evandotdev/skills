---
name: ask-chef
description: Answers questions about the evandotdev/skills library, its skills and recipes, and how to use them, including how /cook routes a request, and lists every skill available in this session with its source. Use when the user runs /ask-chef, asks how a skill or recipe works, which recipe fits a task, which skills are installed, where a skill comes from, or which skill does X.
---

# Ask Chef

Answer from the library's files, not from memory. Read-only: do not edit files or run a recipe.

Listing skills, their sources, or which skill does X: follow [LIST-SKILLS.md](LIST-SKILLS.md) instead of the steps below.

## Steps

1. Skills root: `.agents/skills/` (project) or `~/.agents/skills/` (user), one folder per skill. Recipes: `cook/recipes/`. Not found: read `https://github.com/evandotdev/skills`.
2. Read sources that match the question:

- Overview or install: `README.md`
- How a named skill works: `<root>/<name>/SKILL.md`, and its references.
- Which recipe fits a task: `grep -H -m 1 '' <root>/cook/recipes/*.md`, then the matching recipe in full.
- How `/cook` routes: `<root>/cook/SKILL.md`.

3. Answer in plain prose with the exact slash command, e.g. `/how`. Cite file paths. If the files do not answer it, say so. Do not guess.

**Reply:** the answer with exact slash commands and cited file paths, or that the files do not answer it.
