---
name: delusional
description: Sets a delusional goal and proves it against a baseline. Use when the user invokes the delusional skill, sets a goal, or plans a rewrite, speedup, or deletion.
---

# Delusional

A goal is a deliberately extreme target. Make each goal delusional. Examples:

- Make this 100x faster.
- Delete half the codebase without breaking anything.
- Turn every fixed bug into a property test.
- Find every implicit invariant, then prove it or find a counterexample.

## Baseline

A baseline is the measured results recorded before a change and rerun after it. Record one before any change:

- Deterministic verification: existing tests, benchmarks, and app-driving verification skills.
- Formal verification: properties proven or refuted for all inputs, with whatever prover, model checker, or property tester fits.

After the change, rerun the baseline. A goal counts only if the baseline still holds.

**Reply:** per goal, the target, the result versus baseline (speedup factor, lines deleted, properties written, invariants proven or refuted with counterexamples), and the ideas left untried.
