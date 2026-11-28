# Parent owns reasoning; Orca Cursor workers do bulk reads

To guard the parent's context window, the parent session keeps the reasoning and reads only reports. Bulk reads (many files, logs, traces) go to read-only subagents: in Claude Code, Cursor workers started through Orca orchestration; in Cursor, its own subagents. [cook/delegate.md](../../skills/cook/delegate.md) is the one definition; `/cook` recipes, `/how`, `/make-plan`, `/reddit-market-research`, and `/implement` link to it.

## Status

superseded by [0006](0006-delegate-skill-replaces-cursor-delegation.md)

## Considered Options

- Claude Code's built-in subagents — rejected; their reads and model spend stay on the Claude side, and Cursor models are picked per role in `kitchen-models.mdc`.
- Each skill spells out its own spawn steps — rejected; the copies drifted (`/how`, the recipes, and `/implement` each had a different version).
- Stop when Orca is unavailable — rejected for reads; the parent reports the blocker and continues reading itself.

## Consequences

- `/implement` is the exception: Orca unavailable is a blocker, and the parent never implements.
- Orca carries every coordinator–worker message; skills do not spell out ask, reply, or escalation handling.
- Orca and `cursor-agent` workers take the `cursor` value of their `kitchen-models.mdc` entry; the `claude` value applies only to Claude Code's own subagents.
- `orca` and `cursor-agent` run outside the Claude Code sandbox (`setup-kitchen/claude-settings.json`).
- Fan-out depth 1: only the coordinator starts workers.
