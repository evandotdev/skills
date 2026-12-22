---
name: verify-change
description: Verifies a change in any repo. Runs the repo's static checks, grades it with the judge skill, then drives the running app. Use when the user invokes the verify-change skill, asks to verify, prove, or check that a change works, or before calling a feature, bugfix, or perf change done.
---

# Verify change

The runtime pass is Claude Code's built-in `/verify` when the harness has it, else [RUNTIME.md](RUNTIME.md). This skill adds the project's verification skill, static checks, and `/judge`.

## 1. Scope

Find the change with the git ranges in [RUNTIME.md](RUNTIME.md#scope). State the commit count and the touched files.

## 2. Static checks

The runtime pass skips tests and typechecks. Run them here, before any driving. A failing check makes runtime evidence worthless.

- Run only checks the repo already configures: package scripts, Makefile targets, lefthook or pre-commit hooks, CI workflow steps. Examples: `eslint`, `tsc --noEmit`, `biome check`, the shadcn registry lint, `ruff`, `cargo clippy`.
- Scope each check to the touched files when the tool allows it. Run the full project only when the tool needs it, such as `tsc`.
- Record each command, its exit code, and the first errors verbatim.
- An error in a touched line fails the change. An error outside the diff is a pre-existing finding. Report it and do not fix it.

No configured checks: say so and continue. Never install a linter to fill the gap.

## 3. Judge

Run `/judge` on the change with the static check results as evidence. When a `/make-plan` plan file covers the change, pass its path as the request, so `/judge` grades against the plan's decided cases and checks and does not ask them again. Grade its criteria again with the runtime evidence in step 4, and run any proposed check the repo now has.

## 4. Runtime

Look for the project's verification skill, a project-local skill that launches the app, drives it like a user, and captures evidence: `.claude/skills/{verifier-*,verify-*}`, or `.cursor/skills/verify-*`, at the repo root and in each touched package. None: run `/create-verification-skill` first, then use the skill it generates.

Run the runtime pass with that skill as its handle.

## 5. Verdict

Use the runtime pass's verdicts and report shape. Any failed static check or `/judge` FAIL makes the verdict FAIL.

**Reply:** verdict, each static check with its command and exit code, the `/judge` reply, the verification skill used or generated, and the runtime report.
