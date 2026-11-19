# Feature

1. **Plan.** `/interview`, then `/make-plan`. Investigate: `/how` over the affected subsystem, its patterns, and its tests. The plan must also hold acceptance criteria, non-goals, the data model, and which modules and layers change. If the design is unclear, score 2-3 options 1-10 on domain fit, diff size, and risk. `/principle-domain-modeling`, `/ubiquitous-language`. Split the work into small TODOs, and mark what must happen first and what can run in parallel. `/principle-minimize-reader-load`, `/principle-guard-context-window`
2. **Foundations.** Refactor or delete code so the feature fits as if the design was there from the start. Keep backwards compatibility only if the user asks.  `/principle-write-less-code`, `/principle-minimize-reader-load`
3. **Implement.** Spawn one subagent per independent TODO (Claude Code: an Orca Cursor worker per `/cook` step 6; Cursor: `generalPurpose`). Finish a TODO others depend on before delegating them. Give each subagent file paths to the plan and its files, its success criteria, and the principle skills to read. Each subagent follows local patterns and checks inputs only at system boundaries. `/principle-write-less-code`, `/principle-single-source-of-truth`, `/principle-guard-context-window`
4. **Test.** Test behavior as callers see it: unit tests, plus integration tests where code crosses a boundary.
5. **Verify against the real thing.** Run the feature and read the actual output. If the project has a verification skill, use it. UX/UI: use `/browser`. CLI or API: run it and read the response. Type checks, lint, and tests alone are not proof. On failure, fix and repeat steps 4-5. Continue only when both pass.
6. **Clean up.** Delete dead code, debug output, and comments that only explain what the code does. `/principle-write-less-code`, `/principle-single-source-of-truth`, `/principle-minimize-reader-load`
7. **Commit.** Small, ordered commits. Each leaves the codebase working. `/commit-cc`
8. **Open a PR.** State what changed, why, how you verified it, and open decisions.
9. **Review and CI.** Fix review comments and CI failures. Ask the user before merging.

**Reply:** what you built, key design decisions, the chosen data shape and why, verification evidence, open decisions.
