---
name: agentic-metrics
description: Audit a website's readiness for AI agents with is-agentic, ax audit and Lighthouse. Use for /agentic-metrics or a read-only agent readiness report for a URL or domain.
---

For a given website/domain, run these locally:

1. `pnpx is-agentic www.website.com`
2. `pnpx ax audit website.com`
3. pnpx lighthouse https://www.example.com --output=json --output-path=./example-yyyymmdd.json --chrome-flags="--headless=new"

for step 3. make sure to have a chrome driver first, capture it in a CHROME_PATH env var like below:

export CHROME\_PATH="$(npx @puppeteer/browsers install chrome@stable | awk '{print $2}')"

Do not change the website.

**Reply:** Report only findings from the three audits. Skip the preamble and use tables where helpful.
