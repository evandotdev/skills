---
name: cleanup
description: Lists disposable files that skills leave on the local disk, with sizes, and deletes the ones the user approves. Run with /cleanup.
disable-model-invocation: true
---

# Cleanup

Manual only. Never delete without the user's approval in this run.

1. **Scan.** Check each location. Skip a location that does not exist.

   | Location | What |
   |---|---|
   | `~/.agents/tmp/` | Temporary files, including `/browser` screenshots |
   | `~/.agents/handoff/`, `<repo-root>/.agents/handoff/` | Handoff docs older than 7 days |
   | `~/personal/cv-private/` (recursive) | LaTeX build files: `*.aux`, `*.fls`, `*.fdb_latexmk`, `*.log`, `*.out`, `*.xdv`, `*.synctex.gz` |
   | `~/.cursor/mcp.json.bak`, `~/.claude/settings.json.bak` | Leftover backups from `/setup-kitchen` and `/setup-claude` |
   | `~/Library/Application Support/orca/Cache`, `Code Cache`, `GPUCache`, `DawnGraphiteCache`, `DawnWebGPUCache` (each folder) | Orca caches, whole folder |
   | `~/Library/Caches/com.stablyai.orca` | Orca cache, whole folder |
   | `~/Library/Application Support/orca/logs/` | Orca logs older than 7 days (`find -mtime +7 -type f`) |
   | `~/.agents/skills/` | Skills whose `~/.agents/.skill-lock.json` source is this repo but with no matching `<repo-root>/skills/<name>/` (stale after renames), whole folder |
   | `npx skills list -g`, "Missing (in the lock file, not on disk)" section | Stale skills, by name (no size) |

   `<repo-root>` is `dirname "$(git rev-parse --path-format=absolute --git-common-dir)"`. Use `du -sh` for sizes and `find` for the patterns.

2. **Report.** One line per location: path, file count, size. Then the total.
3. **Ask.** Ask which locations to delete, with the question tool, multi-select. Nothing found: say so and stop.
4. **Delete.** Delete only the approved files. Delete the matching files, not their parent folders, except under `~/.agents/tmp/`, where subfolders go too, and the Orca cache folders and stale skill folders, which are removed whole. Remove each approved stale skill with `npx skills remove -g -y <skill name>`.

**Reply:** per location, what was deleted and the space freed; the total freed.
