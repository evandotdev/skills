---
name: judge
description: Judges a plan or a change. Routes it to every matching judge skill, such as judge-design for UI, proposes deterministic checks for acceptance criteria no judge covers, and asks the user about ambiguous, hard, and edge cases. Use when the user invokes the judge skill, when the make-plan or verify-change skill calls it, or when asked to judge, grade, review against the request, or define acceptance criteria or checks.
---

# Judge

The caller passes a plan  or a change, plus the request, the ADR in `docs/adr/` if one covers it, and any evidence.

## 1. Route

A judge is a skill named `judge-*` that grades one kind of work. List judges: project skills named `judge-*`, installed `judge-*` skills, and `judge-*` skills in this library. Match each to the kind of work the plan or change touches, such as `/judge-design` for UI. Fan out and run every judge that matches, not only the first.

## 2. Acceptance criteria

Write criteria for any part of the work no judge covers. Write them from the request and the ADR, before reading any run output, so they test the claim and not what the run showed. Each criterion is one end state an agent can observe, such as "running `cli --from ''` prints `error: --from requires a value` and exits 2".

Do not save criteria to a file. Propose a deterministic check for each, in this order:

- a test, type, or lint rule the repo's existing tools run, such as a unit test, a `tsc` type, an `eslint` or `biome` rule, or a script in CI
- a feature in the project's verification skill when only a run of the app can prove it: run `/create-verification-skill` or `/maintain-verification-skill` when the generated verification skill exists

For a change, grade each criterion against the evidence: pass, fail, or unclear, with the evidence quoted.

## 3. Hard cases

Collect each case where:

- the evidence gives no clear pass or fail for a criterion
- two judges, or a judge and a criterion, disagree
- the request leaves an input or state undefined, such as empty, huge, non-Latin, concurrent, offline, or repeated input
- the work differs from the request in a way that may be intended

Each case gets a question, its evidence, a recommended answer, and a difficulty:

- easy: one answer follows from the request, the ADR, or the code's existing behavior
- medium: two fair answers, cheap to change later
- hard: two fair answers, and the choice touches public APIs, data, security, or billing, or is hard to reverse

No cases: skip to step 4 and ask nothing.

Rigor is how much of the judgment goes to the user. Decide it yourself from the task, never from the caller or the user's wording:

- high rigor: the work has a one-way door, such as deletes, public posts, global config, finances, production, database, or security.
- low rigor: the work is a reversible local edit
- normal: anything else, such as a reversible change to shared code

State the rigor and why in the reply. Ask with the question tool, recommended answer first, in one batch:

| Rigor | Ask | Decide and flag |
| --- | --- | --- |
| low | none | all |
| normal | medium, hard | easy |
| high | all | none |

No user present (autonomous worker, subagent, local model): decide every case. Decide means take the recommended answer and list it under key decisions in the reply, with its difficulty, so the user can overturn it.

Each answer becomes a criterion with its own proposed check, so later runs check it instead of asking again.

## 4. Verdict

PASS only when every judge passes and every criterion passes. Any fail is FAIL. An unclear criterion with no answer is FAIL.

**Reply:** verdict, rigor and why, judges run and each verdict, each criterion with its grade and evidence, hard cases with difficulty, the answer taken, and who chose it (user or decided), and the proposed check per criterion.
