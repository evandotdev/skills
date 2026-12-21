# Use native subagents by default and Orca on request

This decision supersedes [0006](0006-delegate-skill-replaces-cursor-delegation.md). In three of six audited romme-mono sessions, the user abandoned the Orca workflow, and coordination across the sessions cost about as much as implementation (roughly 770k versus 651k tokens). Native subagents return results directly to the coordinator, so we removed `/delegate` and reserve Orca for explicit requests.

## Status

accepted

## Considered Options

- Keep `/delegate` with native subagents as the default. This would duplicate each harness’s delegation instructions and add another step.

## Consequences

- Only the coordinator starts subagents. Subagents return blockers to the coordinator and never ask the user, push, or merge.
- The caller’s `kitchen-models.mdc` entry selects the model. In Claude Code, `/implement` assigns plan TODOs to Claude Sonnet at low effort by default.
- Requests to use an external coding agent follow the [Orca instructions](../../skills/implement/orca.md).
