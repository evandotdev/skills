---
name: dont-use-memories-they-get-stale
description: Checks whether harness memories (Claude Code auto memory, Codex memories) are on, recommends turning them off, names facts an answer drew from them, and records each fact in an ADR, copy decision, or agent instruction with the learn-copy, learn-harness, or learn-taste skill before deleting the memory files. Use when the user invokes the dont-use-memories-they-get-stale skill, asks whether memories are enabled, or an answer relies on something remembered from a past session.
---
Harness memories are a second, hidden source of truth: other agents and people cannot read or review them. Keep knowledge in repo files instead, per `/principle-single-source-of-truth`.

1. Check each harness config.

- Claude Code: `autoMemoryEnabled` in the local, project, or global scope. Stored memories: `~/.claude/projects/*/memory/`.
- Codex: `memories` under `[features]`, and `use_memories` and `generate_memories` under `[memories]`, in project or global settings. Stored memories: `~/.codex/memories/`.

2. In a table, report each setting as on, off, or unset (unset means on). Recommend turning each one off. Ask for approval and scope (local, project, or global) before writing to those configs.
3. Before answering, name every fact you drew from a memory (a loaded memory file or a recalled past session) and its source.
4. For each fact or group of related facts, judge whether an ADR, a copy decision, or an agent instruction (`AGENTS.md` or its `CLAUDE.md` symlink) would have recorded it earlier. Run `/learn-copy` for voice, copy, or brief facts, `/learn-harness` for workflow and tooling facts, and `/learn-taste` for design taste if installed. After the user approves and the moves are written, delete the memory files.

**Reply:** settings table, memory-sourced facts with their sources, the repo file proposed for each, and memory files deleted.