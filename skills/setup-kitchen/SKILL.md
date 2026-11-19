---
name: setup-kitchen
description: Writes ~/.cursor/rules/kitchen-models.mdc, lets cursor-agent run in the Claude Code sandbox, and adds the Playwright MCP server to Cursor and Codex. Use when the user runs /setup-kitchen or asks to set up the kitchen models.
---

# Setup Kitchen

1. Write `~/.cursor/rules/kitchen-models.mdc`. Follow [kitchen-models.md](kitchen-models.md).
2. Merge this fragment into `~/.claude/settings.json` per [merge-json.md](../setup-claude/merge-json.md) so `cursor-agent` runs in the sandbox. Sandbox changes apply without a restart.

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

3. Add the `playwright` MCP server for [/browser](../browser/SKILL.md). Skip a CLI that already has a `playwright` server. Do not add it to Claude Code: Claude Code delegates browsing to `cursor-agent`.
   - Cursor: merge into `~/.cursor/mcp.json` per merge-json.md: `{"mcpServers": {"playwright": {"command": "npx", "args": ["@playwright/mcp@0.0.83", "--extension"]}}}`
   - Codex: append to `~/.codex/config.toml`:
     ```toml
     [mcp_servers.playwright]
     command = "npx"
     args = ["@playwright/mcp@0.0.83", "--extension"]
     ```
   - Tell the user to install the Playwright MCP Bridge Chrome extension and restart Cursor and Codex.
   - To bump the version, pick the newest non-prerelease published at least 14 days ago.

Do not install skills. Remind the user to run `npx skills add .` (local) or `npx skills add evandotdev/skills` (remote).
