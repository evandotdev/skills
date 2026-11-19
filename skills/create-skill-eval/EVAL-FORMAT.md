# Eval case format

Cases live at the repo root, outside `skills/`, so `npx skills add` never installs them. Layout, matching `evals/answer/`:

```
evals/<name>/<case>/
├── prompt.md
├── case.yaml
├── graders/NN-<first-words>.md
└── files/            # only if the case needs inputs
```

Run with `./run-evals <name> [claude plugin eval options]` from the repo root. It moves the cases into `skills/<name>/evals/` so only that skill is under test, runs `claude plugin eval`, moves cases and report back (reports in `evals/<name>/results/`, git-ignored), and logs the run as a comment on the `evals: <name>` GitHub issue with the model and report link. The pre-commit hook in `.githooks/` rejects any `skills/*/evals/`.

## prompt.md

Settings block copied as is; add only tools the skill needs to `allowed_tools`. Unknown keys fail the load. Then the prompt exactly as a user types it. When the skill reads prior conversation, quote it inside `<<<` / `>>>` and end with the slash command.

```markdown
---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

The previous assistant message was:

<<<
...
>>>

/<name>
```

## case.yaml

Quote the version. `expected_outcome` is one or two terse lines.

```yaml
schema_version: "1.1"
name: <case>
expected_outcome: |
  One multiSelect parent plus #1, #2 sub-questions with N.A., all in the first call.
```

## graders/

One checkable claim per file, numbered `01-`, `02-`, …; slug is the claim's first four or five words, kebab-cased. Same header every time:

```markdown
---
type: llm
focus: trace
weight: 1
---

No call has more than 4 questions and no question has more than 4 options
```

- State observable behavior (tool calls, their arguments, files, final message), not intent.
- Include negative claims ("No sub-question is asked for #3") where the skill must hold back.
- Name a tool by role ("the question tool"), not harness name.

### Referenced skills

Called skills run live, so their bugs can fail the case. Split graders into two layers so a failure names its owner:

- `NN-handoff-<slug>.md`: the target skill's own job: which skill it calls, with what arguments, at which step. ("The run invokes `/make-plan` with the bugfix recipe")
- `NN-downstream-<slug>.md`: what the called skill produced. ("The plan lists a log-check TODO")

Handoff passes and downstream fails: the fault is in the called skill; check its own evals. Handoff fails: the fault is in the target skill. Raise `max_turns` and `timeout_seconds` for long chains.

## Input files

Put them in `files/`, end the prompt with `Input files: a.csv, b.txt`, add `place-files.sh` (`cp -R "$(dirname "$0")/files/." .`), and set in `case.yaml`:

```yaml
context:
  scaffold_script: place-files.sh
```
