---
name: setup-claude
description: Applies the preferences in preferences.md to a global or project Claude Code settings.json without touching other keys. Use when the user runs /setup-claude or asks to set up Claude Code settings.
---

# Setup Claude

1. Use `/answer` to ask which level to set up: global at `~/.claude/settings.json`, or project at `.claude/settings.json` in the current repo. Call the chosen file `settings.json` below.
2. Read `settings.json`. Stop if it is not valid JSON. Create it as `{}` if it does not exist.
3. Read [preferences.md](preferences.md). Stop and report any helper it requires that is not on `PATH` (`command -v`).
4. Show the user the keys that would change. Skip existing preferences. Ask before overwriting keys that have a different value.
5. Copy `settings.json` to `settings.json.bak`. Merge each fragment into `settings.json` with `jq`. Keep every key the preferences do not name, and keep existing entries in hook and permission arrays unless a preference replaces them.
6. Validate the result with `jq empty`. If a merge or validation fails, restore `settings.json` from `settings.json.bak` immediately. Delete `settings.json.bak` in both cases.

**Reply:** successfully applied or not, stale settings files, preferences that have been applied
