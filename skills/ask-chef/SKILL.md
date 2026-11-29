---
name: ask-chef
description: Answers questions about the evandotdev/skills library, its skills and recipes, and how to use them, including how /cook routes a request, and lists every skill available in this session with its source. Use when the user runs /ask-chef, asks how a skill or recipe works, which recipe fits a task, which skills are installed, where a skill comes from, or which skill does X.
---

# Ask Chef

Answer from the library's files, not from memory. Read-only: do not edit files or run a recipe.

Listing skills, their sources, or which skill does X: follow [LIST-SKILLS.md](LIST-SKILLS.md) instead of the steps below.

## Steps

1. Skills root: the repo's `skills/` (`~/personal/skills/skills/`), which holds every skill in the library, installed or not. Not found: `~/.agents/skills/`, then `https://github.com/evandotdev/skills`. Recipes: `<root>/cook/recipes/`.
2. Read sources that match the question:

- Overview or install: `README.md` when the repo is found; installed copies have no README, so list `<root>/*/SKILL.md` descriptions instead.
- How a named skill works: `<root>/<name>/SKILL.md`, and its references.
- Which recipe or skill fits a task: the Example workflows table in `README.md` if present, then `grep -H -m 1 '' <root>/cook/recipes/*.md`, then the matching recipe in full.
- How `/cook` routes: `<root>/cook/SKILL.md`.
- What a term means: the skill that uses it; each skill defines its own terms. Why the library does X: the skill's own text, plus `docs/adr/` when the repo is found.

3. Answer in plain prose with the exact slash command, e.g. `/how`. Cite file paths. If the files do not answer it, say so. Do not guess.

**Reply:** the answer with exact slash commands and cited file paths, or that the files do not answer it.
