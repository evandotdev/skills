# Called skills stay task-agnostic; /make-plan interviews when it has no scope

Keeps [0003](0003-callers-own-scope.md): the caller (recipe or `/cook`) owns the interview call, type-specific investigation, and what the plan must hold. One exception: `/make-plan` with no scope runs `/interview` with the user to refine the idea and narrow scope, then plans from the result, instead of stopping.

## Status

accepted; supersedes [0003](0003-callers-own-scope.md)

## Considered Options

- Stop and ask the caller for a scope (0003) — rejected; a direct `/make-plan` always bounced with nothing done, while its description invites direct use.
- Drop the direct `/make-plan` trigger — rejected; the user wants to plan an idea without picking a recipe first.

## Consequences

- A called skill still never branches on task type (feature, bugfix, perf, ...). Type-specific steps go in the recipe.
- `/interview` is the only workflow skill `/make-plan` may call, and only when no scope was passed. A caller that passes a scope gets no second interview.
- Review check: a diff that adds task-type wording, or a workflow-skill call other than this one, to a called skill violates this ADR.
