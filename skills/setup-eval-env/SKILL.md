---
name: setup-eval-env
description: Audit or set up isolation for coding agent, assistant or MCP evaluations. Propose permission and safety choices for approval. Exclude case authoring and scoring alone.
---

# Set up an eval environment

## Inspect first

Stay read-only until approval. Do not install dependencies, start services, access credentials or run trials. Never print secrets.
Trace one task through the operator, evaluated agent, tools, target service and independent evaluator. Check the runner, configuration, tool registry, fixtures, tests and cleanup.
Cite source lines or observed results. Label each control as enforced, configured only, prompt only, absent or unknown. Say which checks actually ran.
For an audit, report findings and stop.

## Propose the smallest setup that tests the task

Show one table. For each applicable row, give current evidence, a recommendation, an alternative, the tradeoff and a pass condition. Explain omissions.

| Decision | What to choose | What to verify |
| --- | --- | --- |
| Run mode | Start with a simulated provider and disposable service. Use a live test tenant only for behavior the simulation cannot prove. | Separate environment checks from model results. |
| Tools | Allow reads or specific writes by tool, action, argument and target. | Inspect exposed tools. Deny an unauthorized action on an allowed route at dispatch or on the server. |
| Consent | Name who approves each action and who checks approval. Bind it to actor, target, revision and expiry where supported. | Test refusal and stale approval. A prompt or token alone cannot prove consent. |
| Files and processes | Choose a sandbox, container or disposable VM. List mounts, read and write paths, child processes, privileges and escalation. | Block access to the host workspace, control sockets, dummy secrets and answer keys. Reject out-of-scope writes. |
| Credentials | Use synthetic identities or a broker with short-lived grants for a test account. Never substitute personal or production credentials. | Verify account identity, audience and expiry independently of filenames. |
| Network | Choose offline stubs or list allowed destinations, methods, paths and redirects per process. | Check denied destinations for the agent, gateway and service. Include server fetches, callbacks and telemetry. |
| Data and effects | Use synthetic records or an approved sanitized snapshot. Stub delivery, payments and publication unless testing an approved disposable equivalent. | Check storage, caches, queues and jobs for unintended effects. |
| Repeatability | Pin the model, client, settings, prompt and fixture versions. | Reset conversations, memory, instructions, plugins and results between trials. Preserve only required multi-turn state. |
| Evidence | Choose redacted events or restricted transcripts. Name readers, external recipients, retention and deletion rules. | Protect trusted logs and before/after state from agent writes. Mark missing or malformed evidence unverified. |
| Limits and cleanup | Set time, retry, compute, storage and spending caps. Name stop conditions, owned resources and rollback. | Check teardown after success, failure and interruption. Never stop unrelated services or delete prior results. |

## Get approval before acting

Show the files, commands, data flows, costs, risks and rollback for each requested scope. Ask with the question tool, or use chat if unavailable.

| Scope | What approval permits |
| --- | --- |
| Setup | Edit the listed files and run the approved setup commands only. |
| Synthetic checks | Run only the agreed checks with disposable data and controlled endpoints. |
| Live trials | Run only with explicit approval of the account, destinations, data, trial count and spending cap. |

Offer "Approve setup and synthetic checks", "Revise choices" and "Stop". Adapt the options to the request. A preference or silence grants no permission.
Wait for explicit approval. Honor scopes already approved together. Ask again before expanding access, cost or external effects.

## Verify and report

Reuse the project runner. Pair each approved operation with a denial test. Check resulting state independently.
If a control fails or a dependency is missing, stop the affected run. Report the blocker and smallest fix. Never weaken a check to pass.
After rejection or interruption, inspect what changed before reporting what ran or persisted.

**Reply:** Report approvals, changes, evidence, untested boundaries, external effects, costs, retained artifacts and pending decisions.
