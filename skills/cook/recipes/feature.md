# Feature

1. **Understand.** Write the acceptance criteria and what is out of scope. If a product decision is unclear, ask the user with `AskQuestion` before Design.
2. **Explore.** `/how` over the affected subsystem, the patterns it already uses, and the tests around it.
3. **Design.** Name the data shape, then decide which modules and layers change and how they interact. Use `/principle-domain-modeling` and `/ubiquitous-language`. If the choice is not clear, compare 2 or 3 options, score each 1-10 on domain fit, diff size, and risk, and pick the highest.
4. **Foundations.** Refactor or delete code so the feature fits as if the design was there from the start. Do not keep backwards compatibility unless the user asks. Commit this before new behavior. `/principle-write-less-code`, `/commit`
5. **Plan.** Split the work into small units in the todo list. Mark what must happen first and what can run in parallel. Finish a unit that others depend on before you delegate them.
6. **Implement.** Spawn one `generalPurpose` subagent per unit. Give it file paths to the design and its files, its success criteria, and the principle skills to read. Each subagent follows local patterns and checks inputs only at system boundaries. `/principle-write-less-code`, `/principle-single-source-of-truth`
7. **Test.** Test behavior as callers see it: unit tests, plus integration tests where code crosses a boundary.
8. **Verify against the real thing.** Run the feature and read the actual output. UX/UI: use the harness's built-in browser (Cursor browser, or Claude Code's browser pane / Claude in Chrome). CLI or API: run it and read the response. Type checks, lint, and tests alone are not proof. On failure, fix and repeat steps 7-8. Continue only when both pass.
9. **Clean up.** Delete dead code, debug output, and comments that only explain what the code does. `/principle-write-less-code`, `/principle-single-source-of-truth`
10. **Commit.** Small, ordered commits. Each leaves the codebase working. `/commit`
11. **Open a PR.** State what changed, why, how you verified it, and open decisions.
12. **Review and CI.** Fix review comments and CI failures. Ask the user for permission to merge.

**Reply:** what you built, key design decisions, the data shape chosen and why, verification evidence, open decisions.
