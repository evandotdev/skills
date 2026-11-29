# skills

## Motivation

[Mattpocock's skills](https://github.com/mattpocock/skills) and [Poteto's pstack](https://github.com/cursor/plugins/tree/main/pstack) were too good, but I didn't understand a lot of it so just building my own after tinkering a lot of this stuff when I used to use Pi.

# Tech Stack / Tools I Use
- This repository's skills
- Cursor Pro+, mainly on Grok 4.6 High
- Claude Code, mainly for Opus 5.5 Low

## Layout

- `skills/<name>/` -> modular, repeatable steps that recipes can call. Slash command is `/<name>`.
- `skills/cook/recipes/` -> workflows to achieve X. Run with `/cook`.

## Install

```bash
npx skills add evandotdev/skills
# or during development: install this checkout globally
cd evandotdev/skills
npx skills add -g .
lefthook install   # pre-commit checks from lefthook.yml
```

Run `/setup-kitchen` on each machine to install the third-party skills this repo uses.

### Hooks installed by skills

These skills write Claude Code hooks into `~/.claude/settings.json`, or a project's `settings.json` when you pick one:

| Hook | Event | Installed by | Does |
| --- | --- | --- | --- |
| `wtc "<name>"` | `WorktreeCreate` | `/setup-claude` | Checks out or creates the branch and prints the worktree path. |
| `wtr "<path>"` | `WorktreeRemove` | `/setup-claude` | Removes the worktree. |
| `~/.claude/hooks/orca-question-wait.sh` | `Stop` | `/setup-claude`, `/setup-kitchen` | Marks the Orca pane as waiting when Claude's last message ends a line with `?`. Needs `jq` and Orca's `claude-hook.sh`. |

Installs are copies, so rerun `npx skills add -g .` after edits. Eval cases live in `evals/`, outside `skills/`, so they are not installed.

## Example workflows

| Request | Run |
| --- | --- |
| Build a feature, fix a bug, speed something up | `/cook` (Feature, Bugfix, Perf recipes) |
| Critique a screen and settle its look | `/judge-design` |
| Build or polish UI toward a reference | `/designer` |
| Add or fix animations across a site | `/cook` refine-animations |
| Rewrite cards, pages, or emails against their sources | `/cook` refine-copy |
| Capture what a session taught | `/retro` |
| Continue another session's work | `/resume-from-handoff` |

## Skills

Grouped by plugin in `.claude-plugin/marketplace.json`.

### Engineering

| Skill                                                                                   | For                                                                                             |
| --------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| [`/answer`](skills/answer/SKILL.md)                                                     | Extract the last assistant message's questions and answer them in an interactive Q&A flow.      |
| [`/antislop`](skills/antislop/SKILL.md)                                                 | Rewrite wordy phrases into shorter forms with the same meaning.                                 |
| [`/ask-chef`](skills/ask-chef/SKILL.md)                                                 | Answer how this library's skills and recipes work, and list available skills with their sources.           |
| [`/commit-cc`](skills/commit-cc/SKILL.md)                                               | Create a Conventional Commits-style git commit.                                                 |
| [`/cook`](skills/cook/SKILL.md)                                                         | Pick a recipe from `skills/cook/recipes/` and run its steps in order.                           |
| [`/create-skill-eval`](skills/create-skill-eval/SKILL.md) | Write `claude plugin eval` cases (prompt, case.yaml, graders) for a skill.                      |
| [`/create-verification-skill`](skills/create-verification-skill/SKILL.md)               | Generate a project-local skill that drives the app like a user and captures proof. From pstack. |
| [`/handoff`](skills/handoff/SKILL.md)                                                   | Compact the current conversation so another agent can continue the work.                        |
| [`/how`](skills/how/SKILL.md)                                                           | Explain how a subsystem or code path works, with parallel explorers for complex questions.      |
| [`/implement`](skills/implement/SKILL.md)                                               | Coordinate a Cursor worker through Orca orchestration to implement an approved plan from a handoff doc. |
| [`/interview`](skills/interview/SKILL.md)                                               | Scope a feature, bugfix, or perf change and record it as an ADR in `docs/adr/`.                 |
| [`/learn-harness`](skills/learn-harness/SKILL.md) | Review a hard session and propose environment fixes (checks, pointers, reviewer standards). |
| [`/maintain-skill-eval`](skills/maintain-skill-eval/SKILL.md) | Flag drifted, irrelevant, and contradicting eval cases against a skill's current instructions. |
| [`/maintain-verification-skill`](skills/maintain-verification-skill/SKILL.md)           | Audit a verification skill and its feature map against source and live runs. From pstack.       |
| [`/make-plan`](skills/make-plan/SKILL.md)                                               | Plan a change with reasoning, key decisions, data shapes, and essential TODOs before coding.    |
| [`/principle-domain-modeling`](skills/principle-domain-modeling/SKILL.md)               | Model the domain with Domain-Driven Design building blocks.                                     |
| [`/principle-guard-context-window`](skills/principle-guard-context-window/SKILL.md) | Route bulk output to subagents; keep summaries, not raw payloads, in the main thread. |
| [`/principle-minimize-reader-load`](skills/principle-minimize-reader-load/SKILL.md) | Cut layers to trace and state to hold so code is quick to understand. |
| [`/principle-single-source-of-truth`](skills/principle-single-source-of-truth/SKILL.md) | Keep each choice, value, or rule in one place and derive the rest.                              |
| [`/principle-write-less-code`](skills/principle-write-less-code/SKILL.md)               | Make the smallest coherent change that solves the problem.                                      |
| [`/resolve-merge-conflicts`](skills/resolve-merge-conflicts/SKILL.md)                   | Resolve git merge conflicts by keeping both sides' intent, then verify.                         |
| [`/resume-from-handoff`](skills/resume-from-handoff/SKILL.md)                           | Find a handoff document and continue the session from it.                                       |
| [`/ubiquitous-language`](skills/ubiquitous-language/SKILL.md)                           | Keep domain terms consistent by documenting them in `CONTEXT.md`.                               |
| [`/designer`](skills/designer/SKILL.md) | Build UI in a loop toward a reference, with `/ask-emil` picking each step and UI checks after. |
| [`/learn-copy`](skills/learn-copy/SKILL.md) | Retro a session that wrote user-facing text; propose voice guide, brief, and banned-phrase fixes, and record decisions and terms in ADRs and CONTEXT.md. |
| [`/retro`](skills/retro/SKILL.md) | Retro a session with `/learn-harness`, `/learn-copy`, and `/learn-taste`; pick fixes from one merged list. |
| [`/delusional`](skills/delusional/SKILL.md) | Chase absurd goals: 100x faster, half the code deleted, every fixed bug a property test, every implicit invariant proven or refuted. |
| [`/judge`](skills/judge/SKILL.md) | Route a plan or change to every matching judge, or deterministic checks for acceptance criteria, and ask the user about hard cases. |
| [`/judge-design`](skills/judge-design/SKILL.md) | Critique a screen or component and settle its look with `/ask-emil` and `/prototype`. |
| [`/verify-change`](skills/verify-change/SKILL.md) | Verify a change with repo checks, `/judge`, and a runtime pass (`/verify` when the harness has it). |

### Ops

| Skill                                                                                   | For                                                                                             |
| --------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| [`/browser`](skills/browser/SKILL.md)                                                   | Drive Chrome through Playwright MCP; Claude Code delegates to cursor-agent.       |
| [`/setup-claude`](skills/setup-claude/SKILL.md)                                         | Apply preferred Claude Code settings to `~/.claude/settings.json` without touching other keys.  |
| [`/setup-kitchen`](skills/setup-kitchen/SKILL.md)                                       | Write `~/.cursor/rules/kitchen-models.mdc`, configure Claude and Cursor CLI, add Playwright MCP to Cursor and Codex. |
| [`/delegate`](skills/delegate/SKILL.md)                                                 | Start subagents and Orca workers with the agent and model from kitchen-models.            |
| [`/manage-sessions`](skills/manage-sessions/SKILL.md) | List completed agent sessions in this workspace by handoff, task, commit, and idle signals. |
| [`/cleanup`](skills/cleanup/SKILL.md)                                                   | List disposable files skills leave on disk and delete the ones you approve.                     |

### Marketing/SEO

| Skill                                                                                   | For                                                                                             |
| --------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| [`/submit-indexnow`](skills/submit-indexnow/SKILL.md)                                      | Submit changed URLs to IndexNow and check receipt in Bing Webmaster Tools.               |
| [`/seo-competitive-analysis`](skills/seo-competitive-analysis/SKILL.md)                      | Audit a product's SEO against ranking competitors and recommend an N-phase plan.         |

### GTM

| Skill | For |
| --- | --- |
| [`/reddit-market-research`](skills/reddit-market-research/SKILL.md)                          | Collect market research from Reddit with parallel subagents per subreddit.               |

### WIP

TODO: none of these skills have evals yet. Add them with `/create-skill-eval`, then move each skill to a stable plugin.

| Skill                                                                                   | For                                                                                             |
| --------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| [`/quiz-knowledge`](skills/quiz-knowledge/SKILL.md)                                       | Quiz on topics from a knowledge file and grade answers on first principles, depth, and breadth. |
| [`/tailor-resume`](skills/tailor-resume/SKILL.md)                                         | Tailor the base LaTeX resume to each target role and compile a PDF per role.             |

## Credits

`/create-verification-skill` and `/maintain-verification-skill` are copied from [pstack](https://github.com/cursor/plugins/tree/main/pstack), MIT License, Copyright (c) 2026 Lauren Tan. See the `LICENSE` file in each skill folder.

The `/cook` recipe `figure-it-out` is adapted from [pstack figure-it-out](https://github.com/cursor/plugins/blob/main/pstack/skills/figure-it-out/SKILL.md), and the rules in `/antislop` `GUIDELINES.md` are copied from [pstack unslop](https://github.com/cursor/plugins/blob/main/pstack/skills/unslop/SKILL.md). Both are MIT License, Copyright (c) 2026 Lauren Tan.
