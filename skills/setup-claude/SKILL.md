---
name: setup-claude
description: Applies the preferences in preferences.md to a global or project Claude Code settings.json without touching other keys. Use when the user runs /setup-claude or asks to set up Claude Code settings.
disable-model-invocation: true
---

# Setup Claude

1. Use `/answer` to ask which level to set up: global at `~/.claude/settings.json`, or project at `.claude/settings.json` in the current repo. Call the chosen file `settings.json` below.
2. Read `settings.json` if it exists. Over the Read cap: `grep -n -B 20 -A 20 '"<key>"'` for each key a preference names, then Read only those ranges.
3. Read [preferences.md](preferences.md). Stop and report any required helper missing from `PATH` (`command -v`).
4. List every setting that would change, one line each: the key or array entry (each permission rule, each `excludedCommands` entry, each hook), then a one-line what and why, e.g. `outputStyle: Concise` — shorter replies that lead with the result. Take the why from the preference's section in preferences.md; do not invent one. Skip settings already present. Ask with the question tool, multi-select, which to apply; apply only those picked. Mark a setting that overwrites a different value, and show the old value.
5. Claude Code docs: curl the `.md` page (e.g. `https://code.claude.com/docs/en/hooks.md`) and grep for the section. WebFetch truncates long pages.
6. Merge each fragment into `settings.json` per [merge-json.md](merge-json.md). It keeps every key and array entry the preferences do not name. For an approved overwrite of a hook, delete the old hook entry first.

**Reply:** whether applied, stale settings files, applied preferences
