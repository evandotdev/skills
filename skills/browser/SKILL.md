---
name: browser
description: Drives the user's agent Chrome through Playwright MCP in extension mode from any agent with the `playwright` tools, with Orca's built-in browser as the fallback. Harnesses without the `playwright` tools delegate the task to an Orca worker. Use for any browser task, instead of Claude in Chrome, Cursor's browser, or Codex's browser.
---

# Browser

Use the `playwright` MCP server (`mcp__playwright__*` tools) for every browser task. Do not use `mcp__claude-in-chrome__*`, `cursor-ide-browser`, Codex's built-in browser, WebFetch, or curl for pages that need a session.

It drives the user's real Chrome profile through the Playwright MCP Bridge extension, so pages see the user's cookies and logins.

## Fallback: Orca

If the `playwright` tools are missing or the extension won't connect, use Orca's built-in browser through the `orca` CLI. Its commands are in `orca skills get orca-cli --reference browser`. Orca's browser does not share the user's Chrome logins, so use it only for local and public pages. For a page that needs a session, stop and report the Playwright blocker instead.

## Delegating

A harness without the `playwright` tools, or a parent guarding its context (such as Claude Code), does not drive the browser itself. Hand the whole browser task to an Orca worker per [orca.md](../implement/orca.md), with the `browser` entry. The worker reads pages and snapshots in its own context and returns only the requested output.

The task prompt names the goal, the exact output to return (table, pass/fail, findings), the Orca fallback, and these Rules. Read only that output.

## Setup

If the `playwright` tools are missing, or headless `cursor-agent` rejects their calls (`User rejected MCP`), tell the user to run [/setup-kitchen](../setup-kitchen/SKILL.md) and restart the CLI. Meanwhile use the Orca fallback.

## Rules

- Save every screenshot and snapshot under `~/.agents/tmp/browser-screenshots/`, as an absolute path, create if it doesn't exist. Copy Orca screenshots there from the path Orca prints.
- Open a new tab and close it when done. Do not touch the user's existing tabs unless asked.
- Browse at power-user human pace: one page at a time, with short pauses between them.
- On a CAPTCHA, login wall, or block page defer back to the user.
- Before you submit a form, post, send, or buy, get the user's approval. Headless: stop and report what you would submit.
- If 10 actions fail in a row, stop and report the blocker to the user.

**Reply:** the output the task asked for, which browser served it, and any blocker or submission held for approval.
