---
name: ask-chef
description: Answers questions about the evandotdev/skills library, its skills and recipes, and how to use them, including how /cook routes a request. Use when the user runs /ask-chef or asks what a skill or recipe does, which one to use, or how to use this library.
---

# Ask Chef

Answer from the library's files, not from memory. Read-only: do not edit files or run a recipe.

## Steps

1. Find the skills root: the parent of this skill's base directory, else `.agents/skills/` in the project, else `~/.agents/skills/`. It holds one folder per skill, `<name>/SKILL.md`. If neither holds `cook/recipes/`, read `https://github.com/evandotdev/skills` instead.
2. Read the sources that match the question:

- Overview or install: `README.md` at `https://github.com/evandotdev/skills`.
- A skill: `<root>/<name>/SKILL.md`, and its linked reference files.
- Which recipe fits a task: `grep -H -m 1 '' <root>/cook/recipes/*.md`, then the matching recipe in full.
- How `/cook` works: `<root>/cook/SKILL.md`.

3. Answer in plain prose with the exact slash command, e.g. `/how`. Cite file paths. If the files do not answer it, say so. Do not guess.

## How to use the library

Start every request with `/cook <task>`. `/cook` reads the first line of each recipe, picks the one whose title matches the task, tells the user which one, then runs its steps in order. Recipe steps call skills such as `/how` or `/commit-cc`. If zero or several recipes match, `/cook` asks the user.

Call a skill directly (`/<name>`) only when the task is one skill and needs no recipe.
