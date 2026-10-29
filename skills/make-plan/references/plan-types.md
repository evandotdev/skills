# Plan types

Pick the type from the caller, else from the task. A task that spans types (a bugfix that needs a migration) uses every matching row. No row matches: use the base sections only and say so in Goal.

| Type | Investigate | The plan must also hold |
| --- | --- | --- |
| feature | `/how` over the affected subsystem, its patterns, and its tests. | Acceptance criteria, non-goals, data shape, which modules and layers change. If the design is unclear, 2-3 options scored 1-10 on domain fit, diff size, and risk. `/principle-domain-modeling`, `/ubiquitous-language` |
| bugfix | Reproduce on demand: a failing request, test, or log line. `/how` from the entry point to the failure. One read-only subagent per competing hypothesis, typed as in step 2 of the `/cook` `bugfix` recipe. | Exact input, expected and actual result. Root cause in one sentence with evidence. The failing test to write. |
| perf | Measure the baseline on the real workload or its closest copy. `/how` over the hot path. Profile with a profiler, traces, or logs. | Metric, workload, target, baseline number and method, causes ranked by share of the metric. Options scored on expected gain, diff size, and risk. Prefer removing work over adding caches or layers. `/principle-write-less-code` |
| refactor | Map every caller and test of the code that moves. | Behavior that must not change and the tests that prove it. Order of moves that keeps each commit working. |
| migration | Read the schema, data volume, and every reader and writer. | Before and after shape, backfill, deploy order, rollback, and the check that proves it worked. |
| infra or config | Read the current config and where each environment gets it. | Per-environment change, secrets touched (names only, never values), rollback. |
| skill or docs | Read the target file and every file that links to it. | Files changed, links to update, validation per the authoring recipe. |
| research | List the sources and tools to query. | The question, sources, and the shape of the answer. No code TODOs. |
