# CONTEXT.md Format

```md
# {Context Name}

{One or two sentences: what this context is and who it serves.}

## {Cluster}

**AppUser**:
The person the product is designed for.
_Avoid_: account, client, customer
updated_at: 19112026

**Free Plan**:
The product's free tier
_Avoid_: trial
updated_at: 19112026
```

## Rules

- One term per concept. Pick the best word. List the others under `_Avoid_`, with a scope note when the word is valid elsewhere: `_Avoid_: trial (when you mean the Free Plan)`.
- Define what the term is in one or two sentences. Do not describe how the code does it.
- Use defined terms inside other definitions, with the capitalisation or PascalCase where fit.
- Split concepts that differ in kind. e.g. A Plan is not a kind of person, so do not write "Pro AppUser".
- State the boundary when two terms are close: "It is not Work Body."
- Add only project-specific terms. Leave out general programming terms.
- No implementation details: no endpoints, tables, flags, or library names. Put those in an ADR.
- Group terms under `##` clusters when clusters exist. A flat list is fine otherwise.
- Edit a stale definition in place. Do not keep the old one.
- Add updated_at: ddmmyyyy for each term to flag stale definitions.

## Multiple contexts

A root `CONTEXT-MAP.md` lists each context, its `CONTEXT.md` path, and how the contexts relate:

```md
# Context Map

- [Billing](./src/billing/CONTEXT.md) - Plans, Usage, and Paid-plan Trials
- [Library](./src/library/CONTEXT.md) - Transcripts, Shared Work, and Private Work
```
