---
name: agentic-metrics
description: Audit a website's readiness for AI agents with is-agentic, ax audit and Lighthouse. Use when the user invokes the agentic-metrics skill or asks for an agent readiness report for a URL or domain.
---

# Agentic metrics

Run these locally against the site's host (e.g. `www.example.com`). Do not change the website.

1. `pnpx is-agentic www.example.com`
2. `pnpx ax audit www.example.com`
3. Install Chrome for Lighthouse, then run it:

```bash
export CHROME_PATH="$(pnpx @puppeteer/browsers install chrome@stable | awk '{print $2}')"
pnpx lighthouse https://www.example.com --output=json --output-path=docs/growth/<host>-<YYYYMMDD>-lighthouse.json --chrome-flags="--headless=new"
```

Save the output of steps 1 and 2 next to it as `<host>-<YYYYMMDD>-is-agentic.txt` and `<host>-<YYYYMMDD>-ax.txt`. If an earlier run exists in `docs/growth/`, compare against it.

**Reply:** Report only findings from the three audits, and the change since the last saved run. Skip the preamble and use tables where helpful.
