---
name: submit-webmasters
description: Register a deployed site with Google, Bing and Brave, submit sitemaps and URLs, and verify indexing status. Use when the user invokes the submit-webmasters skill or asks to submit a site to search engines or check its indexing.
---
# Submit to search engines

Submit URLs and sitemaps to Google, Bing, and Brave. Use APIs first. Drive the user's signed-in browser with `/browser` only for steps with no API (Brave submission, Bing verification).

If the domain isn't confirmed, find it in the codebase or session transcript, then confirm it with the user.

Before submitting, check existing registrations and pending submissions on each channel.

## Google

- Use the [Search Console sitemap API](https://developers.google.com/webmaster-tools/v1/sitemaps/submit) through the [mcp-gsc](https://github.com/AminForou/mcp-gsc) MCP server. If it isn't connected, install it per its README, and ask the user to authorize their Search Console account.
- Submit each sitemap with `submit_sitemap`. Check its processing status with `get_sitemap_details`.
- Check index coverage with `batch_url_inspection` (or `inspect_url_enhanced` for one URL), and `check_indexing_issues` for URLs not indexed.

## Brave

- Submit each URL at https://search.brave.com/submit-url with `/browser`; there is no API.
- Brave publishes no rate limit; wait 1s plus 0.1-0.5s random jitter between submissions.

## Bing Webmaster Tools

- Use `/submit-indexnow`.

**Reply:** property, submissions, receipts, index coverage, pending checks and access gaps.
