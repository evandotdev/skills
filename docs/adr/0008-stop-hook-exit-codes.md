# The Stop hook translates check failures to exit code 2

Lefthook treats any nonzero exit code as a failure, while Codex and Claude Code use exit code `2` to block completion and return errors to the agent. The [Stop hook](../../scripts/stop-checks.sh) translates failures and timeouts into that signal so individual checks keep their native exit codes.

## Status

accepted

## Considered Options

- Return `2` from every check. This would duplicate the rule across scripts and still leave the hook responsible for external commands such as `go test` and `go vet` and for the shared timeout.

## Consequences

- The hook sends diagnostics to stderr and exits with `2` on failure or timeout. Passed and skipped checks both return `0`.
- Developers and pre-commit hooks can run the same checks directly and receive each tool’s original exit status.
