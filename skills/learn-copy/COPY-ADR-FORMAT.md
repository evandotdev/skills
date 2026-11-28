# Copy ADR Format

Copy ADRs record why copy says what it says. They live in `docs/copy/` at the main repo root, beside `VOICE.md`: `0001-slug.md`, `0002-slug.md`. Create `docs/copy/` only when the first one is needed. Number = highest existing + 1. Code and architecture decisions stay in `docs/adr/`.

Use the template and status rules in [ADR-FORMAT.md](../principle-domain-modeling/ADR-FORMAT.md), with one added section after Status for claim decisions:

```md
## Sources

- {Source path or link}: {what it says}
- Follow-up: {source to fix so it matches the copy, or "none"}
```

## When to write one

Write one when either holds; its "When to write one" rules do not apply here:

1. **Policy.** The decision governs more than one piece of copy: positioning, audience, tone, claim policy (e.g. "show sourced metrics, not feature lists").
2. **Claim conflict.** Sources disagree on a published claim, number, or date, and the user picked one (e.g. resume says 500%, notes say 5x).

A single wording rewrite is a `VOICE.md` rule, not a copy ADR. A term is a `CONTEXT.md` entry.
