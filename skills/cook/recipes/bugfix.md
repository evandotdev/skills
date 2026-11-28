# Bugfix

1. **Triage.** If production is down, roll back to the last good deploy first, then continue. Ask the user before you roll back.
2. **Plan.** `/interview`, then `/make-plan`. Investigate: reproduce on demand (a failing request, test, or log line), then `/how` from the entry point to the failure. For competing hypotheses, spawn one read-only subagent each per [/delegate](../../delegate/SKILL.md) (Cursor: `explore`, `readonly: true`). The plan must also hold the exact input, expected and actual result, the root cause in one sentence with evidence, and the failing test to write. If you cannot reproduce the failure, read the logs and traces, then call `/interview` for the missing context. Keep only the hypothesis the evidence supports. Do not fix a symptom. `/principle-guard-context-window`
3. **Write a failing test.** Encode the reproduction as a test that fails for the root cause.
4. **Fix.** Make the smallest change that fixes the root cause. Follow local patterns. `/principle-write-less-code`, `/principle-single-source-of-truth`, `/principle-minimize-reader-load`
5. **Test.** New and existing tests pass.
6. **Verify against the real thing.** Repeat the reproduction from the plan and read the actual result. If the project has a verification skill, use it. On failure, stop and return to the caller: the root cause is wrong.
7. **Clean up.** Delete debug output and temporary logging. `/principle-write-less-code`
8. **Commit.** `/commit-cc`
9. **Open a PR.** Open its own PR against main, unless the bug exists only on the feature branch. State the symptom, root cause, fix, and how you verified it.
10. **Review and CI.** Fix review comments and CI failures. Ask the user before merging.

**Reply:** the symptom, the root cause with evidence, the fix, verification evidence, unfixed related risks.
