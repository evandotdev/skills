# skills

## Motivation

[Mattpocock's skills](https://github.com/mattpocock/skills) and [Poteto's pstack](https://github.com/cursor/plugins/tree/main/pstack) were too good, but I didn't understand a lot of it so just building my own after tinkering a lot of this stuff when I used to use Pi.

# Tech Stack / Tools I Use
- This repository's skills
- Cursor Pro+, mainly on Grok 4.6 High
- Claude Code, mainly for Opus 5.6 Low
  - Code mode (`CLAUDE_CODE_EXPERIMENTAL_CODE_MODE=1`) enabled globally on 2026-12-16 via `/setup-kitchen`

## Layout

- `skills/<name>/` -> modular, repeatable steps that recipes can call. Slash command is `/<name>`.
- `skills/cook/recipes/` -> workflows to achieve X. Run with `/cook`.
- `docs/output-styles/` -> snapshot of Claude Code's built-in output styles, taken 2026-12-13.

## Install

```bash
pnpx skills add evandotdev/skills
# or during development: install this checkout globally
cd evandotdev/skills
pnpx skills add -g .
lefthook install   # pre-commit checks from lefthook.yml
```

Run `/setup-kitchen` on each machine to install the third-party skills this repo uses.

### Hooks installed by skills

Shared hooks come from `skills/setup-kitchen/` and merge into `~/.claude/settings.json` and `~/.codex/hooks.json`. Orca manages its own agent hooks separately.

| Hook | Event | Installed by | Does |
| --- | --- | --- | --- |
| Concise replies | `SessionStart` and `UserPromptSubmit` (Claude Code and Codex) | `/setup-kitchen` | Adds the same response style instructions at session start and on every prompt. |
| `codex-pre-tool.py` | `PreToolUse` on `spawn_agent` and `Bash` (Codex) | `/setup-kitchen` | Checks the model and effort prefix and directs Git worktree changes to `wtc` and `wtr`. |
| `wtc "<name>"` | `WorktreeCreate` | `/setup-kitchen` | Checks out or creates the branch and prints the worktree path. |
| `wtr "<path>"` | `WorktreeRemove` | `/setup-kitchen` | Removes the worktree. |
| `~/.claude/hooks/orca-question-wait.sh` | `Stop` (Claude Code, Codex) | `/setup-kitchen` (symlink) | Marks the Orca pane as waiting when the agent's last message has a `NEEDS_INPUT:` line, ends a line with `?`, or Haiku judges it needs a reply; the card shows the question. Needs `jq`, `claude` and Orca's `claude-hook.sh` or `codex-hook.sh`. |
| `~/.claude/hooks/subagent-slug-check.sh` | `PreToolUse` on `Agent` (Claude Code) | `/setup-kitchen` (symlink) | Blocks a subagent without explicit `model` and `effort` or without the `<family>-<version>-<effort>: ` description prefix. Needs `jq`. |

Installs are copies, so rerun `pnpx skills add -g .` after edits. Eval cases live in `evals/`, outside `skills/`, so they are not installed.

## Example workflows

| Request | Run |
| --- | --- |
| Build a feature, fix a bug, speed something up | `/cook` (Feature, Bugfix, Perf recipes) |
| Critique a screen and settle its look | `/judge-design` |
| Build or polish UI toward a reference | `/designer` |
| Add or fix animations across a site | `/cook` refine-animations |
| Rewrite cards, pages, or emails against their sources | `/cook` refine-copy |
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
| [`/delusional`](skills/delusional/SKILL.md) | Chase absurd goals: 100x faster, half the code deleted, every fixed bug a property test, every implicit invariant proven or refuted. |
| [`/judge`](skills/judge/SKILL.md) | Route a plan or change to every matching judge, or deterministic checks for acceptance criteria, and ask the user about hard cases. |
| [`/judge-design`](skills/judge-design/SKILL.md) | Critique a screen or component and settle its look with `/ask-emil` and `/prototype`. |
| [`/verify-change`](skills/verify-change/SKILL.md) | Verify a change with repo checks, `/judge`, and a runtime pass (`/verify` when the harness has it). |
| [`/create-chore-cleanup`](skills/create-chore-cleanup/SKILL.md) | Generate a system- or project-level `chore-cleanup` skill that lists disposable files on disk and deletes the ones you approve. |
| [`/dont-use-memories-they-get-stale`](skills/dont-use-memories-they-get-stale/SKILL.md) | Check harness memories, flag memory-sourced facts, move them into repo files. |

### Ops

| Skill                                                                                   | For                                                                                             |
| --------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| [`/browser`](skills/browser/SKILL.md)                                                   | Drive Chrome through Playwright MCP; Claude Code delegates to cursor-agent.       |
| [`/setup-kitchen`](skills/setup-kitchen/SKILL.md)                                       | Write `~/.cursor/rules/kitchen-models.mdc`, configure Claude and Cursor CLI, add Playwright MCP to Cursor and Codex. |

### SEO

| Skill                                                                                   | For                                                                                             |
| --------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| [`/submit-indexnow`](skills/submit-indexnow/SKILL.md)                                      | Submit changed URLs to IndexNow and check receipt in Bing Webmaster Tools.               |
| [`/add-markdown-for-agents`](skills/add-markdown-for-agents/SKILL.md) | Serve Markdown to AI agents from the same URL via `Accept: text/markdown`, in any stack. |
| [`/backlink-bro`](skills/backlink-bro/SKILL.md) | Pick the top 100 backlink submission sites for a product, sorted by DR. |
| [`/submit-webmasters`](skills/submit-webmasters/SKILL.md) | Register a deployed site with search engines, submit sitemaps and verify indexing status. |

### GEO

| Skill | For |
| --- | --- |
| [`/agentic-metrics`](skills/agentic-metrics/SKILL.md) | Audit a site's readiness for AI agents with is-agentic, ax audit and Lighthouse. |
| [`/growth-infrastructure`](skills/growth-infrastructure/SKILL.md) | Add PostHog events, MCP analytics, a feedback prompt and search console registration to a product. |

### GTM

| Skill | For |
| --- | --- |
| [`/reddit-market-research`](skills/reddit-market-research/SKILL.md)                          | Collect market research from Reddit with parallel subagents per subreddit.               |

### WIP

New skills land here until they have evals (`/create-skill-eval`), then move to a stable plugin.

| Skill | For |
| --- | --- |
| [`/create-mcp-server`](skills/create-mcp-server/SKILL.md) | Create a remote MCP server at `/mcp`. |
| [`/eval-mcp-server`](skills/eval-mcp-server/SKILL.md) | Test conversations against `mcp-intent.md` with an isolated MCP client. |
| [`/setup-eval-env`](skills/setup-eval-env/SKILL.md) | Propose isolation choices for agent evals and verify the approved setup. |
| [`/self-improve`](skills/self-improve/SKILL.md) | Rank which skills and principles would improve existing skills, and which way each steers. |

#### Growth recipe

Run [`/cook growth`](skills/cook/recipes/growth.md) in the product repo: market research, growth infrastructure, then backlink submissions.

## Credits

`/create-verification-skill` and `/maintain-verification-skill` are copied from [pstack](https://github.com/cursor/plugins/tree/main/pstack), MIT License, Copyright (c) 2026 Lauren Tan. See the `LICENSE` file in each skill folder.

The `/cook` recipe `figure-it-out` is adapted from [pstack figure-it-out](https://github.com/cursor/plugins/blob/main/pstack/skills/figure-it-out/SKILL.md), and the rules in `/antislop` `GUIDELINES.md` are copied from [pstack unslop](https://github.com/cursor/plugins/blob/main/pstack/skills/unslop/SKILL.md). Both are MIT License, Copyright (c) 2026 Lauren Tan.
