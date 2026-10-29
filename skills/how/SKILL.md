---
name: how
description: Explains how a subsystem, code path, or feature works, at the level of a senior engineer onboarding onto it. Use when the user asks "how does X work", wants a code walkthrough before changing something, or runs /how.
---

Explore codebase to answer "how does X work?" questions. Produce architectural explanations at the level of a senior engineer onboarding onto a subsystem, enough to build a working mental model, not so much that it reads like annotated source code.

- Call `/ubiquitous-language` skill to ensure the question uses only existing concepts. If unclear, redirect to user.

# Complexity

Assess complexity:

Simple(a single module/class/function, a small script/utility, a narrow question e.g. how does function X work?): Go to Explainer step
Complex(new feature/perf/bugfix, codebase walkthrough, full architecture): Go to Explorer step

When in doubt, take the simple path. If the scope is ambiguous, state your interpretation and continue.

# Explorer (Complex Only)

Use decomposition (split complex question into focused subquestions) and/or expansion (rewording/enriching question with related concepts) where fit, but you must not change semantics.
For each question, spawn one explorer (Cursor: `subagent_type: explore`, `readonly: true`; Claude Code: an Orca Cursor worker per `/orchestration` at fan-out depth 1 (coordinator only), `worker-start --agent cursor --worktree current`, with the prompt plus "Read-only: do not edit files. Write your return to a report file and send it with `--report-path`." as `--spec`).
Build each prompt from [references/explorer-prompt.md](references/explorer-prompt.md).

- Use 2-4 subquestions. Each covers a distinct slice with no overlap.
- Spawn every explorer in one message (Orca: start every worker before the first wait) so they run in parallel.
- Set `model` and `effort` from the `how explorer` entry in `~/.cursor/rules/kitchen-models.mdc`, as its header says. Orca: pass its `cursor` value as `--model`. File or entry missing: inherit the parent's model.
- Wait for every explorer to return before the Explainer step. Orca: an explorer's output is its report file.

# Explainer

Follow [references/explainer-prompt.md](references/explainer-prompt.md) yourself, in this session. Do not spawn a subagent. Do not edit files.

- Simple path: skip the Explorer findings section.
- Complex path: use every explorer's output, unchanged, as `{explorer_findings}`.

# Present

Show the explanation, in the sections the explainer prompt names.
