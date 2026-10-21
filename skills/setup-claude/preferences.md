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
