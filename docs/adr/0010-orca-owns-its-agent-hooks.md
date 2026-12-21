# Orca owns its agent hooks

Orca writes its own Claude Code and Codex hook entries, which call `~/.orca/agent-hooks/<agent>-hook.sh`, and keeps them current through its `agentStatusHooksEnabled` setting. The `/setup-kitchen` templates `claude-settings.json` and `codex-hooks.json` hold only this repo's custom hooks.

## Status

accepted

## Considered Options

- Copy Orca's entries into the templates. Orca re-adds its own entries, so copies go stale and send every event twice.

## Consequences

- Custom behavior that needs Orca, such as `orca-question-wait.sh`, runs as a separate hook next to Orca's and calls Orca's script for transport.
- `/setup-kitchen` appends its hook groups after Orca's and never edits Orca's, since Codex hook trust is index-based.
- `scripts/check-skills.sh` fails when either template references `.orca/agent-hooks`.
