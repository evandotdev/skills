---
name: eval-mcp-server
description: Measure how agents use an MCP server. Use for /eval-mcp-server, tool selection benchmarks, task success rates or regression comparisons. Leave server code unchanged.
---

# Evaluate an MCP server

## Freeze the cases before testing

Reuse the project's evaluation runner and cases when available. Build cases from user workflows, redacted failures and the exposed catalog. Save reusable cases and redacted results in the project's evaluation directory. Keep expected answers hidden from the agent.

For each case, record an ID, prompt, starting state, role, allowed actions, required outcomes, forbidden effects and a check for the final state. Accept equivalent valid paths. Include:

- Direct requests naming the product and indirect requests describing only the outcome.
- Near misses where another tool or no call is correct. Include ambiguous requests that require clarification.
- Multi-step tasks, permission denials and recoverable errors. Use disposable fixtures for writes. Disable real delivery, billing and other external effects.

## Run the cases

Record server revision, client, model, settings, visible tools, fixture version and trial count. Start each trial with clean state and a fresh conversation. Give the agent only the prompt and normal client context. Capture tool choices, redacted arguments, errors, retries, timing and available token counts. Verify resulting state independently and restore fixtures.

If the agent runner, safe fixtures or credentials are missing, report blocked cases and the fix. Direct RPC checks cannot establish agent performance. Keep blocked trials out of scores and report their count.

## Score the traces

- Match calls to expected actions one-to-one. Count valid alternatives once. Count unnecessary calls as false positives and missed required actions as false negatives.
- Compute precision as matched calls divided by scored calls and recall as matched required actions divided by required actions. Report zero denominators as unavailable.
- Report correct arguments per matched call, unwanted calls on no-call cases and successful recoveries per recoverable failure.
- Count a task as successful only if the outcome checks pass without forbidden effects. Flag every unintended mutation separately.
- Compare identical cases under matched conditions. Show raw counts, per-case regressions and cost changes. Flag changes in setup and repeat inconsistent cases before attributing a difference.

**Reply:** Report the case and trace paths, setup, scores with denominators, failures, unintended effects, blocked trials and baseline differences.
