---
name: setup-claude
description: Applies the preferences in preferences.md to ~/.claude/settings.json without touching other keys. Use when the user runs /setup-claude or asks to set up Claude Code settings.
---

# Setup Claude

1. Read `~/.claude/settings.json`. Stop if it is not valid JSON.
2. Read [preferences.md](preferences.md). Stop and report any helper it requires that is not on `PATH` (`command -v`).
3. Show the user the keys that would change. Skip a preference already present. Ask before overwriting a key that has a different value.
4. Copy `settings.json` to `settings.json.bak`, then merge each fragment with `jq`. Keep every key the preferences do not name, and keep existing entries in hook and permission arrays unless a preference replaces them.
5. Validate the result with `jq empty`. Restore the backup if it fails.
6. Report stale files you noticed, such as an old `settings.json.bak` or a copy under `~/.dotfiles.private`. Delete only when the user says so.
