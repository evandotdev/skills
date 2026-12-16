# Orca workers

Use only when the user asks for a Cursor, Codex, or other non-native worker. Load `/orchestration` (or `orca skills get orchestration`) and follow its coordinator loop and safety floor. Only the coordinator runs `worker-start`.

1. `orca status --json`. Orca unavailable: stop and return the blocker; do not fall back silently.
2. Check the worker's CLI is logged in and has every MCP server the TODOs need, plus `playwright` when a TODO verifies UI. Cursor: `cursor-agent status` (else recommend `cursor-agent login`) and `cursor-agent mcp list`. These calls reach the network: on a network or sandbox error, stop and give the user the exact command to run outside the sandbox.
3. Cursor workers need Full access. Read Orca **Settings → Agents → Agent permissions** for Cursor:

   ```sh
   sqlite3 -readonly ~/Library/Application\ Support/orca/profiles/local-default/profile-state.db "select coalesce(json_extract(payload,'$.agentPermissionOverrides.cursor'), json_extract(payload,'$.agentPermissionDefault')) from profile_state_documents where domain='settings'"
   ```

   `full-access`: proceed. Any other value, or the query fails: ask with the question tool whether it is **Full access**; if not, have the user set it first, else every non-allowlisted command waits for approval.
4. Once per session: `orca orchestration run-create --objective "<task>" --json`.
5. Per group: `orca orchestration worker-start --task-title "<title>" <agent> --worktree current --json --spec-file <prompt file>`. Write each brief to a file; quoted `--spec` text with `;` pushes the command into the sandbox. `<agent>` comes from the entry's first key: `<id>: <model>-<effort>` gives `--agent <id> --model <model> --effort <effort>`; no entry gives `--agent cursor`. Every spec adds "Run git as `git -C <worktree> <args>`; no `cd ... &&` chains." and replaces "You cannot ask the user" with "Ask the coordinator through Orca only when blocked."
6. Wait: `orca orchestration check --wait --types worker_done --json`. Then `worker-release`.
