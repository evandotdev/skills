CLAUDE.md is a symlink to this file; edit AGENTS.md.

- Keep all responses brief. No filler words.
- Do not create worktrees, work directly on the `main` branch.
- When adding new skills, put them in the "WIP" section on the installer unless told otherwise.
- When running `/antislop`, apply every rewrite without asking. Leave code spans and blocks unchanged.

# WRITING CODE

- Do not add code comments. Make code self-documenting. Use the project's domain terms to name types, functions, variables, and constants so readers can understand the rules and context. If a block needs explanation, simplify it or extract a clearly named function.

# PORTABILITY

- Keep setup, skills, and repo tooling portable. Reuse existing tools where practical. Document required runtimes, versions, and packages instead of assuming they are installed.
- When code is needed, state the language choice, explain why it fits, and compare two alternatives on portability, type safety, and error messages. Prefer statically typed languages with clear, actionable diagnostics. See [ADR 0009](docs/adr/0009-portable-tooling.md).

# COMMIT SCOPE GUIDELINES

Add as needed if scope doesn't match below

- `skill`: skills and recipes in general (`/cook`, recipes, skill authoring).
- `principle`: `principle-*` skills.
- `domain`: domain language (`/ubiquitous-language`).
- `git`: git workflow skills (`/commit-cc`).
- `build`: repo setup and install (`/setup-kitchen`).
- `wip`: skills and recipes still in progress.

# SKILL GUIDELINES

`scripts/check-skills.sh` (pre-commit) enforces layout: plugin membership, README links, frontmatter names, Codex display names and invocation policies (Go 1.26+ with go.yaml.in/yaml/v4), `~` home paths, eval location, recipe headings, no tracked `.mdc`.

- Skill must exist only in `skills/`
- The plugin installer copies each skill folder in full. Keep only runtime files under `skills/`. Keep repository maintenance tools, tests, fixtures, and development notes outside `skills/` and out of plugin manifests. Put checks in `scripts/`, Go tests in `scripts/check-skills/tests/`, and skill evals in `evals/<skill>/`. See [ADR 0002](docs/adr/0002-runtime-only-skill-folders.md).
- Skills ship without this repo's `CONTEXT.md`, `docs/`, and README. Define each term a skill uses inside that skill; `CONTEXT.md` is only the authoring reference. A target project's own `CONTEXT.md` and `docs/adr/` are fine to read.
- Keep `skills/` flat; groups (Engineering, Ops, SEO, GEO, GTM, WIP) exist only as plugins in `.claude-plugin/marketplace.json`.
- Use "coding agent" for generic references. Name a product only when its specific behavior, commands, or configuration matter.
- Slash command is `/<name>` in Cursor and Claude Code.
- Frontmatter `description` is read by every coding agent. Name skills in plain words ("the cook skill", "invokes the cook skill"), never `/<name>` or `$<name>`; `check-skills` rejects both.
- Whenever `SKILL.md` includes `disable-model-invocation`, set `policy.allow_implicit_invocation` explicitly in the skill’s `agents/openai.yaml` to the opposite boolean (true for false, false for true). If the Claude Code flag is removed, remove the Codex restriction too.
- In every `agents/openai.yaml`, set `interface.display_name` to the exact `name` from `SKILL.md`, preserving case and hyphens (e.g. `create-verification-skill`).
- Subagent model changes (recipe, skill, or role entries) go in the defaults table in `skills/setup-kitchen/kitchen-models.md`, the source of `~/.cursor/rules/kitchen-models.mdc`.
- After changing a skill, run `pnpx skills add -g .`. `~/.claude/CLAUDE.md` points agents at the installed copies in `~/.agents/skills`.
- Write "ask with the question tool", never per-harness tool names; only `/answer` names them ([ADR 0001](docs/adr/0001-generic-question-tool-wording.md)).
- In README.md, group skills under the `skills` heading by marketplace plugin.
- Credit other authors only in the README.md Credits section, never in skill or recipe text. Per-skill `LICENSE` files stay when a whole skill is copied.
- Before writing or changing a skill, work through [thoughts](docs/thoughts.md). Never edit `docs/thoughts.md`; it is handwritten by the user.
- Never manage Orca’s own hooks anywhere in this repository. Leave installation, updates, ordering, and removal to Orca ([ADR 0010](docs/adr/0010-orca-owns-its-agent-hooks.md)).
- Eval format and run command: [EVAL-FORMAT.md](skills/create-skill-eval/EVAL-FORMAT.md).

# RECIPE GUIDELINES

- All recipes must exist only in `skills/cook/recipes/`
- Recipes must only exist as <recipe_name>.md files, with no nested folders.
- The line 1 `# <title>` names the task; `/cook` routes on this title only.
- Recipes have no frontmatter. Skills keep their frontmatter.
- Every skill (except `principle-*` and `/answer`) and recipe ends with a `**Reply:**` line naming what the final report must contain. List only content specific to that recipe.
