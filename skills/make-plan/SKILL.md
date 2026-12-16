---
name: make-plan
description: Writes an implementation plan to a file before any code changes, from a scope the caller passes. The plan states reasoning steps, key decisions, data shapes, and essential TODOs such as cross-service refactors, log checks, and MCP connection checks. Use when the user runs /make-plan, a recipe calls it, or the user asks for a plan before building, fixing, or refactoring.
---

Take the scope from the caller, investigate, then write the plan.

Blocked at any step (MCP or CLI not connected, logs unreachable, open decision): stop, and return to the caller with the blocker and recommended next steps. Do not plan around it.

# Scope

The caller passes the scope: the interview result (ADR or brief), what to investigate, and what the plan must hold. No scope (run directly): run `/interview` first and use its result as the scope.

- The scope is the source of truth. Per `/principle-single-source-of-truth`, the plan links it and never restates it.

# Investigate

Read only what the plan needs. Run the caller's investigation, plus:

- Delegate bulk reads of code and logs to `/how` or read-only subagents per [/delegate](../delegate/SKILL.md). Read files yourself only to close a gap a report names.
- Code: entry points, the services involved, and their callers.
- Logs: read local/dev/production logs, depending on what is available. Read, never write production logs. Quote the shortest decisive line.
- Tools: list the MCP servers and CLIs the work needs. Check that each one is connected.

Stop when every TODO can name a concrete file, service, or command.

# Plan

Write the plan to `<repo-root>/.agents/plans/<intent>-<DDMMYYYY-HHMMSS>.md`, where `<repo-root>` is the main repository root, also from a worktree: `dirname "$(git rev-parse --path-format=absolute --git-common-dir)"`. Ensure `.agents/plans/` is in `.gitignore` first. The file is the full plan, not a summary: another agent implements from it with no access to this conversation.

Write these sections in order, plus what the caller's scope requires. Leave out a section only if it has no content, and say so in one line.

- **Goal:** one sentence: what changes, and how to tell it is done. Link the scope.
- **Context:** the worktree path and branch to work in; the caller's recipe file and its next step, if any; every user-supplied reference (screenshots, files, URLs) by absolute path.
- **Reasoning:** numbered steps from the evidence to the approach. Each step cites a `file_path:line`, a log line, or a tool result. Include how the code involved works where a TODO depends on it, and subagent findings with their `file_path:line`.
- **Key decisions:** only decisions made during investigation. Each has **Decision**, **Why** (1-2 sentences), and **Rejected** (alternatives, and why each lost). Mark hard-to-reverse decisions, or those affecting public APIs, data, security, or billing. Call them out in Present.
- **Data shape:** data that crosses a boundary (API, DB, queue, service call) as a type or JSON example. For a change, show before and after.
- **TODOs:** an ordered checklist. Each item names where it happens and how to verify it.
- **Risks:** unknowns, candidates found but not decided, missing local state (env, DB, caches), and what would change the plan.

```markdown
- [ ] Check `<mcp-server>` is connected. Verify: tool list shows it.
- [ ] Refactor `<symbol>` in Service A (`path/to/a.ts`) and Service B (`path/to/b.ts`). Verify: `<test command>`.
- [ ] Debug `<symptom>` from local, then dev, then production logs. Verify: root-cause log line quoted.
```

# Present

Before presenting, run `/judge` on the plan. `/judge` sets its rigor from the task and asks the cases that rigor marks for asking now, so later autonomous runs do not need to ask. List its decided cases under Key decisions. Add each proposed check to the TODOs as the check for done.

Show the plan and its path, and ask the user to approve it or change it. Write every change and decided case into the file. Do not start the TODOs until they approve. Approval leaves no open questions. Define any term you coin before using it in a question.

**Reply:** the plan file path, the plan, and whether the user approved it or what they changed.
