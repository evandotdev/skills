---
name: claude-multi-account
description: Adds `claude-personal` and `claude-work` shell aliases so two Claude Code accounts run side by side on one machine, each with its own login, settings, and history. Use when the user runs /claude-multi-account or asks to use personal and work Claude accounts on one laptop.
---

# Claude multi-account

`CLAUDE_CONFIG_DIR` picks the user config dir. Each dir keeps its own login, settings, history, and memory. Project `.claude/` settings and `CLAUDE.md` still load for both. Docs: https://code.claude.com/docs/en/authentication

1. Find the shell rc file from `$SHELL`: `~/.zshrc` for zsh, `~/.bashrc` for bash. Stop and ask for any other shell.
2. Read the rc file. Skip an alias that already exists with the same value. Ask before replacing one with a different value.
3. Append these lines to the rc file:

```sh
# Claude Code accounts
alias claude-personal='env -u CLAUDE_CONFIG_DIR claude'
alias claude-work='CLAUDE_CONFIG_DIR=~/.claude-work claude'
```

- `claude-personal` unsets `CLAUDE_CONFIG_DIR` so it always uses the default `~/.claude`, even when a launcher such as Orca sets the variable.

4. Create `~/.claude-work/` if it is missing.
5. Share user config: for each item below that exists in `~/.claude`, run `ln -sfn ~/.claude/<item> ~/.claude-work/<item>`. Skip an item that is already the right link. Ask before replacing a real file or folder in `~/.claude-work`.

   `settings.json`, `CLAUDE.md`, `keybindings.json`, `skills`, `agents`, `commands`, `hooks`, `output-styles`, `rules`, `plugins`, and any script `settings.json` runs from `~/.claude/` (for example `statusline.sh`, `session-title.sh`).

   Never link per-account state: `.claude.json`, `.credentials.json`, `projects`, `history.jsonl`, `sessions`, `todos`, `shell-snapshots`, `file-history`, `statsig`, `logs`. They hold login, history, and caches.
6. Verify: run `zsh -ic 'alias claude-personal claude-work'` (or `bash -ic 'alias'`) and check both aliases print.
7. Tell the user to open a new shell, run `claude-work`, and log in once with the work account. Then run `/status` in each alias and check that each shows the right email.

**Reply:** rc file edited, aliases added or skipped, shared config links.
