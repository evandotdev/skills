# Callers own task scope; called skills stay task-agnostic

`/make-plan` had grown task-type rows (`plan-types.md`) and called `/interview` itself, duplicating what the `/cook` recipes say and drifting from them. Any skill a recipe calls (`/make-plan`, `/how`, `/handoff`, ...) now stays task-agnostic: the caller (recipe or `/cook`) owns the interview call, type-specific investigation, and what the plan must hold, and passes it in as scope.

## Status

superseded by [0004](0004-make-plan-interviews-without-scope.md)

## Considered Options

- `/make-plan` owns task types and calls `/interview` — rejected; a second copy of each recipe's plan step, which drifted and caused this scope creep.
- Shared type reference read by both — rejected; still splits one recipe's rules across two files.
- Rule for `/make-plan` only — rejected; the same creep can hit any skill recipes call.

## Consequences

- A called skill never branches on task type (feature, bugfix, perf, ...) and never calls workflow skills such as `/interview`. Type-specific steps go in the recipe.
- `/make-plan` with no scope stops and asks the caller for one; it does not interview as a fallback.
- Task types without a recipe are out of scope here; new recipes will come from usage analysis.
- Review check: a diff that adds task-type wording or a workflow-skill call to a called skill violates this ADR.
