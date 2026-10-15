# Feature

1. `/how` over the affected subsystem

---

1. **Understand the request.** Write down the user problem, what counts as done (acceptance criteria), and what is out of scope. Ask about product decisions that are unclear.
1. **Read the existing code.** Find the subsystem the feature touches, the patterns it already uses, the code that calls it, and the tests around it.
1. **Design.** Name the data shape first. Then decide which modules and layers change and how they connect. Compare 2 or 3 options when the choice is not clear. `/principle-domain-modeling`, `/ubiquitous-language`
1. **Plan the work.** Split it into small units that you can check one by one. Decide what must happen first and what can run in parallel.
1. **Prepare the codebase, if needed.** Refactor or delete code so the feature fits cleanly. Keep this in its own commits, separate from the new behavior. `/principle-write-less-code`
1. **Implement each unit.** Make the smallest change, follow the local patterns, and check inputs only at system boundaries. `/principle-write-less-code`
1. **Test.** Test behavior from the caller's side: unit tests, plus integration tests where the code crosses a boundary.
1. **Verify against the real thing.** Run the feature and look at the actual output or UI. Type checks, lint, and the test suite are not enough on their own.
1. **Clean up.** Remove dead code, debug output, and comments that only explain what the code does. `/principle-write-less-code`
1. **Commit in small, ordered commits.** Each commit should leave the codebase in a working state. `/commit`
1. **Open a PR.** Explain what changed, why, how you verified it, and any open decisions.
1. **Handle review and CI**, then merge.
1. **After release,** watch the logs and metrics.

**Reply:** what you built, the data shape chosen and why, verification evidence, open decisions.
