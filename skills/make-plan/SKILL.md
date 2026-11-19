---
name: make-plan
description: Writes an implementation plan before any code changes, for any change type (feature, bugfix, perf, refactor, migration, infra, docs, research). The plan states reasoning steps, key decisions, data shapes, and essential TODOs such as cross-service refactors, log checks, and MCP connection checks. Use when the user runs /make-plan, a recipe calls it, or the user asks for a plan before building, fixing, or refactoring.
---

Scope the change, investigate, then write the plan.

Blocked at any step (MCP or CLI not connected, logs unreachable, open decision): stop, and return to the caller with the blocker and recommended next steps. Do not plan around it.

# Scope

Call `/interview` skill to scope the change. Skip it only if an ADR or brief for this change already exists in this conversation or in `docs/adr/`.

- The interview result (ADR, or brief when no ADR was written) is the source of truth for scope and decisions. Per `/principle-single-source-of-truth`, the plan links it and never restates it.
- Do not ask again what the interview answered unless ambiguous/contradictory statements arise.
- Pick the plan type per [references/plan-types.md](references/plan-types.md).

# Investigate

Read only what the plan needs. Run the type's investigation from the reference, plus:

- Code: entry points, the services involved, and their callers.
- Logs: read local/dev/production logs, depending on what is available. Read, never write production logs. Quote the shortest decisive line.
- Tools: list the MCP servers and CLIs the work needs. Check that each one is connected.

Stop when every TODO can name a concrete file, service, or command.

# Plan

Write these sections in order, plus what the type's row requires. Leave out a section only if it has no content, and say so in one line.

- **Goal:** one sentence: type, what changes, and how to tell it is done. Link the interview result.
- **Reasoning:** numbered steps from the evidence to the approach. Each step cites a `file_path:line`, a log line, or a tool result.
- **Key decisions:** only decisions made during investigation. Each has **Decision**, **Why** (1-2 sentences), and **Rejected** (alternatives, and why each lost). Mark hard-to-reverse decisions, or those affecting public APIs, data, security, or billing. Confirm these with `/interview` before Present.
- **Data shape:** data that crosses a boundary (API, DB, queue, service call) as a type or JSON example. For a change, show before and after.
- **TODOs:** an ordered checklist. Each item names where it happens and how to verify it.
- **Risks:** unknowns, and what would change the plan.

```markdown
- [ ] Check `<mcp-server>` is connected. Verify: tool list shows it.
- [ ] Refactor `<symbol>` in Service A (`path/to/a.ts`) and Service B (`path/to/b.ts`). Verify: `<test command>`.
- [ ] Debug `<symptom>` from local, then dev, then production logs. Verify: root-cause log line quoted.
```

# Present

Show the plan and ask the user to approve it or change it. Do not start the TODOs until they approve. Approval leaves no open questions.
