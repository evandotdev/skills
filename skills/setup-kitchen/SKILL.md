---
name: setup-kitchen
description: Writes ~/.cursor/rules/kitchen-models.mdc, merges Claude Code settings (env, model picker, sandbox, permissions, hooks, status line), merges Codex settings, response style and Orca question hooks, installs the Codex status line, adds the Playwright MCP server to Cursor, and installs third-party skills (open-seo, Emil Kowalski's, find-skills, socratic-tutor, Payload, Orca, Cloudflare). Use when the user invokes the setup-kitchen skill or asks to set up the kitchen models.
disable-model-invocation: true
---
# Setup Kitchen

Files from this repo install as symlinks (`ln -sfn`) to the repo copy, never copies, so edits here apply live.

Before step 1, list the steps below, one line each, with what it changes and why, e.g. `Playwright MCP for Cursor and Codex` — lets `/browser` drive Chrome. List each third-party skill source in step 5 and each settings entry in steps 2 and 3 as its own line. Ask with the question tool and run only those picked.

1. Write `~/.cursor/rules/kitchen-models.mdc`. Follow [kitchen-models.md](kitchen-models.md). `kitchen-models.mdc` is generated only at `~/.cursor/rules/`; its source is `kitchen-models.md`.
2. Merge [claude-settings.json](claude-settings.json) into `~/.claude/settings.json` per [merge-json.md](merge-json.md): env, model picker, memory off, compaction, `Proactive` output style, hooks (response style on `SessionStart` and `UserPromptSubmit`, worktrees, Orca question hook, subagent slug check), sandbox, and permissions. Union each permissions array and `sandbox.excludedCommands` with existing entries; never remove one the user added. `cursor-agent` and `orca` run outside the sandbox, and `git add` and `git commit` too, since the sandbox blocks writes to `.git` outside the working directory. Sandbox changes apply without a restart.
   - Do the symlink steps and checks in [preferences.md](preferences.md) for each hook picked, and install its status line as its own listed step. Stop and report any helper it needs that is missing from `PATH` (`command -v`).
3. Merge [codex-config.toml](codex-config.toml) into `~/.codex/config.toml` for shared settings. Merge [astra.config.toml](astra.config.toml) into `~/.codex/astra.config.toml` for `codex -p astra` and [sol.config.toml](sol.config.toml) into `~/.codex/sol.config.toml` for `codex -p sol`. Merge [codex-hooks.json](codex-hooks.json) (response style on `SessionStart` and `UserPromptSubmit`, Orca question hook on `Stop`, subagent and worktree checks on `PreToolUse` per [preferences.md](preferences.md)) into `~/.codex/hooks.json` the same way.
   - Offer the global permission profile, network proxy, shell filters, auto-review and [codex.rules](codex.rules) together. Check that the user keeps projects under `~/repos` and flag conflicting legacy sandbox settings. Install the rules as a regular file at `~/.codex/rules/global.rules` so a writable checkout cannot silently change active approvals. Preserve unrelated rules. Review conflicting allowances, including shell wrappers for `gh api`, and remove those selected. Validate with `codex execpolicy check --rules ~/.codex/rules/global.rules -- gh api /user` (expect `prompt`). Restart Codex and verify the active profile. Browser and MCP access have separate controls.
   - For TOML, edit only the selected keys in place. Replace selected values and arrays, preserving sibling keys, comments and local tables such as project trust and hook trust. If `features.code_mode` is a boolean, convert it to the template's table form before setting `enabled`. Validate the existing file and the candidate with a TOML parser before writing. Create a missing file from the selected entries.
   - Offer the Codex status line as one choice. Check for Python 3.8 or newer, then symlink [codex-statusline.py](codex-statusline.py) from this repo (`~/repos/skills/skills/setup-kitchen/codex-statusline.py`) to `~/.codex/statusline.py` with `ln -sfn` (ask before replacing a different file), and remove a leftover `~/.codex/multiline.py` copy after the config points at the link. Merge `mcp_servers.multiline`, `tui.status_line_provider`, and `features.tui_extensions_statusline` together. Resolve `python3` and expand the script path to absolute paths before writing the MCP command and args. Restart Codex to load the provider.
   - Offer both response style hooks as one choice. Keep their commands identical except for `hookEventName`. For hooks, validate both JSON files and append missing hook groups to the corresponding event arrays in their existing order. Match identical groups by JSON value. Orca installs and owns its own hook entries; never add or edit them. Preserve unrelated groups and validate the candidate before writing. Create a missing file from the selected groups. Skip writes when nothing changed. Leave hook trust to Codex. For a new or changed hook, tell the user to review it in `/hooks`.
   - Add Playwright MCP for [/browser](../browser/SKILL.md) in Cursor if it is missing. Claude Code delegates browsing to `cursor-agent`.
   - Cursor: merge into `~/.cursor/mcp.json` per merge-json.md: `{"mcpServers": {"playwright": {"command": "pnpx", "args": ["@playwright/mcp@0.0.83", "--extension"]}}}`
   - Cursor CLI: merge [cursor-cli-config.json](cursor-cli-config.json) into `~/.cursor/cli-config.json` per merge-json.md, so headless `cursor-agent -p` may call Playwright tools and run `orca` without `--force`.
   - Tell the user to install the Playwright MCP Bridge Chrome extension and restart Cursor and Codex.
   - When updating Playwright, keep the Cursor command and Codex template on the same version. Pick the newest non-prerelease published at least 14 days ago.
4. List broken skill symlinks with `find <dir> -maxdepth 1 -type l ! -exec test -e {} \; -print` for `~/.claude/skills` and `~/.agents/skills`. Report each one; do not delete.
   - Find stale skills: run `pnpx skills list -g` and read its "Missing (in the lock file, not on disk)" section. Ask with the question tool which to remove, then run `pnpx skills remove -g -y <skill name>` for each one picked.
5. Install third-party skills globally, so every machine has the same set. Skip a source whose skills are already in `~/.agents/.skill-lock.json` under that `source`.

Global scope

- `pnpx skills add -g stablyai/orca@orca-cli`
- `pnpx skills add -g stablyai/orca@orchestration`
- `pnpx skills add -g emilkowalski/skills`
- `pnpx skills add -g vercel-labs/skills@find-skills`
- `pnpx skills add -g janestreet/agent_skills@socratic-tutor`
- `pnpx skills add -g shadcn/improve`


As needed

- `pnpx skills add -g every-app/open-seo`
- `pnpx skills add -g payloadcms/skills`
- `pnpx skills add -g cloudflare/skills`

MCPs as needed

- https://github.com/AminForou/mcp-gsc

Do not install this repo's skills. Remind the user to run `pnpx skills add -g .` (local) or `pnpx skills add -g evandotdev/skills` (remote).

**Reply:** files written or merged, MCP servers added or skipped per CLI, broken skill symlinks found, stale skills removed or kept, third-party skill sources installed or skipped.
