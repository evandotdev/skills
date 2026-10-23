# Claude Code preferences

Merge this fragment into `~/.claude/settings.json`. Add new preferences here, not in `SKILL.md`.

## Worktrees

Create and remove worktrees under `<repo>/.worktrees/` with the `wtc` and `wtr` helpers from `~/.dotfiles/zsh/.local/bin/`.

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
opus-5-5 (low) fast: off | ctx: 9% | 5h: 2% | 7d: 60% | ✔ 9 mcps ⚠ neon, stripe
~/personal/skills +2 -0 | you@example.com
```

- Line 1: model slug, effort in parentheses, `fast: on|off`, then context, 5h, and 7d usage percent, then MCP status: `✔ N mcps` for connected servers, then `⚠` and the names of servers with issues, comma-separated. No error messages.
- Line 2: cwd with `~` for home.
  - Folder: `~/personal/skills`
  - Git repo: `~/personal/skills +X -Y`, X commits ahead and Y behind upstream. Show `+0 -0` instead of hiding it.
  - Linked git worktree if inside one: `~/personal/skills (branch/worktree name)`
- Line 2 ends with ` | ` and the logged-in account email. Hide the segment when no email is found.

Script rules:

- Read status JSON from stdin with `jq`.
- Slug: `.model.id`, `claude-opus-5-5[1m]` → `opus-5-5`. Fall back to `.model.display_name`.
- Effort: `.effort.level`. Fast: `on` when `.fast_mode` is `true`, else `off`.
- Usage: `.context_window.used_percentage`, `.rate_limits.five_hour.used_percentage`, `.rate_limits.seven_day.used_percentage`, rounded to whole numbers. Show all three segments as soon as Claude Code starts. Render a missing or null field as `0%`, e.g. `ctx: 0%` before any context is used.
- Cwd: `.workspace.current_dir`, else `.cwd`. Replace a leading `$HOME` with `~`.
- MCP: parse `claude mcp list` output on every render; do not cache it in a file. Each server line is `name: target - <symbol> <status>`. Count `Connected` lines. For the rest, take the name before the first `: `, drop a leading `claude.ai `, and lowercase it. Hide the segment when the command prints no servers.
- Email: `.oauthAccount.emailAddress` from `${CLAUDE_CONFIG_DIR:-$HOME}/.claude.json`. The status JSON has no email, and this path follows the active account when `CLAUDE_CONFIG_DIR` is set.
- Pass `--no-optional-locks` to every git call so the status line never takes the index lock.
- Ahead/behind: `git rev-list --left-right --count '@{u}...HEAD'` prints `behind ahead`.
- Worktree: linked when `git rev-parse --absolute-git-dir` differs from `git rev-parse --path-format=absolute --git-common-dir`. Show `git branch --show-current`, else the git dir basename.
- Print the two lines with no trailing newline.
- Test the script by piping sample JSON into `bash ~/.claude/statusline.sh` in a folder, a repo, and a worktree. Run tests outside the sandbox so `claude mcp list` can reach remote servers.

Verify: show the user the rendered test output and ask them to confirm it matches the example. Then tell them to restart Claude Code so the new status line loads, and to check it once more after the restart.

## Session name

Name each session from its first prompt so the name shows on the prompt bar above the input:

```
─────── session_name ─
❯
──────────────────────
```

Write a bash script to `~/.claude/session-title.sh` (ask before overwriting a different one), then add the hook:

```json
{
  "hooks": {
    "UserPromptSubmit": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "bash ~/.claude/session-title.sh",
            "timeout": 30
          }
        ]
      }
    ]
  }
}
```

Script rules:

- Read hook JSON from stdin with `jq`.
- Exit with no output when `.session_title` is set. A name from `claude -n`, `/rename`, or an earlier run of this hook wins, so only the first prompt is named.
- Exit with no output when `.prompt` is empty.
- Generate the name with Haiku at low effort: `claude -p --model haiku --effort low --no-session-persistence --settings '{"disableAllHooks":true}'`. Disabling hooks stops the inner run from re-running this hook.
- Ask for 2-5 words in kebab case that name the task, with no other output. Pass the prompt on stdin and cut it to its first 2000 characters.
- Lowercase the result, replace characters other than `a-z`, `0-9`, and `-` with `-`, collapse repeats, trim leading and trailing `-`, and keep the first 50 characters.
- Exit with no output when the name is empty or `claude` fails. Never block the prompt.
- Print `{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","sessionTitle":"<name>"}}`, built with `jq -n --arg`.

Verify: pipe `{"prompt":"create a skill that removes AI slop"}` into the script and check it prints a kebab-case title. Pipe `{"prompt":"x","session_title":"kept"}` and check it prints nothing. Then ask the user to restart Claude Code, send a first message, and confirm the name appears on the prompt bar.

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
