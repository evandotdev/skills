---
name: delusional
description: Sets a delusional Goal and proves it against a Baseline. Use when the user runs /delusional, sets a goal, or plans a rewrite, speedup, or deletion.
---

# Delusional

Make each Goal delusional. Examples:

- Make this 100x faster.
- Delete half the codebase without breaking anything.
- Turn every fixed bug into a property test.
- Find every implicit invariant, then prove it or find a counterexample.

## Baseline

Record a Baseline before any change:

- Deterministic verification: existing tests, benchmarks, and app-driving verification skills.
- Formal verification: properties proven or refuted for all inputs, with whatever prover, model checker, or property tester fits.

After the change, rerun the Baseline. A Goal counts only if the Baseline still holds.

**Reply:** per Goal, the target, the result versus Baseline (speedup factor, lines deleted, properties written, invariants proven or refuted with counterexamples), and the ideas left untried.
