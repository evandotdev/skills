---
name: claude-multi-account
description: Adds a `claude-work` shell alias so a second Claude Code account runs beside the default one on one machine, with its own login, settings, and history. Use when the user runs /claude-multi-account or asks to use personal and work Claude accounts on one laptop.
---

# Claude multi-account

`CLAUDE_CONFIG_DIR` picks the user config dir. Each dir keeps its own login, settings, history, and memory. Project `.claude/` settings and `CLAUDE.md` still load for both. Docs: https://code.claude.com/docs/en/authentication

1. Find the shell rc file from `$SHELL`: `~/.zshrc` for zsh, `~/.bashrc` for bash. Stop and ask for any other shell.
2. Read the rc file. Skip an alias that already exists with the same value. Ask before replacing one with a different value.
3. Append these lines to the rc file:

```sh
# Claude Code accounts
alias claude-work='CLAUDE_CONFIG_DIR=~/.claude-work caveman claude'
```

4. Create `~/.claude-work/` if it is missing.
5. Share user config: for each item below that exists in `~/.claude`, run `ln -sfn ~/.claude/<item> ~/.claude-work/<item>`. Skip an item that is already the right link. Ask before replacing a real file or folder in `~/.claude-work`.

   `settings.json`, `CLAUDE.md`, `keybindings.json`, `skills`, `agents`, `commands`, `hooks`, `output-styles`, `rules`, `plugins`, and any script `settings.json` runs from `~/.claude/` (for example `statusline.sh`).

   Never link per-account state: `.claude.json`, `.credentials.json`, `projects`, `history.jsonl`, `sessions`, `todos`, `shell-snapshots`, `file-history`, `statsig`, `logs`. They hold login, history, and caches.
6. Verify: run `zsh -ic 'alias claude-work'` (or `bash -ic 'alias claude-work'`) and check the alias prints. Extra args pass through: `claude-work --permission-mode auto` runs `CLAUDE_CONFIG_DIR=~/.claude-work caveman claude --permission-mode auto`.
7. Tell the user to open a new shell, run `claude-work`, and log in once with the work account. Then run `/status` in `claude-work` and in plain `caveman claude`, and check each shows the right email.

**Reply:** rc file edited, aliases added or skipped, shared config links.
