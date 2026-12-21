CLAUDE.md is a symlink to this file; edit AGENTS.md.

- Keep all responses brief. No filler words.
- Do not create worktrees, work directly on the `main` branch.
- When adding new skills, put them in the "WIP" section on the installer unless told otherwise.
- When running `/antislop`, apply every rewrite without asking. Leave code spans and blocks unchanged.

# COMMIT SCOPE GUIDELINES

Add as needed if scope doesn't match below

- `skill`: skills and recipes in general (`/cook`, recipes, skill authoring).
- `principle`: `principle-*` skills.
- `domain`: domain language (`/ubiquitous-language`).
- `git`: git workflow skills (`/commit-cc`).
- `build`: repo setup and install (`/setup-kitchen`).
- `wip`: skills and recipes still in progress.

# SKILL GUIDELINES

`scripts/check-skills.sh` (pre-commit) enforces layout: plugin membership, README links, frontmatter names, `~` home paths, eval location, recipe headings, no tracked `.mdc`.

- Skill must exist only in `skills/`
- Skills ship without this repo's `CONTEXT.md`, `docs/`, and README. Define each term a skill uses inside that skill; `CONTEXT.md` is only the authoring reference. A target project's own `CONTEXT.md` and `docs/adr/` are fine to read.
- Keep `skills/` flat; groups (Engineering, Ops, Marketing/SEO, GTM, WIP) exist only as plugins in `.claude-plugin/marketplace.json`.
- Slash command is `/<name>` in Cursor and Claude Code.
- Whenever `SKILL.md` includes `disable-model-invocation`, set `policy.allow_implicit_invocation` explicitly in the skill’s `agents/openai.yaml` to the opposite boolean (true for false, false for true). If the Claude Code flag is removed, remove the Codex restriction too.
- In every `agents/openai.yaml`, set `interface.display_name` to the exact `name` from `SKILL.md`, preserving case and hyphens (e.g. `create-verification-skill`).
- Subagent model changes (recipe, skill, or role entries) go in the defaults table in `skills/setup-kitchen/kitchen-models.md`, the source of `~/.cursor/rules/kitchen-models.mdc`.
- After changing a skill, run `pnpx skills add -g .`. `~/.claude/CLAUDE.md` points agents at the installed copies in `~/.agents/skills`.
- Write "ask with the question tool", never per-harness tool names; only `/answer` names them ([ADR 0001](docs/adr/0001-generic-question-tool-wording.md)).
- In README.md, group skills under the `skills` heading by marketplace plugin.
- Credit other authors only in the README.md Credits section, never in skill or recipe text. Per-skill `LICENSE` files stay when a whole skill is copied.
- Before writing or changing a skill, work through [thoughts](docs/thoughts.md). Never edit `docs/thoughts.md`; it is handwritten by the user.
- Eval format and run command: [EVAL-FORMAT.md](skills/create-skill-eval/EVAL-FORMAT.md).

# RECIPE GUIDELINES

- All recipes must exist only in `skills/cook/recipes/`
- Recipes must only exist as <recipe_name>.md files, with no nested folders.
- The line 1 `# <title>` names the task; `/cook` routes on this title only.
- Recipes have no frontmatter. Skills keep their frontmatter.
- Every skill (except `principle-*` and `/answer`) and recipe ends with a `**Reply:**` line naming what the final report must contain. List only content specific to that recipe.