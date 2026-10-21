---
name: reddit-market-research
description: >-
  Browse Reddit with an authenticated Cursor browser, Claude in Chrome, or Codex Chrome-connected
  browser to collect market research. Identifies relevant and adjacent
  subreddits, then launches parallel subagents to extract pain points, products
  used, pros/cons, and pricing models from posts and comments. Use when the
  user asks for Reddit market research, competitor research on Reddit,
  subreddit pain-point analysis, VOC from Reddit, or invokes
  /reddit-market-research.
---

# Reddit Market Research

Collect primary user evidence from Reddit for the topic in the user message. Stop and ask if the topic is missing.

This skill is read-only. Do not post, comment, vote, message, subscribe, or change Reddit account state.

## Browser

Use an authenticated browser. Do not use WebFetch, curl, or anonymous HTTP.

1. Prefer Codex Chrome connected to the user's Chrome profile (logged-in Reddit session).
2. Else use Claude in Chrome (`mcp__claude-in-chrome__*`), which drives the user's Chrome profile.
3. Else use Cursor's browser MCP (`cursor-ide-browser`).
4. If neither is available, stop and tell the user which browser to connect.

Open Reddit and confirm the session is logged in. If you see a login wall, CAPTCHA, block page, or empty gated feed, stop and ask the user to log in. Browser steps: [reference.md](reference.md).

## Workflow

1. **Identify subreddits.** Find on-topic and adjacent communities (competitor products, jobs-to-be-done, alternatives, sidebar related communities). Prefer active, on-topic communities. List each and why it is in scope before launching subagents.
2. **Parallel subagents.** Spawn one `generalPurpose` subagent per subreddit in one message, `readonly: true`. Set `model` and `effort` from the `reddit-market-research` entry in `~/.cursor/rules/kitchen-models.mdc`, as its header says. Build each prompt from [reference.md](reference.md). If subagents cannot use a browser, the parent opens one tab per subreddit and collects in parallel.
3. **Collect.** Search first (`restrict_sr=1`), then open the highest-signal threads. Cover 15 threads or ~20 evidence rows, whichever comes first. Prefer comments with concrete product names. Record only what the thread states. Write `not stated` when pricing is absent. Each row cites a comment permalink, or the post permalink if the evidence is the post body.
4. **Merge.** One markdown table per subreddit with this header: Pain point | product used | pros | cons | pricing model | link to comment. Then a short synthesis: recurring pain points, product clusters, pricing patterns, and gaps.

If four browser actions fail with no new evidence, stop that path and report the blocker. Do not invent products, prices, or quotes.
