# Preferences

Prose for the hooks in [claude-settings.json](claude-settings.json) and [codex-hooks.json](codex-hooks.json): why each exists, what it needs, and its symlink step. Covers Claude Code and Codex. Only the Claude status line below is merged from here. Add new preferences here, not in `SKILL.md`.

## Worktrees

Create and remove worktrees under `<repo>/.worktrees/` with `wtc` and `wtr` helpers on `PATH`. Prompt user to provide `wtc` and `wtr` from `evandotdev/.dotfiles` when not found via `command -v wt{c,r}`. Read the `wtc` and `wtr` scripts to figure out what they do. Claude Code only: Codex has no worktree hook events.

## Global agent instructions

Symlink [global-AGENTS.md](global-AGENTS.md) from this repo (`~/repos/skills/skills/setup-kitchen/global-AGENTS.md`) to both `~/.claude/CLAUDE.md` (Claude Code) and `~/.codex/AGENTS.md` (Codex) with `ln -sfn` (ask before replacing a different file or link). Edit the repo copy; agents load it at session start. The name is not `AGENTS.md` so agents working in this repo don't load it as folder instructions.

## Orca question hook

When the agent's last message needs a reply, mark its Orca pane as waiting so it shows under "Needs You", with the question or blocker as the card text. It checks, in order: a `NEEDS_INPUT: <reason>` line, any line ending with `?` (code blocks ignored), then asks `claude -p` (Haiku 5.5, high effort, fast mode) in the background. Symlink [orca-question-wait.sh](orca-question-wait.sh) from this repo (`~/repos/skills/skills/setup-kitchen/orca-question-wait.sh`) to `~/.claude/hooks/orca-question-wait.sh` with `ln -sfn` (ask before replacing a different file), and make sure it is executable. Claude Code runs it from the `Stop` hook in claude-settings.json.

Codex runs the same script as `orca-question-wait.sh codex` from the `Stop` hook in codex-hooks.json. Orca drops Elicitation for Codex, so the script sends a PermissionRequest through `codex-hook.sh` instead; only Orca's dashboard sees it.

Needs `jq` and Orca's `~/.orca/agent-hooks/<agent>-hook.sh`; without them the hook exits silently. The Haiku check needs `claude` on `PATH`; without it the hook prints `claude not installed` and exits 1.

## Subagent slug check

Block a Claude Code subagent whose `model` or `effort` is unset or whose description does not start with its model slug, `<family>-<version>-<effort>: ` (e.g. `haiku-5.5-medium: Find callers`). Symlink [subagent-slug-check.sh](subagent-slug-check.sh) from this repo (`~/repos/skills/skills/setup-kitchen/subagent-slug-check.sh`) to `~/.claude/hooks/subagent-slug-check.sh` with `ln -sfn` (ask before replacing a different file), and make sure it is executable. Claude Code runs it from the `PreToolUse` hook on `Agent` in claude-settings.json. Needs `jq`; without it the hook allows every call.

## ultracave

Loads the ultracave skill at session start so replies stay terse. Claude Code prints `~/.agents/skills/ultracave/SKILL.md`; Codex adds the same file as `additionalContext` JSON. Needs the ultracave skill from step 5.

## Status line

Three lines, plus a fourth while subagents run. Symlink [claude-statusline.sh](claude-statusline.sh) from this repo (`~/repos/skills/skills/setup-kitchen/claude-statusline.sh`) to `~/.claude/statusline.sh` with `ln -sfn` (ask before replacing a different file), then set `statusLine`. The script renders the format below; the notes after it say how, for edits to the script:

```json
{
  "statusLine": {
    "type": "command",
    "command": "bash ~/.claude/statusline.sh",
    "refreshInterval": 2
  }
}
```

`refreshInterval` keeps the subagent line current while the main session waits on background agents.

Example:

```
opus-5-5 (low) | ctx: 11% | 5h: 18% (in 3h40m) | 7d: 21% (in 5d4h) | ✔ 9 mcps (3% ctx) ⚠ neon, stripe
feat/x | ~/pro/acm/.worktrees/acme-web/feat-x +2 -0
y***u@example.com | fast: off
⎇ Explore·sonnet/medium ×3
```

