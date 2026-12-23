# Authoring or modifying a skill

1. Edit only a locally installed skill: the path the project's conventions name (its `CLAUDE.md` or `AGENTS.md`), else `.claude/skills/<name>/`. Never edit a plugin copy (`~/.claude/plugins/`); it is overwritten on update. Frontmatter `name` matches the leaf directory.
2. Run `$skill-creator` in Codex, `/skill-creator` or `anthropic-skills:skill-creator` in Claude Code, or `/create-skill` in Cursor. Do not draft the skill without it. Any other harness: use its skill-authoring skill if it has one, else draft from this recipe and run step 3.
3. Validation:

- frontmatter has `name` and `description`, referenced files exist, cross-skill links resolve.
- `SKILL.md` length, excluding frontmatter. If it exceeds 50 non-empty lines, move detail into reference files linked one level deep from `SKILL.md`, then count again.

```bash
# non-empty lines, excl frontmatter (use this for the 50-line limit)
awk '/^---$/ { fm++; next } fm < 2 { next } NF { count++ } END { print count+0 }' SKILL.md
# non-empty lines, incl frontmatter
grep -c '.' SKILL.md
```

- imperative voice. Keep advisory language only for a default the agent may override, and state the override condition.
- run `/antislop` on the new or changed text and apply its rewrites.
- if the repo has `docs/thoughts.md`, answer each of its questions for this skill and fix what they expose. Never edit that file.

4. After the skill changes, if `<repo root>/evals/<name>/` already holds cases, run `/maintain-skill-eval` on them. Then ask with the question tool whether to generate and run evals. On yes, write cases with `/create-skill-eval` into `<repo root>/evals/<name>/`, never inside the skill folder. Run `./run-evals <name>` from the repo root; it moves the cases into the skill for `claude plugin eval` and back to `evals/<name>/` afterward. Report its score and report link.
5. Follow any project rules for registering a new skill (README listing, installer, model defaults). New skills go in the WIP plugin; default paths come from `~/.claude/CLAUDE.md` Sources.
Link reference tables; never copy them into another skill.
**When in doubt, delete. Keep only text that changes a decision, link to other skills instead of repeating them, and propose a new skill when a workflow keeps coming up.**

**Reply:** skill summary, key design decision, validation notes, eval results or why skipped.
