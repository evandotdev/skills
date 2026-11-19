---
name: find-skill
description: Lists every skill available in this session with a one-line summary and its source (plugin, local ~/personal/skills install, GitHub repo, or built-in), grouped by category when one exists. Use when the user runs /find-skill, asks which skills are installed, where a skill comes from, or which skill does X.
---

# Find Skill

List skills. Read-only: do not install, edit, or run any skill.

## Steps

1. List skills from the harness's available-skills listing. It is the source of truth for what can run. Given a query, keep only skills whose name or description matches it. Do not guess.
2. Resolve each source, first match wins:
- **Plugin:** the name has a `<plugin>:` prefix, or its folder is under `~/.claude/plugins/`. Source is `plugin <plugin>`.
- **Lock file:** an entry in `~/.agents/.skill-lock.json`. Source `~/personal/skills` (`sourceType: local`) is `local (~/personal/skills)`. A `github` entry is its `source` repo, e.g. `github every-app/open-seo`.
- **Project:** a folder under the project's `.claude/skills/` or `.agents/skills/`. Source is `project`.
- **Manual:** an unlocked, non-symlink folder under `~/.claude/skills/`. Source is `manual`.
- Otherwise `built-in`.

3. Resolve each category, first match wins:
- `local (~/personal/skills)`: the plugin in `~/personal/skills/.claude-plugin/marketplace.json` whose `skills` list holds `./skills/<name>`.
- `plugin <plugin>`: the plugin name.
- `github <repo>`: the repo.
- Otherwise `other`

4. Summarize each description in one line of maximum 50 words. Say what it does.
**Reply:** one table per category, categories ordered as in `marketplace.json`, then the rest alphabetically. Columns: Skill (`/<name>`), What it does, Source. End with counts per source.
