# Figure it out

Catch-all for tasks no other recipe's title matches, coding or not: research, setup, career work, audits, one-off ops. Adapted from [pstack figure-it-out](https://github.com/cursor/plugins/blob/main/pstack/skills/figure-it-out/SKILL.md) (MIT).

1. **Frame.** State, before any change:
   - Done as a check someone else could run: a command, a file, a page, a list with sources.
   - Scope: what is in, what is out, and blockers found while reading.
   - Rigor: high for one-way doors (deletes, public posts, global config, money, prod), low for reversible local edits.
   If any of these is unclear, run `/interview`. Show the framing and wait for approval before a long or one-way run.
2. **Design.** Write the phases as a numbered list and add them to the tasklist. Riskiest unknown first. Capture the before state you will compare against. For code changes, plan, hand off, and delegate per `/cook` step 4, with the matching Plan scopes row. Fan out only across independent parts, per [/delegate](../../delegate/SKILL.md). `/principle-guard-context-window`, `/principle-write-less-code`
3. **Run each phase as an experiment.** State what it should change, make the smallest change, then check the real artifact against step 1. Keep it if it advanced, revert it if not. Verdict per phase: verified, not verified, or inconclusive; inconclusive is not a pass.
   - Use only what sources say. Write "not in sources" instead of guessing. Use supplied copy word for word.
   - Ask before deletes, public edits, global config, payments, and prod changes.
   - Edit only the files and surfaces in scope.
4. **Log decisions.** After each phase, one line: decision, why, what was rejected. Hard-to-reverse decisions go to `/interview` for an ADR.
5. **Verify the whole** against step 1 on the real thing, not a self-report.
6. **Encode the lesson.** If this task type will recur, propose a recipe for it with the authoring recipe. If a correction recurred, propose a rule for `AGENTS.md`.
7. **Commit.** Only if the task changed a repo and the user asks. `/commit-cc`

**Reply:** framing and rigor level, phases with verdicts, decision log, what is still open, proposed recipe or rule.
