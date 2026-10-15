---
name: principle-single-source-of-truth
description: "Apply when the same choice, value, or rule appears in more than one place, when you are about to copy one, or when you brief a subagent. Put it behind one source of truth and derive the rest."
disable-model-invocation: true
---

# Single Source of Truth

- **Consolidate decisions.** Do not repeat the same choice in several places. Put it behind one source of truth and pass the result as a simple flag.
- **Derive, do not duplicate.** Derive types, constants, and docs from the authoritative schema, config, or registry.
- **Point, do not paste.** Give subagents file paths to the spec, plan, or `CONTEXT.md`, not copied summaries.
