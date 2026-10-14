# Authoring or modifying a skill

1. Use `create-skill` skill in Cursor (built-in), or `skill-creator` skill in Claude Code (built-in).
2. Validate the skill frontmatter has `name` and `description`, referenced files exist, cross-skill links resolve.
3. Validate `SKILL.md` length. Count non-empty lines, excluding frontmatter:

   ```bash
   awk '/^---$/ { fm++; next } fm < 2 { next } NF { count++ } END { print count+0 }' SKILL.md
   ```

   For files without frontmatter, use `grep -c '.' <file>`. If `SKILL.md` exceeds 500 lines (the Claude and Cursor skill guide limit), move detail into reference files linked one level deep from `SKILL.md`, then count again.

When in doubt, delete. Keep only text that changes a decision, link to other skills instead of repeating them, and propose a new skill when a workflow keeps coming up.

**Reply:** skill summary, key design decision, validation notes.
