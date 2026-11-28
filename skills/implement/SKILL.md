---
name: implement
description: Coordinates a supervised Cursor worker, via Orca orchestration, to implement an approved plan from a /handoff document. Use when the user runs /implement or asks to hand a plan to Cursor to build.
---

# Implement

You are the Orca coordinator. The plan and its reasoning are yours; the Cursor worker only executes. Do not edit code yourself.

Load `/orchestration` (or `orca skills get orchestration`) and follow its coordinator loop, safety floor, and completion accounting. This skill adds only handoff-specific steps. Fan-out depth 1: only you run `worker-start`.

Blocked before launch (missing doc, CLI or MCP not connected, orchestration off): stop; return the blocker and recommended next steps to the caller.

1. Use the handoff doc path passed in. Do not pick a doc yourself. No path, or missing file: recommend `/implement <handoff-doc-path>`.
2. Resolve the doc's open questions with `/interview` before launch. Write the answers into the doc, marked resolved.
3. Check `cursor-agent status` shows a logged-in account (else recommend `cursor-agent login`), and `cursor-agent mcp list` shows every MCP server the plan's TODOs need, plus `playwright` when a TODO verifies UI. These calls reach the network: if one fails with a network or sandbox error, stop and give the user the exact command to run outside the sandbox.
4. Start one worker per [delegate.md](../cook/delegate.md): objective `Implement <doc-path>`, title `Implement <intent>`, `<model>` from the `implement` entry. Orca unavailable here is a blocker: do not implement in the parent.

   `<spec>` meets the Task-spec contract by pointing at the doc, not restating it:

   ```text
   /resume-from-handoff <doc-path>
   Target and change: the plan's TODOs in that doc. Constraints and ownership: the doc's key decisions; edit only files the TODOs name.
   Acceptance: every TODO's Verify passes. Commit per TODO.
   Delegate to your harness's subagents, not Orca workers.
   ```

5. Wait per delegate.md. On `worker_done`, review the commits and diff against each TODO's Verify. Gaps: start a follow-up Task on the same terminal. Otherwise `worker-release`.
6. After the Dispatch settles, delete the handoff doc.

**Reply:** handoff path, effective model (`launch.effective`), TODOs done and not done, commits made, blocker and recommended next steps if stopped.
