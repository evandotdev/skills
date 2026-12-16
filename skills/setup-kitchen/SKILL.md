---
name: setup-kitchen
description: Writes ~/.cursor/rules/kitchen-models.mdc, merges Claude Code settings (env, model picker, sandbox, permissions, hooks, status line), adds the Playwright MCP server to Cursor and Codex, and installs third-party skills (open-seo, Emil Kowalski's, find-skills, socratic-tutor, ultracave, Payload, Orca, Cloudflare). Use when the user runs /setup-kitchen or asks to set up the kitchen models.
disable-model-invocation: true
---
# Setup Kitchen

Before step 1, list the steps below, one line each, with what it changes and why, e.g. `Playwright MCP for Cursor and Codex` — lets `/browser` drive Chrome. List each third-party skill source in step 5 and each settings entry in step 2 as its own line. Ask with the question tool and run only those picked.

1. Write `~/.cursor/rules/kitchen-models.mdc`. Follow [kitchen-models.md](kitchen-models.md). `kitchen-models.mdc` is generated only at `~/.cursor/rules/`; its source is `kitchen-models.md`.
2. Merge [claude-settings.json](claude-settings.json) into `~/.claude/settings.json` per [merge-json.md](merge-json.md): env, model picker, compaction, output style, the ultracave hook, sandbox, and permissions. Union each permissions array and `sandbox.excludedCommands` with existing entries; never remove one the user added. `cursor-agent` and `orca` run outside the sandbox, and `git add` and `git commit` too, since the sandbox blocks writes to `.git` outside the working directory. Sandbox changes apply without a restart.
   - Install each section of [preferences.md](preferences.md) (worktree hooks, Orca question hook, status line) as its own listed step. Stop and report any helper it needs that is missing from `PATH` (`command -v`).
3. Add the `playwright` MCP server for [/browser](../browser/SKILL.md). Skip a CLI that already has a `playwright` server. Do not add it to Claude Code: Claude Code delegates browsing to `cursor-agent`.
   - Cursor: merge into `~/.cursor/mcp.json` per merge-json.md: `{"mcpServers": {"playwright": {"command": "pnpx", "args": ["@playwright/mcp@0.0.83", "--extension"]}}}`
   - Codex: append to `~/.codex/config.toml`:
     ```toml
     [mcp_servers.playwright]
     command = "pnpx"
     args = ["@playwright/mcp@0.0.83", "--extension"]
     ```
   - Cursor CLI: merge [cursor-cli-config.json](cursor-cli-config.json) into `~/.cursor/cli-config.json` per merge-json.md, so headless `cursor-agent -p` may call Playwright tools and run `orca` without `--force`.
   - Tell the user to install the Playwright MCP Bridge Chrome extension and restart Cursor and Codex.
   - To bump the version, pick the newest non-prerelease published at least 14 days ago.
4. List broken skill symlinks with `find <dir> -maxdepth 1 -type l ! -exec test -e {} \; -print` for `~/.claude/skills` and `~/.agents/skills`. Report each one; do not delete.
   - Find stale skills: run `pnpx skills list -g` and read its "Missing (in the lock file, not on disk)" section. Ask with the question tool which to remove, then run `pnpx skills remove -g -y <skill name>` for each one picked.
5. Install third-party skills globally, so every machine has the same set. Skip a source whose skills are already in `~/.agents/.skill-lock.json` under that `source`.

Global scope

- `pnpx skills add -g stablyai/orca@orca-cli`
- `pnpx skills add -g stablyai/orca@orchestration`
- `pnpx skills add -g emilkowalski/skills`
- `pnpx skills add -g vercel-labs/skills@find-skills`
- `pnpx skills add -g janestreet/agent_skills@socratic-tutor`
- `pnpx skills add -g JuliusBrussee/caveman@ultracave`


As needed

- `pnpx skills add -g every-app/open-seo`
- `pnpx skills add -g payloadcms/skills`
- `pnpx skills add -g cloudflare/skills`

Do not install this repo's skills. Remind the user to run `pnpx skills add -g .` (local) or `pnpx skills add -g evandotdev/skills` (remote).

**Reply:** files written or merged, MCP servers added or skipped per CLI, broken skill symlinks found, stale skills removed or kept, third-party skill sources installed or skipped.