---
name: setup-kitchen
description: Writes ~/.cursor/rules/kitchen-models.mdc and installs the sous-chef subagent into ~/.claude/agents/. Use when the user runs /setup-kitchen or asks to set up the kitchen models.
---

# Setup Kitchen

1. Write `~/.cursor/rules/kitchen-models.mdc`. Follow [kitchen-models.md](kitchen-models.md).
2. Copy [sous-chef.md](sous-chef.md) to `~/.claude/agents/sous-chef.md`, the global scope. Overwrite an existing copy. It applies to new Claude Code sessions.

Do not install skills. Remind the user to run `npx skills add .` (local) or `npx skills add evandotdev/skills` (remote).
