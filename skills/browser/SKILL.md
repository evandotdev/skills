---
name: browser
description: Drives the user's agent Chrome through Playwright MCP in extension mode from cursor-agent and Codex. Claude Code delegates browsing to cursor-agent. Use for any browser task, instead of Claude in Chrome, Cursor's browser, or Codex's browser.
---

# Browser

Use the `playwright` MCP server (`mcp__playwright__*` tools) for every browser task. Do not use `mcp__claude-in-chrome__*`, `cursor-ide-browser`, Codex's built-in browser, WebFetch, or curl for pages that need a session.

It drives the user's real Chrome profile through the Playwright MCP Bridge extension, so pages see the user's cookies and logins.

## Claude Code

Do not drive the browser from Claude Code. Delegate the whole browser task to `cursor-agent`, using the `browser` entry of `~/.cursor/rules/kitchen-models.mdc`:

```bash
cursor-agent -p --approve-mcps --model <browser cursor value> "<task>"
```

The task prompt names the goal, the exact output to return (table, pass/fail, findings), and these Rules. Read only that output.

## Setup

In cursor-agent or Codex, if the `playwright` tools are missing, stop and tell the user to run [/setup-kitchen](../setup-kitchen/SKILL.md), then restart the CLI.

## Rules

- Save every screenshot and snapshot under `~/.agents/tmp/browser-screenshots/`, as an absolute path, create if it doesn't exist.
- Open a new tab. Do not touch the user's existing tabs unless asked.
- Browse at power-user human pace: one page at a time, with short pauses between them.
- On a CAPTCHA, login wall, or block page defer back to the user.
- Before you submit a form, post, send, or buy, get the user's approval. Headless: stop and report what you would submit.
- If 10 actions fail in a row, stop and report the blocker to the user.

**Reply:** the output the task asked for, and any blocker or submission held for approval.
