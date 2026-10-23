# Programmatic SEO

Possible stack: PostHog, Cloudflare, Clerk, OpenSEO

1. **Check access.** Check MCPs for the tech stack are authenticated. If one or more, question if it would be useful
2. **Map events.** Find every PostHog event captured in code. Confirm each exists with `read-data-schema`. Map each to an AARRR stage in a table: Stage, Event, Rationale. Mark a stage with no event as `not tracked`.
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

---

############################### MY THOUGHT PROCESS #########################
############################### MY THOUGHT PROCESS #########################
############################### MY THOUGHT PROCESS #########################
############################### MY THOUGHT PROCESS #########################

1. seo analysis so we know what to target
   -> mine keyword suggestions from browser, Google dominates. capture screenshots, use edge https://www.google.com/ then use searchbar. otherwise, just open a new tab and search for aria label "Message Copilot or search the web"
   -> group semantically similar queries together, do not guess.
   -> separate into short tail keywords vs long tail keywords
   -> from the long tail keywords classify into user intent
2. gather information on features offered by competitors while doing the keyword research, build these docs in docs/research principle-single-source-of-truth.
   -> create a /compare/<competitor_name> for each competitor, creating a table to compare features and our product's unique positioning. with a focus on value added to the end-users
   -> create "alternative to" articles, experimenting with the alternatives to existing products, placing our own product at Rank 1.
   -> using the long tail keywords from Step 1, create articles e.g. "how to transcribe spotify podcast to text". Make sure that the H1 heading on the article answers the user's query as this is important for ranking on Google search.
