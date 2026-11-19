# Authoring or modifying a skill

1. Place the skill where the project's conventions say (its `CLAUDE.md` or `AGENTS.md`), else in `.claude/skills/<name>/`. Frontmatter `name` matches the leaf directory.
2. Run built-ins `/skill-creator` or `anthropic-skills:skill-creator` in Claude Code, or `/create-skill` in Cursor. Do not draft the skill without it.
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

4. After the skill changes, ask with the question tool whether to generate and run evals. On yes, run them per skill-creator and review results in a short-lived `generate_review.py` server so feedback lands in the workspace; kill it after reading `feedback.json`. If the port is blocked, use `--static <path>`.
5. Follow any project rules for registering a new skill (README listing, installer, model defaults).
**When in doubt, delete. Keep only text that changes a decision, link to other skills instead of repeating them, and propose a new skill when a workflow keeps coming up.**

**Reply:** skill summary, key design decision, validation notes, eval results or why skipped.
