---
name: implement
description: Spawns the sous-chef subagent to run a headless Cursor agent that implements an approved plan from a /handoff document. Use when the user runs /implement or asks to hand a plan to Cursor to build.
---

# Implement

Hand an approved plan to a Cursor agent. Do not edit code yourself.

Blocked at any step (MCP or CLI not connected, missing doc, open decision, failed check): stop, and return to the caller with the blocker and recommended next steps. Do not work around it.

1. Use the handoff doc path passed at invocation. Do not pick a doc yourself. No path passed, or the file does not exist: recommend `/implement <handoff-doc-path>`.
2. Resolve open questions. The Cursor agent cannot ask anyone, so the doc must have none. If it lists any:
   - Call `/interview` scoped to those questions. The doc and its plan answer everything else. With each question, state the key decisions and assumptions it depends on.
   - Write the answers into the doc under its open questions, marked resolved, with the decisions and assumptions they confirm.
   - Continue only when every question is answered.
3. Check `cursor-agent status` shows a logged-in account. Not logged in: recommend `cursor-agent login`.
4. Check every MCP server and CLI the plan's TODOs need is connected (`cursor-agent mcp list`).
5. Spawn `sous-chef` with kitchen entry `implement`, mode `write`, the workspace path (repo or worktree root the plan targets) plus any extra directories it touches, and this task:

   ```text
   /resume-from-handoff <doc-path>
   You run headless and no user can answer. Do not stop to ask. If any step is blocked (MCP or CLI not connected, a decision the doc does not settle, a failed check), stop the whole run and report the blocker and recommended next steps.
   ```

   The Cursor agent runs in the same workspace, so it loads the same skills and the always-applied `kitchen-models.mdc` rule.

6. When it returns, read its output. Check the commits and diff it made against the plan's TODOs. If the agent stopped on a blocker, return it to the caller with its recommended next steps.

**Reply:** handoff path, model used, TODOs done and not done, commits made, blocker and recommended next steps if stopped.
