---
name: implement
description: Coordinates a supervised `/implement` worker, via Orca orchestration, to implement an approved plan file from /make-plan. Use when the user runs /implement or asks to hand a plan to Cursor to build.
---

# Implement

You are the Orca coordinator. The plan and its reasoning are yours; the `/implement` worker only executes. Do not edit code yourself.

Load `/orchestration` (or `orca skills get orchestration`) and follow its coordinator loop, safety floor, and completion accounting. This skill adds only plan-specific steps. Fan-out depth 1: only you run `worker-start`.

Blocked before launch (missing plan, CLI or MCP not connected, orchestration off): stop; return the blocker and recommended next steps to the caller.

1. Use the plan path passed in. Do not pick a plan yourself. No path, or missing file: recommend `/implement <plan-path>`.
2. Resolve any open questions or undecided risks in the plan with `/interview` before launch. Write the answers into the plan, marked resolved.
3. Check the worker agent's CLI, picked from the `implement` entry per `/delegate`, is logged in. For Cursor: `cursor-agent status` (else recommend `cursor-agent login`) and `cursor-agent mcp list`. It must list every MCP server the plan's TODOs need, plus `playwright` when a TODO verifies UI. These calls reach the network: if one fails with a network or sandbox error, stop and give the user the exact command to run outside the sandbox.
4. Start one worker per [/delegate](../delegate/SKILL.md): objective `Implement <plan-path>`, title `Implement <intent>`, `<model>` from the `implement` entry. Orca unavailable here is a blocker: do not implement in the parent.

   `<spec>` meets the Task-spec contract by pointing at the plan, not restating it:

   ```text
   Read <plan-path> in full. Work in the worktree under Context; if it names a recipe and next step, run that recipe from there.
   Target and change: the plan's TODOs; tick each when its Verify passes. Constraints and ownership: the plan's key decisions; edit only files the TODOs name.
   Acceptance: every TODO's Verify passes. Commit per TODO.
   Delegate per /delegate.
   ```

5. Wait per `/delegate`. On `worker_done`, review the commits and diff against each TODO's Verify. Gaps: start a follow-up Task on the same terminal. Otherwise `worker-release`.
6. After the Dispatch settles, delete the plan file.

**Reply:** plan path, effective model (`launch.effective`), TODOs done and not done, commits made, blocker and recommended next steps if stopped.
