# /delegate owns delegation; the kitchen entry picks each worker's agent

Supersedes [0005](0005-orca-cursor-delegation.md). The parent still owns the reasoning and reads only reports; bulk reads still go to subagents. What changed: [/delegate](../../skills/delegate/SKILL.md) is its own skill and the one definition, replacing `cook/delegate.md`. Workers are no longer always Cursor: the agent comes from the caller's `kitchen-models.mdc` entry, and workers may start workers.

## Status

superseded by [0007](0007-native-subagents-replace-delegate.md)

## Considered Options

- Keep `cook/delegate.md` and amend 0005 — rejected; ADRs are pinned records, and recipes, `/how`, `/make-plan`, and `/implement` all need a skill they can name.
- Cursor workers only — rejected; an entry with only a `claude` value had no worker to run it.
- Fan-out depth 1 — rejected; a worker that fans out its own reads would otherwise hand them back to the parent.

## Consequences

- Agent per entry: a `cursor` value gives `--agent cursor --model <cursor>`; else a `claude` value `<alias>-<effort>` gives `--agent claude --model <alias> --effort <effort>`; neither gives `--agent cursor`.
- Nesting is allowed up to Orca's fan-out depth. Only the top-level coordinator creates the run; a nested worker passes `--parent <its task id>`.
- Unchanged from 0005: `/implement` treats Orca unavailable as a blocker; other callers report it and read in the parent. Orca carries every coordinator-worker message.
- `gh*`, `cursor-agent*`, and `orca*` run outside the Claude Code sandbox (`setup-kitchen/claude-settings.json`).
- Model changes go in the defaults table in `skills/setup-kitchen/kitchen-models.md`, the source of `kitchen-models.mdc`.
- Review check: a diff that spells out spawn steps in another skill, or hardcodes a worker agent, violates this ADR.