- Line 1: model slug, effort in parentheses, then context, 5h, and 7d usage percent, each limit followed by time to reset `(in 3h40m)` or `(in 5d4h)`, then MCP status: `✔ N mcps` for connected servers and `(X% ctx)` for the estimated share of the context window MCP takes, then `⚠` and the names of servers with issues, comma-separated. No error messages.
- Line 2: cwd with `~` for home.
  - Folder: `~/code/app`
  - Git repo: `~/code/app +X -Y`, X commits ahead and Y behind upstream. Show `+0 -0` instead of hiding it.
  - Linked git worktree if inside one: `branch/worktree name | ~/code/app +X -Y`. Cut each folder before `/.worktrees/` to its first 3 letters, keeping a leading dot. Show `.worktrees` and the folders after it in full: `feat/x | ~/pro/acm/.worktrees/acme-web/feat-x +0 -0` for `~/projects/acme/.worktrees/acme-web/feat-x`.
- Line 3: the logged-in account email, masked to the first and last character before `@` (`y***u@example.com`), then `| fast: on|off`. No email: show only `fast: on|off`.
- Line 4: running subagents grouped by type, model, and effort: `Type·model/effort ×N`, groups separated by two spaces. Hide the line when none run.
- Colors (bold ANSI): model with effort and the worktree name in white (`\e[1;97m`). 5h usage green (`\e[1;32m`) under 40%, orange (`\e[1;38;5;208m`) from 40%, red (`\e[1;31m`) from 80%.

Script rules:

- Read status JSON from stdin with `jq`.
- Slug: `.model.id`, `claude-opus-5-5[1m]` → `opus-5-5`. Fall back to `.model.display_name`.
- Effort: `.effort.level`. Fast: `on` when `.fast_mode` is `true`, else `off`.
- Usage: `.context_window.used_percentage`, `.rate_limits.five_hour.used_percentage`, `.rate_limits.seven_day.used_percentage`, rounded to whole numbers. Show all three segments as soon as Claude Code starts. Render a missing or null field as `0%`, e.g. `ctx: 0%` before any context is used.
- Resets: `.rate_limits.five_hour.resets_at` and `.rate_limits.seven_day.resets_at`, Unix epoch seconds. Show time left from now as the two largest units, `XdYh`, `XhYm`, or `Xm`. Omit the parentheses when the field is missing.
- MCP context: the status JSON has no per-category token counts. When the user ran `/context` this session, its output is in `.transcript_path`: sum the percentages of the last `| MCP tools |` and `| MCP server instructions |` rows. A headless `claude -p /context` loads no MCP servers, so do not run it. Otherwise estimate: in `.transcript_path`, sum the characters of the latest `mcp_instructions_delta` attachment's `addedBlocks` and of `mcp__*` names in `deferred_tools_delta` `addedNames`, divide by 4 for tokens, then by `.context_window.context_window_size`. Round to a whole percent; hide `(X% ctx)` when there is no transcript.
- Cwd: `.workspace.current_dir`, else `.cwd`. Replace a leading `$HOME` with `~`.
- MCP: parse `claude mcp list` output, cached 60 seconds in `${TMPDIR:-/tmp}/statusline-mcp`, because `refreshInterval` reruns the script every 2 seconds. The command takes seconds, so refresh in a background subshell guarded by a `mkdir` lock (clear a lock older than 2 minutes), write to a temp file, and `mv` it over the cache; render the stale cache meanwhile. Never truncate the cache in place, or runs during a refresh show no MCP segment. Each server line is `name: target - <symbol> <status>`. Count `Connected` lines. For the rest, take the name before the first `: `, drop a leading `claude.ai `, and lowercase it. Hide the segment when the command prints no servers.
- Email: `.oauthAccount.emailAddress` from `${CLAUDE_CONFIG_DIR:-$HOME}/.claude.json`. The status JSON has no email, and this path follows the active account when `CLAUDE_CONFIG_DIR` is set.
- Pass `--no-optional-locks` to every git call so the status line never takes the index lock.
- Ahead/behind: `git rev-list --left-right --count '@{u}...HEAD'` prints `behind ahead`.
- Worktree: linked when `git rev-parse --absolute-git-dir` differs from `git rev-parse --path-format=absolute --git-common-dir`. Show `git branch --show-current`, else the git dir basename.
- Subagents: read `${transcript_path%.jsonl}/subagents/agent-*.meta.json` (fields `agentType`, `model`, `effort`, `finished`). Keep entries without `finished` whose `agent-*.jsonl` changed in the last minute; killed agents never set `finished`. Show a missing model as `inherit` and a missing effort as `-`.
- Print the lines with no trailing newline.
- Test the script by piping sample JSON into `bash ~/.claude/statusline.sh` in a folder, a repo, and a worktree. Run tests outside the sandbox so `claude mcp list` can reach remote servers.

Verify: show the user the rendered test output and ask them to confirm it matches the example. Then tell them to restart Claude Code so the new status line loads, and to check it once more after the restart.
