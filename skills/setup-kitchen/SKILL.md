---
name: setup-kitchen
description: Writes ~/.cursor/rules/kitchen-models.mdc, lets cursor-agent run in the Claude Code sandbox, installs the Orca question hook, adds the Playwright MCP server to Cursor and Codex, and installs third-party skills (open-seo, Emil Kowalski's, find-skills, socratic-tutor, ultracave, Payload, Orca, Cloudflare). Use when the user runs /setup-kitchen or asks to set up the kitchen models.
---

# Setup Kitchen

Before step 1, list the steps below, one line each, with what it changes and why, e.g. `Playwright MCP for Cursor and Codex` — lets `/browser` drive Chrome. List each third-party skill source in step 5 and each settings entry in step 2 as its own line. Ask with the question tool and run only those picked.

1. Write `~/.cursor/rules/kitchen-models.mdc`. Follow [kitchen-models.md](kitchen-models.md). `kitchen-models.mdc` is generated only at `~/.cursor/rules/`; its source is `kitchen-models.md`.
2. Merge [claude-settings.json](claude-settings.json) into `~/.claude/settings.json` per [merge-json.md](../setup-claude/merge-json.md), so `cursor-agent` and `orca` run outside the sandbox and Claude Code launches [/browser](../browser/SKILL.md) runs without a prompt. Sandbox changes apply without a restart.
   - Install the Orca question hook per its section in [preferences.md](../setup-claude/preferences.md#orca-question-hook).
3. Add the `playwright` MCP server for [/browser](../browser/SKILL.md). Skip a CLI that already has a `playwright` server. Do not add it to Claude Code: Claude Code delegates browsing to `cursor-agent`.
   - Cursor: merge into `~/.cursor/mcp.json` per merge-json.md: `{"mcpServers": {"playwright": {"command": "npx", "args": ["@playwright/mcp@0.0.83", "--extension"]}}}`
   - Codex: append to `~/.codex/config.toml`:
     ```toml
     [mcp_servers.playwright]
     command = "npx"
     args = ["@playwright/mcp@0.0.83", "--extension"]
     ```
   - Cursor CLI: merge [cursor-cli-config.json](cursor-cli-config.json) into `~/.cursor/cli-config.json` per merge-json.md, so headless `cursor-agent -p` may call Playwright tools and run `orca` without `--force`.
   - Tell the user to install the Playwright MCP Bridge Chrome extension and restart Cursor and Codex.
   - To bump the version, pick the newest non-prerelease published at least 14 days ago.
4. List broken skill symlinks with `find <dir> -maxdepth 1 -type l ! -exec test -e {} \; -print` for `~/.claude/skills` and `~/.agents/skills`. Report each one; do not delete.
   - Find stale skills: run `npx skills list -g` and read its "Missing (in the lock file, not on disk)" section. Ask with the question tool which to remove, then run `npx skills remove -g -y <skill name>` for each one picked.
5. Install third-party skills globally, so every machine has the same set. Skip a source whose skills are already in `~/.agents/.skill-lock.json` under that `source`.
   - `npx skills add -g every-app/open-seo`
   - `npx skills add -g emilkowalski/skills`
   - `npx skills add -g vercel-labs/skills@find-skills`
   - `npx skills add -g janestreet/agent_skills@socratic-tutor`
   - `npx skills add -g JuliusBrussee/caveman@ultracave`
   - `npx skills add -g payloadcms/skills`
   - `npx skills add -g stablyai/orca@orca-cli`
   - `npx skills add -g stablyai/orca@orchestration`
   - `npx skills add -g stablyai/orca@orca-computer-use`
   - `npx skills add -g stablyai/orca@orca-linear`
   - `npx skills add -g cloudflare/skills --skill "*"`

Do not install this repo's skills. Remind the user to run `npx skills add -g .` (local) or `npx skills add -g evandotdev/skills` (remote).

**Reply:** files written or merged, MCP servers added or skipped per CLI, broken skill symlinks found, stale skills removed or kept, third-party skill sources installed or skipped.
