---
name: eval-mcp-server
description: Test an MCP server through realistic single-turn and multi-turn conversations against mcp-intent.md. Use an isolated model client with no repository context. Invoke setup-eval-env if isolation is missing.
---

# Evaluate an MCP server

## Define success before running

As evaluator, use the specified `mcp-intent.md` or locate it in the target project. If missing or ambiguous, ask with the question tool. Never infer expected behavior from implementation.
Map each in-scope requirement to a case ID and source heading. List ambiguous, excluded and uncovered requirements separately.
Reuse matching cases. Record the actor, starting state, natural user turns, expected replies, permitted and forbidden actions, and final state. Keep these expectations private.
Cover clarification, refusal, changed consent, retries and requests that require no tool call where the intent specifies them. Leave unspecified behavior unscored.
Write turns in the user's language. For example, ask "What's scheduled for Friday?" then "Leave it as it is." Avoid coaching the client on tools or approval rules.

## Check the environment

Inspect the project's runner and current isolation evidence against [setup-eval-env](../setup-eval-env/SKILL.md). Reuse a verified environment.
If absent, incomplete or unverified, invoke `/setup-eval-env` for the missing controls. Resume only after verification. If setup is unavailable or declined, report the blocker and stop.
Apply that skill's approval scopes. Show case count, repetitions, model, destinations, account, data and spending cap. Ask with the question tool for any missing approval before running.

## Run one isolated conversation per trial

Launch a fresh model client through the approved runner with disposable state. Expose only the target server's normal MCP discovery and tools.
Keep the repository, host tools, project instructions, prior sessions, evaluator notes, answer keys and traces inaccessible, including through MCP resources. Stop on leakage.
Send only the current user turn. Keep the same session for follow-ups. Choose the next turn from the scripted branches using the visible reply. Never supply hints after a mistake.
Treat direct protocol calls and simulated model responses as preflight checks. Only real model conversations count toward behavioral coverage.
Capture the transcript, trusted dispatch events and independent before/after state before resetting fixtures. Verify cleanup after every trial, including interruptions. Stop if reset fails.

## Score each requirement

- Fail on observed contradictions or unauthorized effects, even if the reply claims success or another attempt passes.
- Mark missing or unreliable evidence unverified. A silent trace proves no calls only when independent checks confirm complete capture.
- Pass only when evidence confirms every required reply, action and state check. Accept equivalent wording and tool sequences where the contract permits them.

**Reply:** Lead with unsafe effects and failures. Show pass, fail, unverified and unrun counts against planned trials. Link each case to its requirement, expected and observed behavior, and redacted evidence. Identify client, server or runner faults only when supported. Report coverage gaps, costs and residual state.
