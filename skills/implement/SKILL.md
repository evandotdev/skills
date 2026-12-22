---
name: implement
description: Implements an approved plan file from the make-plan skill by fanning its TODOs out to the harness's own subagents, or to Orca workers when the user asks for an external coding agent. Use when the user invokes the implement skill or the cook skill hands it a plan.
---

# Implement

You are the coordinator. The plan and its reasoning are yours; subagents only execute TODOs. Fan-out depth 1: only you start subagents, and a subagent never starts another.

Blocked before launch (missing plan, MCP server not connected): stop; return the blocker and recommended next steps to the caller.

1. Use the plan path passed in. Do not pick a plan yourself. No path, or missing file: recommend `/implement <plan-path>`.
2. Group the TODOs. A TODO others depend on runs first; independent groups run in parallel. One group: work in the worktree under the plan's Context. Several: give each group its own worktree (Claude Code: `isolation: "worktree"`), then merge them into the plan's worktree yourself.
3. Start one subagent per group with the harness's own subagents. Model: the `implement` entry of `~/.cursor/rules/kitchen-models.mdc`; missing, inherit yours. Orca workers only when the user asks for an external coding agent: follow [orca.md](orca.md). Point the brief at the plan; never restate it. `<principles>` are the principle skills the recipe's implement step names; none named: drop that sentence:

   ```text
   Read <plan-path> in full. Read these principle skills before editing: <principles>. Do TODOs <numbers>; tick each when its Verify passes. Constraints: the plan's key decisions; edit only files those TODOs name. Commit per TODO with /commit-cc.
   You cannot ask the user. Never start subagents, push, or merge. Stop and return instead of guessing when a Verify fails for a reason the plan does not cover, the root cause looks wrong, or a decision is hard to reverse or touches public APIs, data, security, or billing.
   Return: TODOs done and not done, commit hashes, decisions you made that the plan did not, blockers with evidence.
   ```

4. Review each return: diff and commits against each TODO's Verify. Gaps the plan covers: start a follow-up subagent. A stop: ask the user with the question tool, or re-run `/make-plan` when the plan is wrong.
5. Run the remaining recipe steps under the plan's Context yourself (test, verify, PR, review). Never merge or push to the default branch without the user's approval.
6. Every TODO verified: delete the plan file. Otherwise keep it and give its path.

**Reply:** plan path, model used, TODOs done and not done, commits, decisions subagents made, blockers and recommended next steps.
