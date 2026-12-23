# Figure it out

Catch-all for tasks no other recipe's title matches, coding or not: research, setup, career work, audits, one-off ops.

1. **Frame.** State, before any change:
   - Done as a check someone else could run: a command, a file, a page, a list with sources.
   - Scope: what is in, what is out, and blockers found while reading.
   - Rigor: run `/judge` on this framing as the plan. It sets the rigor, gives Done a check per criterion, and asks the hard cases.
   If any of these is unclear, run `/interview`. Show the framing and wait for approval before a long or one-way run.
2. **Design.** Write the phases as a numbered list and add them to the tasklist. Riskiest unknown first. Capture the baseline, the measured state before any change, to compare against. For code changes, plan and implement per `/cook` step 4, with the matching Plan scopes row. Fan out subagents only across independent parts. `/principle-guard-context-window`, `/principle-write-less-code`
3. **Run each phase as an experiment.** State what it should change, make the smallest change, then check the real artifact against step 1. Keep it if it advanced, revert it if not. Verdict per phase: verified, not verified, or inconclusive; inconclusive is not a pass.
   - Use only what sources say. Write "not in sources" instead of guessing. Use supplied copy word for word.
   - Ask before deletes, public edits, global config, payments, and prod changes.
   - Edit only the files and surfaces in scope.
4. **Log decisions.** After each phase, one line: decision, why, what was rejected. Hard-to-reverse decisions go to `/interview` for an ADR.
5. **Verify the whole** against step 1 on the real thing, not a self-report. If the task changed a repo: `/verify-change`.
6. **Encode the lesson.** If this task type will recur, propose a recipe for it with the authoring recipe. If a correction recurred, propose a rule for `AGENTS.md`.
7. **Commit.** Only if the task changed a repo and the user asks. `/commit-cc`

**Reply:** framing and rigor level, phases with verdicts, decision log, what is still open, proposed recipe or rule.
