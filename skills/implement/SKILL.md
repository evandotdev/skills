---
name: implement
description: Starts a Cursor worker through Orca orchestration that implements an approved plan from a /handoff document. Use when the user runs /implement or asks to hand a plan to Cursor to build.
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
5. Check `orca status --json` shows the runtime up. Orchestration off: recommend enabling it in Orca Settings → Experimental.
6. Start a Cursor worker in Orca from the workspace (repo or worktree root the plan targets). Take `<model>` from the `cursor` value of the `implement` entry in `~/.cursor/rules/kitchen-models.mdc`. No value: omit `--model`.

   ```sh
   orca orchestration run-create --objective "Implement <doc-path>" --json
   orca orchestration worker-start --run <runId> --task-title "Implement <doc-path>" \
     --agent cursor [--model <model>] --worktree current --json --spec "<task>"
   ```

   `<task>`:

   ```text
   /resume-from-handoff <doc-path>
   You run headless and no user can answer. Do not stop to ask. If any step is blocked (MCP or CLI not connected, a decision the doc does not settle, a failed check), stop the whole run and report the blocker and recommended next steps in your worker_done summary.
   ```

   The worker runs in the same workspace, so it loads the same skills and the always-applied `kitchen-models.mdc` rule.

7. Wait with Bash `run_in_background: true`: `orca orchestration check --run <runId> --wait --types worker_done,escalation,question --timeout-ms 3600000 --json`. Process every message in the delivery, then `check --ack <deliveryId>`.
   - `question` or `escalation`: treat as a blocker. Run `worker-stop`.
   - `worker_done`: read the summary and `worker-read --dispatch <dispatchId>` output. Check the commits and diff against the plan's TODOs.
   - Timeout: `worker-show` the dispatch, and treat it as a blocker.

8. Run `worker-release --dispatch <dispatchId>`, with `<dispatchId>` from the `worker-start` output. If the worker stopped on a blocker, return it to the caller with its recommended next steps.

**Reply:** handoff path, model used, TODOs done and not done, commits made, blocker and recommended next steps if stopped.
