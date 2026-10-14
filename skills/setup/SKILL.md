---
name: setup
description: Installs skills with the same options as `npx skills add`, then writes ~/.cursor/rules/kitchen-models.mdc. Use when the user runs /setup or asks to install or set up these skills.
---

# Setup

Install skills with the same command as `npx skills add evandotdev/skills`, so `/setup` and the CLI give the same result.

## Steps

1. List the available skills:

```bash
npx -y skills add evandotdev/skills --list
```

2. Ask the user the same choices the CLI prompts for:

- Skills: all (`'*'`) or specific names from step 1.
- Agents: all (`'*'`) or specific agent names (e.g. `cursor`, `claude-code`, `codex`).
- Scope: project (default) or global (`-g`).
- Method: symlink (default) or copy (`--copy`).

3. Run the install with the user's answers:

```bash
npx -y skills add evandotdev/skills --skill <skills...> --agent <agents...> [-g] [--copy] -y
```

4. Report the output. Do not change the installed files.

5. Write `~/.cursor/rules/kitchen-models.mdc`. Follow [kitchen-models.md](kitchen-models.md).
