---
name: growth-infrastructure
description: Adds product observability to a codebase with PostHog events, PostHog MCP analytics, a feedback prompt and search console registration, then baselines agent readiness. Use when the user runs /growth-infrastructure or asks to set up growth analytics or tracking for a product.
---

# Growth Infrastructure

1. List every user action and outcome in the codebase, for humans and agents.
2. Track each one as a PostHog event. Trigger each action and confirm its event arrives in PostHog.
3. If the product ships an MCP server, add PostHog MCP analytics. Log tool call names to see agent intents and missing capabilities.
4. If the product ships a UI, add a feedback prompt: a toast at the bottom right asking for a 1-5 star rating and a message. Post its answers to a `/feedback` route. Word the prompt for this product.
5. Register the domain in OpenSEO. For Google Search Console, Bing and Brave, run `/submit-webmasters`.
6. Run `/agentic-metrics` for a baseline, apply `/add-markdown-for-agents`, then run `/agentic-metrics` again and compare.

**Reply:** events tracked and verified, MCP analytics added or skipped, feedback prompt added or skipped, registrations, agentic-metrics before and after.
