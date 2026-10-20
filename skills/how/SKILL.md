---
name: how
description: Explains how a subsystem, code path, or feature works, at the level of a senior engineer onboarding onto it. Use when the user asks "how does X work", wants a code walkthrough before changing something, or runs /how.
---

Explore codebase to answer "how does X work?" questions. Produce architectural explanations at the level of a senior engineer onboarding onto a subsystem, enough to build a working mental model, not so much that it reads like annotated source code.

- Call `/ubiquitous-language` skill to ensure that the question only uses existing concepts. If unclear, redirect back to user.

# Complexity

Assess complexity based on the following heuristics:

Simple(a single module/class/function, a small script/utility, a narrow question e.g. how does function X work?): Go to Explainer step
Complex(new feature/perf/bugfix, codebase walkthrough, full architecture): Go to Explorer step

When in doubt, take the simple path. If the scope is ambiguous, state your interpretation and continue.

# Explorer (Complex Only)

Use decomposition (split complex question into focused subquestions) and/or expansion (rewording/enriching question with related concepts) where fit, but you must not change semantics.
For each of the questions, spawn a new built-in Explore subagent (Cursor: `subagent_type: explore`, `readonly: true`; Claude Code: `subagent_type: Explore`).
Build each prompt from [references/explorer-prompt.md](references/explorer-prompt.md).

- Use 2-4 subquestions. Each covers a distinct slice with no overlap.
- Spawn every explorer in one message so they run in parallel.
- Set `model` to the `how explorer` line in `~/.cursor/rules/kitchen-models.mdc`. With no line, inherit model from parent chat.
- Claude Code also reads `~/.cursor/rules/kitchen-models.mdc`. Pass the slug's family (`opus`, `sonnet`, `haiku`) as `model`; for a non-Claude slug, inherit.
- Wait for every explorer to return before the Explainer step.

# Explainer

Build the prompt from [references/explainer-prompt.md](references/explainer-prompt.md).

- Spawn one read-only general-purpose subagent (Cursor: `subagent_type: generalPurpose`, `readonly: true`; Claude Code: `subagent_type: general-purpose`, told not to edit files).
- Set `model` to the `how explainer` line in `~/.cursor/rules/kitchen-models.mdc`. With no line, inherit model from parent chat.
- Simple path: delete the Explorer findings section from the prompt.
- Complex path: paste every explorer's output into `{explorer_findings}` unchanged.

# Present

Show the explainer's output. Light edits for clarity or conversation context are fine. Do not rewrite it.
