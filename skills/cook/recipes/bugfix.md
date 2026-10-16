# Bugfix

1. **Triage.** If production is down, roll back to the last good deploy first, then continue. Ask the user before you roll back.
2. **Reproduce.** Get the failure on demand: a failing request, test, or log line. Record the exact input, the expected result, and the actual result. If you cannot reproduce it, read the logs and traces, then ask the user for missing context with `AskQuestion`.
3. **Explore.** `/how` over the failing code path, from the entry point to the failure.
4. **Find the root cause.** State the cause in one sentence, with evidence from code, logs, or the reproduction. If more than one cause is possible, spawn one `explore` subagent per hypothesis and keep only the one the evidence supports. Do not fix a symptom.
5. **Write a failing test.** Encode the reproduction as a test that fails for the root cause.
6. **Fix.** Make the smallest change that fixes the root cause. Follow local patterns. `/principle-write-less-code`, `/principle-single-source-of-truth`
7. **Test.** The new test passes, and the existing tests still pass.
8. **Verify against the real thing.** Repeat the reproduction from step 2 and read the actual result. If the project has a verification skill, use it. On failure, return to step 4.
9. **Clean up.** Delete debug output and temporary logging. `/principle-write-less-code`
10. **Commit.** `/commit`
11. **Open a PR.** State the symptom, the root cause, the fix, and how you verified it.
12. **Review and CI.** Fix review comments and CI failures. Ask the user for permission to merge.

**Reply:** the symptom, the root cause with evidence, the fix, verification evidence, related risks you did not fix.
