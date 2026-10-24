---
name: implement
description: Coordinates a supervised Cursor worker, via Orca orchestration, to implement an approved plan from a /handoff document, answering its questions from the plan. Use when the user runs /implement or asks to hand a plan to Cursor to build.
---

# Implement

You are the Orca coordinator. The plan and its reasoning are yours; the Cursor worker only executes. Do not edit code yourself.

Load `/orchestration` (or `orca skills get orchestration`) and follow its coordinator loop, safety floor, and completion accounting. This skill adds only handoff-specific steps. Fan-out depth 1: only you run `worker-start`.

Blocked before launch (missing doc, CLI or MCP not connected, orchestration off): stop; return the blocker and recommended next steps to the caller.

1. Use the handoff doc path passed in. Do not pick a doc yourself. No path, or missing file: recommend `/implement <handoff-doc-path>`.
2. Resolve the doc's open questions with `/interview` before launch. Write the answers into the doc, marked resolved.
3. Check `cursor-agent status` shows a logged-in account (else recommend `cursor-agent login`), and `cursor-agent mcp list` shows every MCP server the plan's TODOs need.
4. Check `orca status --json` shows the runtime up. Orchestration off: recommend enabling it in Orca Settings → Experimental.
5. From the project root, create one Run and start one worker. Take `<model>` from the `cursor` value of the `implement` entry in `~/.cursor/rules/kitchen-models.mdc`; no value: omit `--model`.

   ```sh
   orca orchestration run-create --objective "Implement <doc-path>" --json
   orca orchestration worker-start --task-title "Implement <intent>" --agent cursor [--model <model>] \
     --worktree current --json --spec "<spec>"
   ```

   `<spec>` meets the Task-spec contract by pointing at the doc, not restating it:

   ```text
   /resume-from-handoff <doc-path>
   Target and change: the plan's TODOs in that doc. Constraints and ownership: the doc's key decisions; edit only files the TODOs name.
   Acceptance: every TODO's Verify passes. Commit per TODO.
   Use orca `ask` for any question the doc does not settle. Report blockers with --outcome failed. Delegate to your harness's subagents, not Orca workers.
   ```

6. Wait with Bash `run_in_background: true`: `orca orchestration check --wait --types worker_done,escalation,question --timeout-ms 900000 --json`. Per delivery:
   - `question`: answer with `reply` from the plan and its key decisions. Ask the user only for hard-to-reverse or unsettled decisions.
   - `escalation`: same, or `send --to dispatch:<id>` with guidance.
   - `worker_done`: validate the Dispatch ID. Review the commits and diff against each TODO's Verify. Gaps: start a follow-up Task on the same terminal (`worker-start --task <id> --terminal <handle>`). Otherwise `worker-release`.
   - Timeout or empty: checkpoint, not blocker. Follow the orchestration guide's stall rules.
   - Then `check --ack <deliveryId>` and keep waiting until the Dispatch settles.

**Reply:** handoff path, effective model (`launch.effective`), TODOs done and not done, commits made, questions answered, blocker and recommended next steps if stopped.
