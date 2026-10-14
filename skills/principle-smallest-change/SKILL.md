---
name: principle-smallest-change
description: "Apply when editing code, evaluating diff size, or tempted to add abstractions, layers, or options. Make the smallest coherent change that solves the problem."
disable-model-invocation: true
---

# Smallest Change

- **Minimize the diff.** Make the smallest change that solves the problem. Fewer lines beat "elegant" boilerplate.
- **Consolidate decisions.** Do not repeat the same choice in several places. Put it behind one source of truth.
- **Prefer deletion.** Remove code before you add code.
