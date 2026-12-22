---
name: maintain-skill-eval
description: Audits a skill's eval cases in evals/<name>/ against its current SKILL.md and references, flagging drifted, irrelevant, and contradicting cases and graders, then fixes the approved ones. Use when the user invokes the maintain-skill-eval skill, after a skill's instructions change, or asks whether a skill's evals are stale, still valid, or out of date.
---

# Maintain Skill Eval

1. Read the target skill's `SKILL.md`, its linked references, and every case in `evals/<name>/`. Run `git log -p -- skills/<name>/SKILL.md` to see which rules changed since each case was last touched.
2. Classify each case and grader:
   - **Contradicts**: a grader or `expected_outcome` demands behavior the current instructions forbid or replace.
   - **Drifted**: still valid in intent, but names old terms, limits, steps, tools, or file paths.
   - **Irrelevant**: tests a rule the skill no longer has, or duplicates another case.
   - **Broken**: violates the format in [create-skill-eval/EVAL-FORMAT.md](../create-skill-eval/EVAL-FORMAT.md) (`name` differs from folder, unquoted version, free text in settings, no grader, a grader on a called skill's output without the `handoff-`/`downstream-` split).
   - **OK**: everything else.
3. List current rules no case covers.
4. Report a table: case, grader file, class, the conflicting instruction quoted, proposed fix (edit, delete, or rewrite). Ask with the question tool which fixes to apply.
5. Run `/skill-creator` or `anthropic-skills:skill-creator` and apply approved fixes with its Test Cases templates, plus the house rules in EVAL-FORMAT.md. Renumber graders after deletes so numbering stays contiguous. Leave non-`llm` graders and `evals.json` untouched unless the user names them.
6. Offer `/create-skill-eval` for the uncovered rules; it writes them through skill-creator.

**Reply:** findings table, fixes applied, uncovered rules.
