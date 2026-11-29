# Kitchen

The language of this skills library: how skills and recipes run work and hand it to subagents.

## Delegation

**Recipe**:
A task workflow in `/cook`'s recipes folder that `/cook` routes to by its title. It is not a skill; it has no frontmatter.
updated_at: 29112026

**Subagent**:
An agent a Caller starts to do part of the work, in the same harness or as an Orca worker.
_Avoid_: sub-agent, child agent
updated_at: 29112026

**Caller**:
The recipe or skill that invokes a skill or spawns a subagent. It is not a Role; a Caller maps to a Role.
_Avoid_: spawner, parent skill
updated_at: 27112026

**Role**:
The kind of work a subagent does, such as implement, explorer, reviewer, or web. A subagent's model comes from its Caller's entry in the kitchen models config; a Role entry fills in when the Caller has none.
_Avoid_: role (when you mean a name scoped to one skill, such as `how explorer`)
updated_at: 27112026

**`/implement` worker**:
The Orca worker that `/implement` starts to execute a handoff plan. It is a subagent with the `implement` Role; the Caller stays the coordinator.
_Avoid_: implementer, Cursor subagent, Cursor worker (when you mean the `/implement` worker)
updated_at: 28112026

## Goals

**Goal**:
A deliberately extreme target set by `/delusional`, judged against a Baseline.
_Avoid_: objective, aim
updated_at: 29112026

**Baseline**:
The measured results recorded before a change, such as verification results or a perf metric, rerun after it to judge the change.
_Avoid_: snapshot, before state
updated_at: 29112026

**Deterministic verification**:
Reproducible checks that give the same verdict every run: tests, benchmarks, scripted app runs.
updated_at: 29112026

**Formal verification**:
Proof that a property holds for all inputs, or a counterexample that refutes it.
updated_at: 29112026

## Judging

**Judge**:
A `judge-*` skill that grades a plan or change for one kind of work, such as `/judge-design` for UI. `/judge` routes to every matching Judge.
updated_at: 29112026

**Acceptance criterion**:
One end state an agent can observe that proves part of the request. Each gets a proposed deterministic check, not a saved file.
updated_at: 29112026

**Verification skill**:
A project-local skill that launches the app, drives it like a user, and captures evidence. `/create-verification-skill` generates it as `verify-<app>`.
_Avoid_: control skill (except as a user trigger phrase), verifier (except Claude Code's `verifier-*` naming)
updated_at: 29112026

**Rigor**:
How much of a judgment `/judge` hands to the user: high for one-way doors, low for reversible local edits, normal otherwise. `/judge` sets it from the task; no Caller sets it.
_Avoid_: effort (when you mean Rigor; effort is a model setting)
updated_at: 29112026
