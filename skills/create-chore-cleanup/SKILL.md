---
name: create-chore-cleanup
description: Generates a `chore-cleanup` skill, at system or project level, that lists disposable files skills and agent tools leave on disk, with sizes, and deletes the ones the user approves. Use when the user runs /create-chore-cleanup, or asks for a cleanup skill or to clear leftover agent files.
disable-model-invocation: true
---

# Create chore cleanup

Disposable files depend on the machine and the project: which harnesses, apps, and build tools they use. So this skill writes the cleanup skill for one of them instead of shipping one fixed list. The generated skill is `chore-cleanup`.

## 1. Pick the level

Before anything else, ask with the question tool where to create the skill:

- **System:** for this machine, in `~/.agents/skills/chore-cleanup/`. Scans the home-folder locations below.
- **Project:** for the current repo, in `<repo-root>/.agents/skills/chore-cleanup/`. Scans only inside `<repo-root>`.

`<repo-root>` is `dirname "$(git rev-parse --path-format=absolute --git-common-dir)"`, run in the current folder. Not in a git repo: offer only System.

## 2. Find candidates

System level: check each location below. Keep one only if it exists on this machine.

| Location | What | Delete |
|---|---|---|
| `~/.agents/tmp/` | Temporary files, including `/browser` screenshots | Contents, subfolders too |
| `~/.agents/handoff/` | Handoff docs older than 7 days | Matching files |
| `~/.cursor/mcp.json.bak`, `~/.claude/settings.json.bak` | Backups left by `/setup-kitchen` and `/setup-claude` | Files |
| `~/.agents/skills/` | Skills whose `~/.agents/.skill-lock.json` entry has `sourceType: local` but whose source folder no longer has `skills/<name>/` (stale after renames) | `pnpx skills remove -g -y <name>` |
| `pnpx skills list -g`, "Missing (in the lock file, not on disk)" | Stale lock entries, by name (no size) | `pnpx skills remove -g -y <name>` |

Project level: check `<repo-root>/.agents/handoff/` and `<repo-root>/.agents/plans/` (handoff docs and plans older than 7 days) and `<repo-root>/.agents/tmp/`, then look for gitignored build output, caches, and logs (`git status --ignored --short`), never tracked files.

System level: then look for machine-specific candidates, and ask the user about each one before adding it:

- Caches and logs of installed agent apps (for example under `~/Library/Caches/` and `~/Library/Application Support/<app>/` on macOS, `~/.cache/` on Linux): cache folders whole, logs older than 7 days.
- Build leftovers in folders the user names (for example LaTeX `*.aux`, `*.log`, `*.fls`, `*.fdb_latexmk`, `*.out`, `*.xdv`, `*.synctex.gz`).

Ask with the question tool, multi-select, which candidates to include, and whether the user has other folders to add.

## 3. Write the skill

Write `SKILL.md` in the chosen level's folder, then link it for Claude Code from the matching `.claude/skills/`: `ln -sfn ../../.agents/skills/chore-cleanup <base>/.claude/skills/chore-cleanup`, where `<base>` is `~` or `<repo-root>`. Ask before overwriting an existing one; show the diff. System level: use full paths with `~`. Project level: use paths relative to the repo root, so the skill works in any clone.

The generated skill must:

- Have frontmatter `name: chore-cleanup` and a description saying it lists and deletes disposable files on approval, run with /chore-cleanup.
- Be manual only, and never delete without the user's approval in that run.
- **Scan:** hold the chosen locations as a table of location, what, and delete rule. Skip a location that does not exist. Use `du -sh` for sizes and `find` for patterns and ages.
- **Report:** one line per location (path, file count, size), then the total.
- **Ask:** which locations to delete, with the question tool, multi-select. Nothing found: say so and stop.
- **Delete:** only approved files, per each row's delete rule. Delete matching files, not their parent folders, unless the rule says whole folder.
- End with `**Reply:** per location, what was deleted and the space freed; the total freed.`

## 4. Prove it

Run the generated skill's Scan and Report steps once, without deleting. Fix any location that errors.

**Reply:** the chosen level, the generated skill's path, its locations, and the scan report from step 4.
