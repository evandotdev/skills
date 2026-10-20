---
name: submit-indexnow
description: Submits added, changed, redirected, or removed URLs to IndexNow, hosts and checks the key file, then confirms receipt in Bing Webmaster Tools. Use when the user runs /submit-indexnow or asks to ping IndexNow or Bing about URL changes.
disable-model-invocation: true
---

# Submit IndexNow

Submit URLs that were added, changed, redirected, or removed. If URLs exist in the repo, but have not been submitted at all, prioritise those entries.

IndexNow submission guide via API [reference.md](reference.md).

## Steps

1. **Collect.** Get the host (e.g. `www.example.com`) and the absolute URL list from the user or the repo. Every URL must belong to that host. Do not guess.
2. **Key.** Find an existing IndexNow key (`INDEXNOW_KEY`, or a `public/<key>.txt` / root `<key>.txt` whose contents equal the filename). If none exists, ask the user for one and direct them to the Bing Webmaster tools dashboard at https://www.bing.com/webmasters/indexnow
3. **Host the key.** Prefer Option 1: a UTF-8 file at `https://<host>/<key>.txt` whose only contents are the key. In the repo, put it where the site serves `/<key>.txt` (usually `public/<key>.txt`). Option 2: another path on the same host; then pass that URL as `keyLocation`. GET the key URL and require the body to be exactly the key. If it is not live, stop and tell the user to deploy it.
4. **Submit.** POST JSON as per [reference.md](reference.md).
5. **Read the response.** `200` = submitted. `403` = key file missing or key not in the file; fix hosting and retry. `422` = URL host or key schema mismatch. `400` = bad JSON. `429` = stop and wait. Do not retry `400` or `422` with the same body.
6. **Verify.** Open Bing Webmaster Tools in an authenticated browser and confirm the URLs were received. If the user is not logged in, stop and ask them to log in.

**Reply:** host, key location, URL count, HTTP status, Bing verification result.
