---
name: add-markdown-for-agents
description: "Makes a site's pages serve Markdown to AI agents from the same URL through content negotiation (`Accept: text/markdown`), with `Vary: Accept`, a `<link rel=\"alternate\" type=\"text/markdown\">` tag, a `Link` header, an `llms.txt` index, `llms-full.txt`, and `sitemap.md`, in any stack. Use when the user invokes the add-markdown-for-agents skill, asks to make pages agent-friendly or LLM-readable, serve Markdown to agents, cut token cost for crawlers, or add llms.txt-style Markdown versions of pages."
---
# Add Markdown for agents

A page's HTML can be 100x the tokens of its Markdown, as HTML includes navigation, scripts, and styles, etc. Serving Markdown from the same URL, chosen by the `Accept` header `text/markdown` makes a website agent friendly without having to maintain new URLs.

## 1. Understand codebase

- use `/how` explorer to find routes and where page content lives (Markdown/MDX files, CMS rich text, templates), any edge layer (Cloudflare, Vercel, nginx), and which routes are content (docs, blog, changelog). 
  - Skip anything behind a login unless the codebase already defines an `AUTH.md` doc for agents.

## 2. Pick the Markdown source

Reuse the page's own content loader and page list (e.g.`getPost(slug)`, `getAllPosts()`, `generateStaticParams`); never duplicate them or the two formats drift.

## 3. Negotiate

- Add one negotiation point per content area (a rewrite or middleware), not checks in each route file. 

- Route a request to the Markdown handler when its `Accept` header contains `text/markdown`. Browsers never send it, so HTML users are unaffected. Use the stack's recipe in [stacks.md](stacks.md). Ask with the question tool whether to add the [Cloudflare specific headers](stacks.md#cloudflare-headers); for a stack not listed, apply the same contract in its middleware or rewrite layer and report to the user.
- Every content response, HTML and Markdown, must carry the [response contract](stacks.md#response-contract). `Vary: Accept` is the one most often missed: without it a CDN caches one format and serves it to both audiences.
- Also serve `<path>.md` for each page, for clients that cannot set headers: append `.md`, or replace an existing extension (`guide.html` → `guide.md`). 
- Do not build `index.md` for the homepage; it is not in the llms.txt spec, so put the homepage content at the top of both `llms.txt` and `llms-full.txt`, this is extremely important as these are the paths agents fetch first.
- Write every link in Markdown output (`.md` routes, `llms.txt`, `llms-full.txt`, `sitemap.md`) as an absolute URL (`https://example.com/docs/page.md`). An agent often reads the Markdown without knowing which origin it came from, so relative links cannot resolve. 
  - Link a heading anchor on the HTML page, not the `.md` (`https://example.com/page#header`, not `https://example.com/page.md#header`): Markdown has no element ids, so a fragment on a `.md` URL has nothing to jump to.

## 4. Discovery

Per [llmstxt.org](https://llmstxt.org/), link each page to its Markdown (`rel="alternate"`) and to the `llms.txt` covering its path (`rel="describedby"`; `/docs/llms.txt` covers `/docs/`).

- Prefer the HTTP `Link` header, set once in the rewrite, middleware, or server config: it needs no page edits and also covers the `.md` responses. `Link: </docs/page.md>; rel="alternate"; type="text/markdown", </docs/llms.txt>; rel="describedby"`
- No header control (static hosting without config): add the same two `<link>` elements to each content page's `<head>`.
- Generate `llms.txt`, at the root or per content area, from the same page list. Format: an H1 with the site name (the only required part), an optional `>` summary, then H2 sections each holding a list of `- [title](https://example.com/path.md): one-line note`. Keep it small enough to fit in context; the detail lives behind the links. Update an existing one rather than replacing it.
- Generate `/llms-full.txt` (non-standard; popularized by Mintlify and others): every page's Markdown concatenated in `llms.txt` order, each under its `# title` and a `Source: https://example.com/path.md` line, so an agent can load the whole site in one fetch.
- Generate `/sitemap.md` (non-standard; Vercel's convention): every page as `- [title](https://example.com/path.md)`, nested by section, with no notes. Unlike `llms.txt` it lists every page, not a curated set.

## 5. Verify

Run against the dev server, then production after deploy:

```bash
curl -sI <url> -H 'Accept: text/markdown'   # Content-Type: text/markdown, Vary includes Accept
curl -s  <url> -H 'Accept: text/markdown' | head -20   # frontmatter, then the page body, no nav
curl -sI <url>                               # still text/html, Vary includes Accept
curl -s  <url>.md | head -5
curl -s  <origin>/llms.txt | head -20       # H1 first, links resolve
curl -sI <origin>/llms-full.txt <origin>/sitemap.md   # 200, text/plain or text/markdown
# relative links and .md#fragment links: must print nothing
for u in <url>.md <origin>/llms.txt <origin>/llms-full.txt <origin>/sitemap.md; do
  curl -s "$u" | grep -nE '\]\((/|\.{1,2}/|[^):]+(\)|#))|\.md#' | sed "s|^|$u: |"
done
```

Compare sizes: `curl -s <url> | wc -c` against the Markdown. Fix any route that returns HTML for the Markdown request or 404s on `.md`. Check the `Link` header on both formats. Then run `/verify-change` for the repo's static checks.

**Reply:** stack and Markdown source chosen, files changed, the routes covered and skipped, the curl results from step 5, and the HTML vs Markdown sizes, table format.