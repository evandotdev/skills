# Runtime pass

Use this when the harness has no built-in `/verify`, such as another harness (Cursor, Codex, Pi) or a local model.

## Scope

- Committed range: `git diff @{u}.. --stat`, or `git diff origin/HEAD... --stat` with no upstream.
- Uncommitted: `git diff HEAD --stat`.
- The diff is ground truth. A description that disagrees with it is a finding.

## Where to observe

| Change reaches | Observe by |
| --- | --- |
| CLI or TUI | typing the command and capturing the terminal output |
| Server or API | sending the request and capturing the response |
| GUI | driving it with Playwright or the browser tool and taking a screenshot |
| Library | calling the public export, never `./src/` internals |
| Prompt or agent config | running the agent and capturing what it does |

An internal function is not a place to observe. Follow its caller to a row above. Docs-only, types-only, or tests-only changes: report SKIP with one line why.

## Drive

- Take the shortest path that executes the changed code: run the changed flag, hit the changed route, trigger the changed error.
- Drive through the real interface. If users click, click.
- Never drive a path that deletes, publishes, sends, or writes outside the workspace without a dry run. Report the path you skipped.
- Isolate shared state: a named tmux socket, port `:0`, a `mktemp -d` data dir.

## Probe

After the happy path, try at least one input a user would get wrong, on the same interface: an empty or repeated flag, a malformed body, Ctrl-C mid-run, running it twice. Record each probe even when it holds.

## Capture

Save stdout, response bodies, screenshots, and terminal dumps. Captured output is evidence; memory is not. Put the evidence that matters inline in the report.

## Report

```
## Verification: <what changed>
**Verdict:** PASS | FAIL | BLOCKED | SKIP
**Claim:** <what the diff should do; note any mismatch>
**Method:** <verification skill used or generated; what you launched>
### Steps
1. ✅/❌/⚠️/🔍 <action on the running app> → <observed output>
### Findings
<friction, surprises, probes that held, pre-existing breakage>
```

- PASS: the running app did what the change claims.
- FAIL: it did not, it broke something else, or the claim and diff disagree. Ambiguous output is FAIL with the raw capture.
- BLOCKED: the app never reached a state where the change runs. Say where it stopped.
- SKIP: nothing to run.

No partial pass. 3 of 4 is FAIL.
