---
name: implement
description: Spawns a headless Cursor agent that implements an approved plan from a /handoff document. Use when the user runs /implement or asks to hand a plan to Cursor to build.
---

# Implement

Hand an approved plan to a Cursor agent. Do not edit code yourself.

Blocked at any step (MCP or CLI not connected, missing doc, open decision, failed check): stop, and return to the caller with the blocker and recommended next steps. Do not work around it.

1. Find the handoff doc. Use the path the user passed, else the newest `*.md` in `<repo-root>/.agents/handoff/`, with `<repo-root>` resolved as in [handoff](../handoff/SKILL.md). None found: recommend running `/handoff`.
2. Resolve open questions. The Cursor agent cannot ask anyone, so the doc must have none. If it lists any:
   - Ask the caller of `/implement` to answer each one. With each question, state the key decisions and assumptions it depends on, and your recommended answer.
   - Write the answers into the doc under its open questions, marked resolved, with the decisions and assumptions they confirm.
   - Continue only when every question is answered.
3. Check `cursor-agent status` shows a logged-in account. Not logged in: recommend `cursor-agent login`.
4. Check every MCP server and CLI the plan's TODOs need is connected (`cursor-agent mcp list`).
5. Set `--model` from the `cursor` value of the `implement` entry in `~/.cursor/rules/kitchen-models.mdc`. No value: omit `--model`.
6. From `<repo-root>`, run in the background:

   ```sh
   cursor-agent -p --trust --auto-review --workspace "<repo-root>" [--model <cursor>] \
     "/resume-from-handoff <doc-path>
   You run headless and no user can answer. Do not stop to ask. If any step is blocked (MCP or CLI not connected, a decision the doc does not settle, a failed check), stop the whole run and report the blocker and recommended next steps."
   ```

   The agent runs in the same workspace, so it loads the same skills and the always-applied `kitchen-models.mdc` rule.

7. When it exits, read its output. Check the commits and diff it made against the plan's TODOs. If the agent stopped on a blocker, return it to the caller with its recommended next steps.

**Reply:** handoff path, model used, TODOs done and not done, commits made, blocker and recommended next steps if stopped.
