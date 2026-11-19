---
name: seo-competitive-analysis
description: >-
  Audit a product's current SEO, compare it with the competitors ranking for
  its target queries, research keywords, name the gaps the product is losing
  on, and recommend an N-phase plan. Use when the user asks why a site is
  losing a query, for an SEO or competitive analysis, keyword research, or
  runs /seo-competitive-analysis.
---

# SEO Competitive Analysis

Inputs: product URL, target query, competitor URLs (else take page-1 results for the query), N phases (default 4). Ask if the product URL or query is missing.

Read-only. Do not edit code until the user approves a phase.

## Steps

1. **Fetch every page.** Use the fetch tool, or [/browser](../browser/SKILL.md) for pages that need a session or block fetching. Product homepage, product landing pages for the query, and each competitor page. If the product repo is local, read its landing-page content and footer too.
2. **Audit the product.** Per page: title, H1, meta description, exact-query match, tool above the fold, CTA, structured data, internal links, and copy that leads with limits or disclaimers.
3. **Research keywords.** List head, long-tail, format (SRT, TXT), language, use-case, comparison, and developer (API, MCP) queries. Mark each query with the page that should own it, or `no page`.
4. **Compare.** Fill one table per dimension, product vs each competitor: search intent match, dedicated page vs homepage, pricing and free tier, login friction, features, distribution (extensions, programmatic page networks, parent-brand authority, API/MCP).
5. **Find gaps.** Name each gap and its cause. Also list unmarketed product strengths.
6. **Plan N phases.** Each phase: goal, pages or files, concrete changes, keywords owned. Order phases by dependency, e.g. pricing or product changes before the copy that describes them.

## Rules

- State which data you lacked (rank, backlinks, traffic). Mark conclusions drawn from page content alone as inferred.
- Programmatic pages need real per-page content and example output. Do not swap one name into a template; Google treats that as scaled content abuse.
- Push back where the user's plan conflicts with search intent (e.g. paywalling what the query expects free). The user decides.
- For traffic and funnel data, run the `programmatic-seo` cook recipe. Do not repeat it here.

**Reply:** why the product is losing (one line per gap), comparison tables, keyword-to-page map, unmarketed strengths, N-phase plan, data gaps.
