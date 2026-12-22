---
name: ask-chef
description: Answers questions about the evandotdev/skills library, its skills and recipes, and how to use them, including how the cook skill routes a request, and lists every skill available in this session with its source. Use when the user invokes the ask-chef skill, asks how a skill or recipe works, which recipe fits a task, which skills are installed, where a skill comes from, or which skill does X.
---

# Ask Chef

Answer from the library's files, not from memory. Read-only: do not edit files or run a recipe.

Listing skills, their sources, or which skill does X: follow [LIST-SKILLS.md](LIST-SKILLS.md) instead of the steps below.

## Steps

1. Library: [evandotdev/skills](https://github.com/evandotdev/skills). Skills root: its `skills/` folder, which holds every skill, installed or not; read it from the repo when the current folder is a clone, else from GitHub (`https://github.com/evandotdev/skills/tree/main/skills`). Installed copies in `~/.agents/skills/` work offline but miss uninstalled skills. Recipes: `<root>/cook/recipes/`.
2. Read sources that match the question:

- Overview or install: the repo's `README.md`; installed copies have no README, so list `<root>/*/SKILL.md` descriptions instead.
- How a named skill works: `<root>/<name>/SKILL.md`, and its references.
- Which recipe or skill fits a task: the Example workflows table in `README.md` if present, then `grep -H -m 1 '' <root>/cook/recipes/*.md`, then the matching recipe in full.
- How `/cook` routes: `<root>/cook/SKILL.md`.
- What a term means: the skill that uses it; each skill defines its own terms. Why the library does X: the skill's own text, plus the repo's `docs/adr/`.

3. Answer in plain prose with the exact slash command, e.g. `/how`. Cite file paths. If the files do not answer it, say so. Do not guess.

**Reply:** the answer with exact slash commands and cited file paths, or that the files do not answer it.
