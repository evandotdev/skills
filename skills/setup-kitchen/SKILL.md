---
name: setup-kitchen
description: Writes ~/.cursor/rules/kitchen-models.mdc, installs the sous-chef subagent into ~/.claude/agents/, and configures Claude Code and cursor-agent so sous-chef can run headless. Use when the user runs /setup-kitchen or asks to set up the kitchen models.
---

# Setup Kitchen

1. Write `~/.cursor/rules/kitchen-models.mdc`. Follow [kitchen-models.md](kitchen-models.md).
2. Copy [sous-chef.md](sous-chef.md) to `~/.claude/agents/sous-chef.md`, the global scope. Overwrite an existing copy. It applies to new Claude Code sessions.
3. Merge [claude-settings.json](claude-settings.json) into `~/.claude/settings.json` and [cursor-cli-config.json](cursor-cli-config.json) into `~/.cursor/cli-config.json`. Follow [merge-json.md](../setup-claude/merge-json.md) for each.

   `approvalMode: auto-review` falls back to the allowlist when the team or model lacks Auto-review. Never use `--force` or `--yolo` instead.

Do not install skills. Remind the user to run `npx skills add .` (local) or `npx skills add evandotdev/skills` (remote).
