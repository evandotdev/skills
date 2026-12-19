---
name: submit-webmasters
description: Register a deployed site with search engines, submit sitemaps and verify indexing status.
---
# Submit to search engines

Goal: submit URLs, sitemaps to Google, Bing, and Brave, use authorized accounts if absolutely needed.

If the domain name isn't confirmed, explore the codebase, session transcript. Verify and confirm with the user.

## Google

- Use the [Search Console sitemap API](https://developers.google.com/webmaster-tools/v1/sitemaps/submit) and available via this MCP [https://github.com/AminForou/mcp-gsc](https://github.com/AminForou/mcp-gsc)

## Brave

- [https://search.brave.com/submit-url](https://search.brave.com/submit-url) with no API or way to automate this,  use `/browser` to automate this.
  - No daily limit, so respect this by adding a (1s + 0.1-0.5s jitter) between submissions
- Check registrations and pending submissions first. . For Google,  with encoded property and sitemap parameters. Check the sitemap's processing status after submission.

## Bing Webmaster Tools

- use `/submit-indexnow`

Record each channel, URL, ISO8601 timestamp, receipt, processing errors and observed index coverage in `docs/growth/distribution.jsonl`. Keep submission and confirmed indexing separate.

**Reply:** property, submissions, receipts, index coverage, pending checks and access gaps.