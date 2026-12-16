# Native subagents replace /delegate; Orca is opt-in

Supersedes [0006](0006-delegate-skill-replaces-cursor-delegation.md). `/delegate` is deleted. Subagents are the harness's own, with the model from the caller's `kitchen-models.mdc` entry; `/implement` fans a plan's TODOs out to them, defaulting to Claude Sonnet at low effort in Claude Code. Orca workers run only when the user asks for Cursor, Codex, or another agent, per `skills/implement/orca.md`. Fan-out depth 1: only the coordinator starts subagents. Subagents never ask the user, push, or merge; they stop and return to the coordinator.

## Why

Session audits of romme-mono: coordination overhead (Orca status, ask/reply, follow-ups) cost about as much as implementation (~770k vs ~651k tokens), and the user abandoned the Orca worker path in 3 of 6 lines of work. Native subagents return results directly, enforce depth 1, and cannot reach the user.

## Considered

- Keep `/delegate` and default it to native subagents — rejected; a skill for spawning subagents restates what each harness already does and adds a hop.
