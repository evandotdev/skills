---
name: reddit-market-research
description: >-
  Browse Reddit with the user's authenticated Chrome through /browser to
  collect market research. Identifies relevant and adjacent
  subreddits, then launches parallel subagents to extract pain points, products
  used, pros/cons, and pricing models from posts and comments. Use when the
  user asks for Reddit market research, competitor research on Reddit,
  subreddit pain-point analysis, VOC from Reddit, or invokes
  /reddit-market-research.
---

# Reddit Market Research

Collect primary user evidence from Reddit for the topic in the user message. Stop and ask if the topic is missing.

Read-only. Do not post, comment, vote, message, subscribe, or change Reddit account state.

## Browser

Use [/browser](../browser/SKILL.md). Do not use WebFetch, curl, or anonymous HTTP.

Open Reddit and confirm the session is logged in. If you see a login wall, CAPTCHA, block page, or empty gated feed, stop and ask the user to log in.

## Workflow

1. **Identify subreddits.** Find on-topic and adjacent communities (competitor products, jobs-to-be-done, alternatives, sidebar related communities). Prefer active, on-topic communities. List each and why it is in scope before launching subagents.
2. **Parallel subagents.** Spawn one read-only subagent per subreddit in one message, per [delegate.md](../cook/delegate.md) (Cursor: `generalPurpose`, `readonly: true`). Model: the `reddit-market-research` entry of `~/.cursor/rules/kitchen-models.mdc`. Build each prompt from [reference.md](reference.md). If subagents cannot use a browser, the parent runs one `/browser` task per subreddit.
3. **Collect.** Search first (`restrict_sr=1`), then open the highest-signal threads. Cover 4-8 threads. Prefer comments with concrete product names. Record only what the thread states. Write `not stated` when pricing is absent. Each row cites a comment permalink, or the post permalink if the evidence is the post body.
4. **Merge.** One markdown table per subreddit with this header: Pain point | product used | pros | cons | pricing model | link to comment. Then a short synthesis: recurring pain points, product clusters, pricing patterns, and gaps.

Do not invent products, prices, or quotes.

**Reply:** subreddits in scope and why, one table per subreddit, the synthesis.
