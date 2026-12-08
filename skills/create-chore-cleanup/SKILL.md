---
name: create-chore-cleanup
description: Generates a machine-local `chore-cleanup` skill that lists disposable files skills and agent tools leave on this disk, with sizes, and deletes the ones the user approves. Use when the user runs /create-chore-cleanup, or asks for a cleanup skill or to clear leftover agent files.
---

# Create chore cleanup

Disposable files depend on the machine: which harnesses, apps, and projects it has. So this skill writes the cleanup skill for this machine instead of shipping one fixed list. The generated skill is `chore-cleanup`.

## 1. Find candidates

Check each location below. Keep one only if it exists on this machine.

| Location | What | Delete |
|---|---|---|
| `~/.agents/tmp/` | Temporary files, including `/browser` screenshots | Contents, subfolders too |
| `~/.agents/handoff/`, `<repo-root>/.agents/handoff/` | Handoff docs older than 7 days | Matching files |
| `~/.cursor/mcp.json.bak`, `~/.claude/settings.json.bak` | Backups left by `/setup-kitchen` and `/setup-claude` | Files |
| `~/.agents/skills/` | Skills whose `~/.agents/.skill-lock.json` entry has `sourceType: local` but whose source folder no longer has `skills/<name>/` (stale after renames) | `npx skills remove -g -y <name>` |
| `npx skills list -g`, "Missing (in the lock file, not on disk)" | Stale lock entries, by name (no size) | `npx skills remove -g -y <name>` |

`<repo-root>` is `dirname "$(git rev-parse --path-format=absolute --git-common-dir)"`, run in the current folder.

Then look for machine-specific candidates, and ask the user about each one before adding it:

- Caches and logs of installed agent apps (for example under `~/Library/Caches/` and `~/Library/Application Support/<app>/` on macOS, `~/.cache/` on Linux): cache folders whole, logs older than 7 days.
- Build leftovers in folders the user names (for example LaTeX `*.aux`, `*.log`, `*.fls`, `*.fdb_latexmk`, `*.out`, `*.xdv`, `*.synctex.gz`).

Ask with the question tool, multi-select, which candidates to include, and whether the user has other folders to add.

## 2. Write the skill

Write `~/.agents/skills/chore-cleanup/SKILL.md`, then link it for Claude Code: `ln -sfn ../../.agents/skills/chore-cleanup ~/.claude/skills/chore-cleanup`. Ask before overwriting an existing one; show the diff. Use full paths with `~`, since the skill runs on this machine only.

The generated skill must:

- Have frontmatter `name: chore-cleanup` and a description saying it lists and deletes disposable files on approval, run with /chore-cleanup.
- Be manual only, and never delete without the user's approval in that run.
- **Scan:** hold the chosen locations as a table of location, what, and delete rule. Skip a location that does not exist. Use `du -sh` for sizes and `find` for patterns and ages.
- **Report:** one line per location (path, file count, size), then the total.
- **Ask:** which locations to delete, with the question tool, multi-select. Nothing found: say so and stop.
- **Delete:** only approved files, per each row's delete rule. Delete matching files, not their parent folders, unless the rule says whole folder.
- End with `**Reply:** per location, what was deleted and the space freed; the total freed.`

## 3. Prove it

Run the generated skill's Scan and Report steps once, without deleting. Fix any location that errors.

**Reply:** the generated skill's path, its locations, and the scan report from step 3.
