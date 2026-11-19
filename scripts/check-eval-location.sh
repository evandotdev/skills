#!/usr/bin/env bash
# Eval cases live only in evals/<skill>/ at the repo root (docs/adr/0002-runtime-only-skill-folders.md).
set -eu
root=$(git rev-parse --show-toplevel)
bad=$(cd "$root" && { find skills -mindepth 2 -maxdepth 2 -type d -name evals; git diff --cached --name-only --diff-filter=ACMR | grep -E '^skills/[^/]+/evals/' | cut -d/ -f1-3; } | sort -u)
if [ -n "$bad" ]; then
  echo "pre-commit: evals/ must exist only at the repo root. Found:" >&2
  echo "$bad" | sed 's/^/  /' >&2
  echo "Move cases to evals/<skill>/, or wait for ./run-evals to finish." >&2
  exit 1
fi
