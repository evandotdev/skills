---
name: ask-chef
description: Answers questions about the evandotdev/skills library, its skills and recipes, and how to use them, including how /cook routes a request. Use when the user runs /ask-chef or asks how a skill or recipe works, which recipe fits a task, or how to use this library.
---

# Ask Chef

Answer from the library's files, not from memory. Read-only: do not edit files or run a recipe.

Listing skills or finding which skill does X: run `/find-skill`.

## Steps

1. Find the skills root, may be `.agents/skills/` (project) or `~/.agents/skills/` (system/user), uses one folder per skill. Recipes are in `cook/recipes/`, if not found read `https://github.com/evandotdev/skills` instead.
2. Read sources that match the question:

- Overview or install: `README.md`
- How a named skill works: `<root>/<name>/SKILL.md`, and its references.
- Which recipe fits a task: `grep -H -m 1 '' <root>/cook/recipes/*.md`, then the matching recipe in full.
- How `/cook` routes: `<root>/cook/SKILL.md`.

3. Answer in plain prose with the exact slash command, e.g. `/how`. Cite file paths. If the files do not answer it, say so. Do not guess.
