# Kitchen

The language of this skills library: how skills and Recipes run work and hand it to Subagents.

## Delegation

**Caller**:
The Recipe or skill that invokes a skill or spawns a Subagent. It is not a Role; a Caller maps to a Role.
_Avoid_: spawner, parent skill
updated_at: 27112026

**Role**:
The kind of work a Subagent does, such as implement, explorer, reviewer, or web. A Subagent's model is chosen by its Role, not by its Caller.
_Avoid_: per-skill entry, caller entry, role (when you mean a name scoped to one skill, such as `how explorer`)
updated_at: 27112026

**`/implement` worker**:
The Orca worker that `/implement` starts to execute a handoff plan. It is a Subagent with the `implement` Role; the Caller stays the coordinator.
_Avoid_: implementer
updated_at: 28112026

## Goals

**Goal**:
A deliberately extreme target set by `/delusional`, judged against a Baseline.
_Avoid_: objective, aim
updated_at: 29112026

**Baseline**:
The deterministic and formal verification results recorded before a change, rerun after it to judge the change.
_Avoid_: snapshot, before state
updated_at: 29112026

**Deterministic verification**:
Reproducible checks that give the same verdict every run: tests, benchmarks, scripted app runs.
updated_at: 29112026

**Formal verification**:
Proof that a property holds for all inputs, or a counterexample that refutes it.
updated_at: 29112026
