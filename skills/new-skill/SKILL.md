---
name: new-skill
description: Creates a new agent skill (SKILL.md with frontmatter, instructions, and optional scripts or references) in this repository. Use when the user asks to create, add, write, or scaffold a skill.
---

# New Skill

Create a skill in `skills/<name>/` that the `skills` CLI (`npx skills add evandotdev/skills`) can discover.

Copy this checklist and track progress:

```
Skill Progress:
- [ ] Step 1: Define purpose and triggers
- [ ] Step 2: Pick the name
- [ ] Step 3: Write the frontmatter
- [ ] Step 4: Write the body
- [ ] Step 5: Add bundled files (if needed)
- [ ] Step 6: Validate
```

## Step 1: Define purpose and triggers

Get from the user:

- The task the skill performs.
- The requests or contexts that should trigger it.
- Context the agent does not already have (conventions, commands, schemas, rules).

If a past conversation shows the workflow, extract the context the user had to repeat. Ask only when purpose or trigger is unclear.

## Step 2: Pick the name

- Lowercase letters, numbers, and hyphens only. Max 64 characters.
- No reserved words: `anthropic`, `claude`.
- Specific, not vague (`helper`, `utils`, `tools`, `data` are bad).
- Match the pattern of existing names in `skills/`.
- The folder name must equal `name`: `skills/<name>/SKILL.md`.

## Step 3: Write the frontmatter

```markdown
---
name: <name>
description: <Does X, Y, Z>. Use when <triggers: user phrases, file types, contexts>.
---
```

`description` rules:

- Third person ("Processes Excel files"), never "I can" or "You can".
- State what the skill does and when to use it. Include key terms the user will say.
- Non-empty, max 1,024 characters, no XML tags.

The agent sees only `name` and `description` before it loads the skill. A vague description means the skill never triggers.

## Step 4: Write the body

Keep the body under 500 lines. The agent is already capable: add only context it lacks. Remove every sentence that does not change behavior.

Match specificity to risk:

- **High freedom** (many valid approaches): short heuristics.
- **Medium freedom** (preferred pattern): template or pseudocode with parameters.
- **Low freedom** (fragile or must be consistent): exact command, plus "Do not modify the command."

Use these patterns as needed:

- **Workflow**: numbered steps. For long workflows, add a copyable checklist like the one at the top of this file.
- **Feedback loop**: run validator, fix errors, repeat. Proceed only when validation passes.
- **Template**: exact output format for strict outputs. A default the agent can adapt for flexible outputs.
- **Examples**: input/output pairs when output style matters.
- **Conditional**: "Creating X? Follow A. Editing X? Follow B."
- **Default with escape hatch**: give one default tool or approach, and an alternative only for a named case. Do not list many options.

Content rules:

- Use one term per concept throughout.
- No time-sensitive statements ("before August 2025..."). Put deprecated methods in an "Old patterns" section.
- Use forward slashes in all paths.
- Use fully qualified MCP tool names: `ServerName:tool_name`.
- State required packages and install commands. Do not assume tools exist.

## Step 5: Add bundled files (if needed)

Move detail out of `SKILL.md` when it is large or used only in some cases:

```
skills/<name>/
├── SKILL.md        # Overview and navigation
├── scripts/        # Executable code
├── references/     # Docs loaded on demand
└── assets/         # Templates, resources
```

- Link each file directly from `SKILL.md` and say when to read it. Keep references one level deep: no file links to another reference file.
- Give files descriptive names (`references/finance.md`, not `doc2.md`).
- Add a table of contents to reference files over 100 lines.
- For each script, say whether to run it ("Run `scripts/validate.py`") or read it ("See `scripts/validate.py` for the algorithm").
- Scripts must handle errors themselves, print specific error messages, and name every constant with its reason.
- For batch or destructive operations, use plan, validate, then execute: write a plan file, check it with a script, then apply it.

## Step 6: Validate

1. Run:

   ```bash
   npx -y skills add . --list
   ```

   The skill must appear with its description. If not, fix the frontmatter and run again.

2. Check against this list. Fix each failure, then check again:
   - [ ] Description is third person, specific, and states what and when
   - [ ] Body is under 500 lines and has no information the agent already knows
   - [ ] Terminology is consistent
   - [ ] Examples are concrete
   - [ ] References are one level deep
   - [ ] Critical operations have validation steps
   - [ ] No time-sensitive information
   - [ ] All paths use forward slashes

3. Give the user three test prompts that should trigger the skill and the expected behavior for each. Tell the user to run them in a fresh session and report where the agent struggles, so the skill can be refined.
