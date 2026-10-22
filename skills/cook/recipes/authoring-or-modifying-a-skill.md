# Authoring or modifying a skill

1. Use `create-skill` skill in Cursor (built-in), or `skill-creator` skill in Claude Code (built-in).
2. Validation:

- frontmatter has `name` and `description`, referenced files exist, cross-skill links resolve.
- `SKILL.md` length. If file exceeds 50 lines, move detail into reference files linked one level deep from `SKILL.md`, then count again.

```bash
# count non-empty lines incl frontmatter
awk '/^---$/ { fm++; next } fm < 2 { next } NF { count++ } END { print count+0 }' SKILL.md
# to excl frontmatter
grep -c '.' <file>
```

- language force. Use directive & imperative language. Keep advisory language only for a default the agent may override, and state the override condition.

3. Path is `skills/<name>/` or `skills/<group>/<name>/`. One group level. Group folders have no `SKILL.md`. Frontmatter `name` matches the leaf directory.
4. If the user specifies a default model during skill create/edit, add the name and model to the defaults table in `skills/setup-kitchen/kitchen-models.md`. Do not add a row if no default was specified.

**When in doubt, delete. Keep only text that changes a decision, link to other skills instead of repeating them, and propose a new skill when a workflow keeps coming up.**

**Reply:** skill summary, key design decision, validation notes.
