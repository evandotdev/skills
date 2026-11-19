# Programmatic SEO

Proposed stack: PostHog, Cloudflare, Clerk, OpenSEO

- Prefer OpenSEO self-hosted on Cloudflare, but ask the user. Read the existing codebase to figure out what is being used to capture events to see where users are dropping off, see website traffic, track SEO/GEO rankings, check agent friendliness (https://ora.ai/score/<website without protocol>, or https://is-agentic.com/scan/<website without protocol>)

1. **Check access.** Discover the stack used and check access to logs/mcp to read data/call APIs.
2. **Map events.** Find every PostHog event captured in code. If no events are defined, go through every single feature by tracing

Confirm each exists with `read-data-schema`. Map each to an AARRR stage in a table: Stage, Event, Rationale. Mark a stage with no event as `not tracked`.

- Acquisition: the user lands (`$pageview`) and signs up (`$identify`).
- Activation: the user first gets core value (e.g. `transcript_created`).
- Retention: the user returns and repeats the core action.
- Revenue: a confirmed payment event (Stripe or Clerk billing). Do not guess from a usage event.
- Referral: a share or invite event.

3. **Find traffic sources.** Use PostHog and Cloudflare for referrers and channels, and OpenSEO for search queries and rankings. Ask before an OpenSEO batch over 2,000 credits.
4. **Rank pages.** List the most visited URLs, sorted by page views descending, with bounce rate and conversion to signup. Flag top pages outside the product's core features.
5. **Build the funnel.** Run `metric-list` first and use an approved metric if one matches. Otherwise use `query-funnel` across the mapped stages. Report the conversion and drop-off at each step.
6. **Recommend.** Name the largest drop-off and the specific tool calls or tracking events that would explain it. Propose SEO work (landing copy, blog posts, docs) tied to the search queries from step 3.

**Reply:** stage-to-event map, top traffic sources, top pages table, funnel drop-off per stage, untracked stages, prioritized recommendations.
