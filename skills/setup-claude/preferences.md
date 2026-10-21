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
      { "hooks": [{ "type": "command", "command": "wtr \"$(jq -r .worktree_path)\"" }] }
    ]
  }
}
```

- `wtc <name>` checks out the branch if it exists, else creates it, and prints only the worktree path on stdout.
- `wtr <name|path>` removes the worktree at that path, or at `.worktrees/<name with / as _>`.
- The `WorktreeRemove` input field `worktree_path` is unverified. Confirm it against the hooks docs before applying.
