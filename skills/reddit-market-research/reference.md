# Reddit reference

Read this when building Reddit URLs or spawning a subagent.

## Reddit URLs

Prefer `old.reddit.com` when the page loads; fall back to `www.reddit.com`.

Subreddit discovery:

```text
https://old.reddit.com/search?q=<topic>&type=sr
https://www.reddit.com/search/?q=<topic>&type=sr
```

In-subreddit search (sort by comments, last year):

```text
https://old.reddit.com/r/<sub>/search?q=<query>&restrict_sr=1&sort=comments&t=year
```

Useful query fragments to combine with the topic: `alternative`, `vs`, `pricing`, `expensive`, `switched from`, `hate`, `looking for`, `recommend`.

Thread and comment permalinks look like:

```text
https://www.reddit.com/r/<sub>/comments/<id>/<slug>/
https://www.reddit.com/r/<sub>/comments/<id>/<slug>/comment/<comment_id>/
```

Always store the `www.reddit.com` permalink in the table, even if you browsed `old.reddit.com`.

## Session check

A logged-in session usually shows the user menu / avatar and does not force `/login`. A logged-out session shows Log In / Sign Up and often truncates comments.

Related communities: subreddit sidebar, "Also visit", wiki, and comments that name other `r/` communities.

## Subagent prompt

Fill in `{topic}` and `{subreddit}`. Send the result as the subagent prompt.

```text
Topic: {topic}
Subreddit: r/{subreddit}
Read-only. Do not post, vote, comment, or message.

Use the authenticated browser already chosen by the parent. Confirm Reddit is logged in.

1. Search inside r/{subreddit} for the topic and adjacent jobs-to-be-done.
2. Open 4-8 high-signal threads (pain, alternatives, pricing, "what do you use").
3. Extract evidence from posts and comments only.

Return markdown tables using this exact header:

Pain point | product used | pros | cons | pricing model | link to comment

Rules:
- One row per distinct evidence item.
- `product used` is a named product, or `none named`.
- `pricing model` is only what the thread states (subscription, one-time, freemium, usage, free, not stated).
- `link to comment` must be a permalink to that comment (or the post if the body is the evidence).
- Skip ads, automod, and off-topic threads.
- If the subreddit is empty, private, or blocked, return that status and zero rows.
```
