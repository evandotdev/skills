# Stacks

## Response contract

Markdown response:

- `Content-Type: text/markdown; charset=utf-8`
- `Vary: Accept` (append to any existing `Vary`)
- Same `Cache-Control` and security headers as the HTML response.
- Body: YAML frontmatter (`title`, `description`, `image` from the same metadata the HTML page renders, e.g. Next.js `generateMetadata`, falling back to `og:` tags; empty fields omitted), then the content. Keep JSON-LD as a fenced `json` block at the end if the page has it.

HTML response: add `Vary: Accept`.

Unknown path: 404 in both formats.

## Next.js (App Router)

`next.config.ts`, in `beforeFiles` so it runs before page matching:

```ts
async rewrites() {
  return {
    beforeFiles: [
      { source: '/blog/:slug*', has: [{ type: 'header', key: 'accept', value: '(.*)text/markdown(.*)' }], destination: '/blog/md/:slug*' },
      { source: '/blog/:slug*.md', destination: '/blog/md/:slug*' },
    ],
  }
}
```

`app/blog/md/[[...slug]]/route.ts` returns the Markdown with the contract headers and calls `notFound()` when no post matches. Add `Vary: Accept` to HTML via `headers()` in `next.config.ts`. `llms.txt`, `llms-full.txt`, `sitemap.md`: one `app/<file>/route.ts` each, sharing the page loader, with `export const dynamic = 'force-static'`.

## Middleware frameworks (e.g. Express, Hono, Astro)

One middleware before the page routes: if `req.headers.accept` includes `text/markdown` or the path ends in `.md`, strip `.md`, look up the page's Markdown, respond with the contract; else set `Vary: Accept` and continue. Static site generators with no server: emit `<path>.md` files at build and use the edge recipe below for negotiation.

## Edge

- **Cloudflare Worker:** in `fetch`, branch on `request.headers.get('accept')`; fetch the `.md` asset or origin path and return it with the contract headers.
- **Vercel / Netlify static:** `vercel.json` `rewrites` with a `has` header match on `accept`, or Netlify Edge Function; plus a `headers` rule adding `Vary: Accept`.
- **nginx:** `map $http_accept $md_suffix { ~text/markdown .md; default ""; }`, `try_files $uri$md_suffix $uri $uri/ =404;`, `add_header Vary Accept always;`, `types { text/markdown md; }`.

## Cloudflare headers

Cloudflare's Markdown for Agents sends these; other agents ignore them. Add only if the user opts in.

- `x-markdown-tokens: <bytes / 4, rounded down>`, so agents can size context before reading.
- `Content-Signal: ai-train=<yes|no>, search=yes, ai-input=yes`. Ask the user for `ai-train`; it is a policy choice.
