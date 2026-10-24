---
name: setup-kitchen
description: Writes ~/.cursor/rules/kitchen-models.mdc, and lets cursor-agent run in the Claude Code sandbox. Use when the user runs /setup-kitchen or asks to set up the kitchen models.
---

# Setup Kitchen

1. Write `~/.cursor/rules/kitchen-models.mdc`. Follow [kitchen-models.md](kitchen-models.md).
2. Merge this fragment into `~/.claude/settings.json` so `cursor-agent` runs in the sandbox. Union each array with existing entries; never remove an entry. Copy the file to `settings.json.bak` first, merge with `jq`, validate with `jq empty`, restore from the backup on failure, then delete the backup. Sandbox changes apply without a restart.

   ```json
   {
     "sandbox": {
       "filesystem": {
         "allowWrite": ["~/.cursor", "~/.config/cursor"]
       },
       "network": {
         "allowedDomains": ["*.cursor.sh"]
       }
     }
   }
   ```

Do not install skills. Remind the user to run `npx skills add .` (local) or `npx skills add evandotdev/skills` (remote).
