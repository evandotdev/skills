---
name: cleanup
description: Lists disposable files that skills leave on the local disk, with sizes, and deletes the ones the user approves. Use when the user runs /cleanup or asks to free disk space taken by agent leftovers.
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

   `<repo-root>` is resolved as in [handoff](../handoff/SKILL.md). Use `du -sh` for sizes and `find` for the patterns.

2. **Report.** One line per location: path, file count, size. Then the total.
3. **Ask.** Ask which locations to delete, with the interactive question tool (`AskUserQuestion` in Claude Code, `AskQuestion` in Cursor), multi-select. Nothing found: say so and stop.
4. **Delete.** Delete only the approved files. Delete the matching files, not their parent folders, except under `~/.agents/tmp/`, where subfolders go too.

**Reply:** per location, what was deleted and the space freed; the total freed.
