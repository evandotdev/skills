---
name: claude-multi-account
description: Adds a `claude-work` shell alias so a second Claude Code account runs beside the default one on one machine, with its own login, sharing settings and session history. Use when the user runs /claude-multi-account or asks to use personal and work Claude accounts on one laptop.
---

# Claude multi-account

`CLAUDE_CONFIG_DIR` picks the user config dir. Each dir keeps its own login; step 5 shares settings, history, and memory. Project `.claude/` settings and `CLAUDE.md` still load for both. Docs: https://code.claude.com/docs/en/authentication

1. Find the shell rc file from `$SHELL`: `~/.zshrc` for zsh, `~/.bashrc` for bash. Stop and ask for any other shell.
2. Read the rc file. Skip an existing alias with the same value. Ask before replacing one with a different value.
3. Append to the rc file:

```sh
# Claude Code accounts
alias claude-work='CLAUDE_CONFIG_DIR=~/.claude-work claude'
```

4. Create `~/.claude-work/` if missing.
5. Share user config: for each item below in `~/.claude`, run `ln -sfn ~/.claude/<item> ~/.claude-work/<item>`. Skip items already linked correctly. Ask before replacing a real file or folder in `~/.claude-work`.

   `settings.json`, `CLAUDE.md`, `keybindings.json`, `skills`, `agents`, `commands`, `hooks`, `output-styles`, `rules`, `plugins`, and any `~/.claude/` script `settings.json` runs (for example `statusline.sh`).

   Share session history too, so `/resume` in either account lists every session: `projects` (transcripts and memory), `history.jsonl` (prompt history), `file-history` (rewind checkpoints), `todos`. Quit all `claude-work` sessions first. Merge each real copy into `~/.claude` before removing it:

```sh
for d in projects file-history todos; do
  [ -d ~/.claude-work/$d ] && [ ! -L ~/.claude-work/$d ] && rsync -a ~/.claude-work/$d/ ~/.claude/$d/ && rm -rf ~/.claude-work/$d
  mkdir -p ~/.claude/$d && ln -sfn ~/.claude/$d ~/.claude-work/$d
done
f=history.jsonl
[ -f ~/.claude-work/$f ] && [ ! -L ~/.claude-work/$f ] && cat ~/.claude-work/$f >> ~/.claude/$f && rm ~/.claude-work/$f
touch ~/.claude/$f && ln -sfn ~/.claude/$f ~/.claude-work/$f
```

   Never link per-account state: `.claude.json`, `.credentials.json`, `sessions`, `shell-snapshots`, `statsig`, `logs`. They hold login, running-session state, and caches.
6. Verify: run `zsh -ic 'alias claude-work'` (or `bash -ic 'alias claude-work'`) and confirm it prints. Extra args pass through: `claude-work "Be extremely concise. Sacrifice grammar for the sake of concision. Acknowledge this instruction." --permission-mode auto` runs `CLAUDE_CONFIG_DIR=~/.claude-work claude "Be extremely concise. Sacrifice grammar for the sake of concision. Acknowledge this instruction." --permission-mode auto`.
7. Tell the user to open a new shell, run `claude-work`, and log in once with the work account. Then run `/status` in `claude-work` and in plain `claude`, and confirm each shows the right email.

**Reply:** rc file edited, aliases added or skipped, shared config links.
