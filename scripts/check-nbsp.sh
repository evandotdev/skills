#!/usr/bin/env bash
# A non-breaking space (U+00A0) in skills or AGENTS.md makes exact-match edits fail silently.
set -eu
root=$(git rev-parse --show-toplevel)
cd "$root"
hits=$(LC_ALL=C grep -rnIF "$(printf '\xc2\xa0')" skills AGENTS.md README.md || true)
if [ -n "$hits" ]; then
  echo "pre-commit: non-breaking space found. Replace with a normal space:" >&2
  echo "$hits" | cut -c1-120 | sed 's/^/  /' >&2
  exit 1
fi
