# Claude Code preferences

Merge this fragment into `~/.claude/settings.json`. Add new preferences here, not in `SKILL.md`.

## Worktrees

Create and remove worktrees under `<repo>/.worktrees/` with the `wtc` and `wtr` helpers from `~/.dotfiles/zsh/.local/bin/`. Both must be on `PATH`.

```json
{
  "hooks": {
    "WorktreeCreate": [
      { "hooks": [{ "type": "command", "command": "wtc \"$(jq -r .name)\"" }] }
    ],
    "WorktreeRemove": [
      {
        "hooks": [
          { "type": "command", "command": "wtr \"$(jq -r .worktree_path)\"" }
        ]
      }
    ]
  }
}
```

- `wtc <name>` checks out the branch if it exists, else creates it, and prints only the worktree path on stdout.
- `wtr <name|path>` removes the worktree at that path, or at `.worktrees/<name with / as _>`.

## Status line

Two lines. Write a bash script to `~/.claude/statusline.sh` that renders the format below (ask before overwriting a different one), then set `statusLine`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "bash ~/.claude/statusline.sh"
  }
}
```

Example:

```
sonnet-5-5 (low) fast: off | ctx: 9% | 5h: 2% | 7d: 60%
~/personal/skills +2 -0
```

- Line 1: model slug (not display name), effort in parens, `fast: on|off`, then context, 5-hour, and 7-day usage percent.
- Line 2: cwd with `~` for home.
  - Folder: `~/personal/skills`
  - Git repo: `~/personal/skills +X -Y`, X commits ahead and Y behind upstream. Show `+0 -0` when there is no upstream.
  - Linked git worktree: `~/personal/skills (branch/worktree name)`

Script rules:

- Read the status JSON from stdin with `jq`. Treat a missing field as empty.
- Slug: `.model.id` without the `claude-` prefix and any `[...]` suffix (`claude-sonnet-5-5[1m]` → `sonnet-5-5`). Fall back to `.model.display_name`.
- Effort: `.effort.level`. Fast: `on` when `.fast_mode` is `true`, else `off`.
- Usage: `.context_window.used_percentage`, `.rate_limits.five_hour.used_percentage`, `.rate_limits.seven_day.used_percentage`, rounded to whole numbers. Skip a segment whose field is missing.
- Cwd: `.workspace.current_dir`, else `.cwd`. Replace a leading `$HOME` with `~`.
- Pass `--no-optional-locks` to every git call so the status line never takes the index lock.
- Ahead/behind: `git rev-list --left-right --count '@{u}...HEAD'` prints `behind ahead`.
- Worktree: linked when `git rev-parse --absolute-git-dir` differs from `git rev-parse --path-format=absolute --git-common-dir`. Show `git branch --show-current`, else the git dir basename.
- Print the two lines with no trailing newline.
- Test the script by piping sample JSON into `bash ~/.claude/statusline.sh` in a folder, a repo, and a worktree.

Verify: show the user the rendered test output and ask them to confirm it matches the example. Then tell them to restart Claude Code so the new status line loads, and to check it once more after the restart.

## Output style, sandbox, permissions

Union each permissions array with existing entries; never remove an entry the user added.

```json
{
  "outputStyle": "Concise",
  "sandbox": {
    "enabled": true
  },
  "permissions": {
    "allow": [
      "Bash(git status:*)",
      "Bash(git log:*)",
      "Bash(git show:*)",
      "Bash(git diff:*)",
      "Bash(git fetch:*)",
      "Bash(git pull:*)",
      "Bash(git stash:*)",
      "Bash(git branch:*)",
      "Bash(git worktree:*)",
      "Bash(git add:*)",
      "Bash(git commit:*)",
      "Bash(gh pr view:*)",
      "Bash(gh pr diff:*)",
      "Bash(gh pr list:*)",
      "Bash(gh pr checks:*)",
      "Bash(gh pr comment:*)",
      "Bash(gh repo view:*)",
      "Bash(gh issue view:*)",
      "Bash(npm run lint)",
      "Bash(npm run test:*)",
      "Bash(npm run build:*)",
      "Bash(npm run type-check:*)",
      "Bash(npm run format:*)",
      "Bash(jq:*)",
      "Bash(docker ps:*)",
      "Bash(docker logs:*)",
      "Bash(docker compose ps:*)",
      "Bash(docker compose logs:*)",
      "Read(.env.example)",
      "WebSearch"
    ],
    "deny": [
      "Bash(sops:*)",
      "Read(*.enc*)",
      "Read(.env)",
      "Read(.envrc)",
      "Bash(cat:*.env:*)",
      "Bash(rm -rf /)",
      "Bash(chmod -R 777:*)",
      "Bash(gh auth token)",
      "Bash(gh auth logout)",
      "Bash(gh secret:*)",
      "Bash(gh repo delete)",
      "Bash(gh api -X DELETE)",
      "Bash(gh api -X PUT)",
      "Bash(gh api -X PATCH)",
      "Bash(gh api --method DELETE)",
      "Bash(gh api --method PUT)",
      "Bash(gh api --method PATCH)"
    ],
    "ask": [
      "Bash(git push:*)",
      "Bash(git ps:*)",
      "Bash(gh config:*)",
      "Bash(git rebase:*)",
      "Bash(git merge:*)",
      "Bash(git reset:*)"
    ]
  }
}
```
