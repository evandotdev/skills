# Feature

1. **Plan.** `/make-plan` with type feature. `/principle-guard-context-window`. It must:
   - **Scope.** Run `/interview` with the user to ask clarifying questions. Write the acceptance criteria that define the feature as done, and what is out of scope.
   - **Explore.** Run `/how` over the affected subsystem, the patterns it already uses, and the tests around it.
   - **Design.** Name the data shape, then decide which modules and layers change and how they interact. `/principle-domain-modeling`, `/principle-minimize-reader-load`, `/ubiquitous-language`. If the choice is unclear, compare 2 or 3 options, score each 1-10 on domain fit, diff size, and risk, and pick the highest.
   - **Split.** Split the work into small TODOs. Mark what must happen first and what can run in parallel.
2. **Foundations.** Refactor or delete code so the feature fits as if the design was there from the start. Keep backwards compatibility only if the user asks.  `/principle-write-less-code`, `/principle-minimize-reader-load`
3. **Implement.** Spawn one subagent per independent TODO (Claude Code: an Orca Cursor worker per `/orchestration` at fan-out depth 1 (coordinator only), `worker-start --agent cursor --worktree current`, `--model` from the `cursor` value of kitchen entry `feature`; Cursor: `generalPurpose`). Finish a TODO others depend on before delegating them. Give each subagent file paths to the plan and its files, its success criteria, and the principle skills to read. Each subagent follows local patterns and checks inputs only at system boundaries. `/principle-write-less-code`, `/principle-single-source-of-truth`, `/principle-guard-context-window`
4. **Test.** Test behavior as callers see it: unit tests, plus integration tests where code crosses a boundary.
5. **Verify against the real thing.** Run the feature and read the actual output. UX/UI: use the harness's built-in browser (Cursor browser, or Claude Code's browser pane / Claude in Chrome). CLI or API: run it and read the response. Type checks, lint, and tests alone are not proof. On failure, fix and repeat steps 4-5. Continue only when both pass.
6. **Clean up.** Delete dead code, debug output, and comments that only explain what the code does. `/principle-write-less-code`, `/principle-single-source-of-truth`, `/principle-minimize-reader-load`
7. **Commit.** Small, ordered commits. Each leaves the codebase working. `/commit-cc`
8. **Open a PR.** State what changed, why, how you verified it, and open decisions.
9. **Review and CI.** Fix review comments and CI failures. Ask the user before merging.

**Reply:** what you built, key design decisions, the chosen data shape and why, verification evidence, open decisions.
