# ADR Format

ADRs live in `docs/adr/` at the main repo root (`dirname "$(git rev-parse --path-format=absolute --git-common-dir)"`): `0001-slug.md`, `0002-slug.md`. Create `docs/adr/` only when the first ADR is needed. Number = highest existing + 1.

## Template

```md
# {Decision title in domain terms}

{1-3 sentences: context, decision, why.}

## Status

accepted

## Considered Options

- {Option} - rejected; {reason}.

## Consequences

- {Non-obvious downstream effects.}
```

## Rules

- Status is only `accepted` or `superseded by [NNNN](NNNN-slug.md)`. Never `proposed`. When a new ADR replaces one, update the old ADR's status.
- Drop Considered Options or Consequences when they add nothing.

## When to write one

Small changes get no ADR. All three must hold:

1. **Hard to reverse.** Changing your mind later costs real effort.
2. **Surprising without context.** A future reader would wonder why.
3. **Real trade-off.** Genuine alternatives existed.

Qualifies: architectural shape, integration patterns, lock-in tech, boundary and scope decisions, deliberate deviations from the obvious path, constraints not visible in code, non-obvious rejections.
