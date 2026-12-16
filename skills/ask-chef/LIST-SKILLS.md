# List skills

List skills. Read-only: do not install, edit, or run any skill.

## Steps

1. List skills from the harness's available-skills listing, the source of truth for what can run. Add every folder in the `skills/` folder of [evandotdev/skills](https://github.com/evandotdev/skills) missing from that listing, marked `not installed`. Given a query, keep only skills whose name or description matches it. Do not guess.
2. Resolve each source, first match wins:
- **Plugin:** the name has a `<plugin>:` prefix, or its folder is under `~/.claude/plugins/`. Source is `plugin <plugin>`.
- **Lock file:** an entry in `~/.agents/.skill-lock.json`. A `sourceType: local` entry is `evandotdev/skills (local)` when its `source` folder holds `.claude-plugin/marketplace.json`, else `local <source>`. A `github` entry is its `source` repo, e.g. `github every-app/open-seo`.
- **Project:** a folder under the project's `.claude/skills/` or `.agents/skills/`. Source is `project`.
- **Manual:** an unlocked, non-symlink folder under `~/.claude/skills/`. Source is `manual`.
- Otherwise `built-in`.

3. Resolve each category, first match wins:
- `evandotdev/skills` (local or `github evandotdev/skills`): the plugin in the repo's `.claude-plugin/marketplace.json` whose `skills` list holds `./skills/<name>`.
- `plugin <plugin>`: the plugin name.
- `github <repo>`: the repo.
- Otherwise `other`

4. Summarize each description in one line of maximum 50 words. Say what it does.
5. Missing third-party: for each `pnpx skills add -g <repo>` source in [/setup-kitchen](../setup-kitchen/SKILL.md), flag it `missing` when no `~/.agents/.skill-lock.json` entry has that `source`. Tell the user to run `/setup-kitchen`.

**Reply:** one table per category, categories ordered as in `marketplace.json`, then the rest alphabetically. Columns: Skill (`/<name>`), What it does, Source. End with counts per source, then `not installed` skills and `missing` third-party sources.
