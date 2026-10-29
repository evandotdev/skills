# Bugfix

1. **Triage.** If production is down, roll back to the last good deploy first, then continue. Ask the user before you roll back.
2. **Plan.** `/make-plan` with type bugfix. Its investigation must:
   - Reproduce the failure on demand: a failing request, test, or log line. Record the exact input, expected result, and actual result. If you cannot reproduce it, read the logs and traces, then call `/interview` for the missing context.
   - Run `/how` over the failing code path, from the entry point to the failure.
   - State the root cause in one sentence, with evidence from code, logs, or the reproduction. If more than one cause is possible, spawn one subagent per hypothesis (Claude Code: an Orca Cursor worker per `/orchestration` at fan-out depth 1 (coordinator only), `worker-start --agent cursor --worktree current`, `--model` from the `cursor` value of kitchen entry `bugfix`, spec marked read-only; Cursor: `explore`, `readonly: true`) and keep only the one the evidence supports. `/principle-guard-context-window`
   - Do not fix a symptom.
3. **Write a failing test.** Encode the reproduction as a test that fails for the root cause.
4. **Fix.** Make the smallest change that fixes the root cause. Follow local patterns. `/principle-write-less-code`, `/principle-single-source-of-truth`, `/principle-minimize-reader-load`
5. **Test.** New and existing tests pass.
6. **Verify against the real thing.** Repeat the reproduction from the plan and read the actual result. If the project has a verification skill, use it. On failure, stop and return to the caller: the root cause is wrong.
7. **Clean up.** Delete debug output and temporary logging. `/principle-write-less-code`
8. **Commit.** `/commit-cc`
9. **Open a PR.** State the symptom, root cause, fix, and how you verified it.
10. **Review and CI.** Fix review comments and CI failures. Ask the user before merging.

**Reply:** the symptom, the root cause with evidence, the fix, verification evidence, unfixed related risks.
