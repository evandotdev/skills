#!/usr/bin/env bash
# Enforces the repo layout rules in AGENTS.md.
set -u
cd "$(git rev-parse --show-toplevel)"
status=0
fail() { echo "check-skills: $*" >&2; status=1; }

for d in skills/*/evals; do
  [ -d "$d" ] && fail "$d: eval cases belong in evals/<skill>/ at the repo root"
done

expanded_home=$(grep -rlF '/Users/' skills evals README.md 2>/dev/null)
[ -z "$expanded_home" ] || fail "write home paths as ~, not /Users/<name>, in: $expanded_home"

for dir in skills/*/; do
  name=$(basename "$dir")
  count=$(grep -cF "\"./skills/$name\"" .claude-plugin/marketplace.json)
  [ "$count" -eq 1 ] || fail "skills/$name: listed in $count plugins of .claude-plugin/marketplace.json, want 1"
  grep -qF "(skills/$name/SKILL.md)" README.md || fail "skills/$name: not linked in README.md as skills/$name/SKILL.md"
  fm=$(sed -n '2,/^---$/{s/^name:[[:space:]]*//p;}' "$dir/SKILL.md" 2>/dev/null | head -n 1)
  [ "$fm" = "$name" ] || fail "skills/$name/SKILL.md: frontmatter name '$fm' does not match directory"
  case $name in principle-*|answer) ;; *) grep -q '^\*\*Reply:\*\*' "$dir/SKILL.md" || fail "skills/$name/SKILL.md: missing a final **Reply:** line" ;; esac
done

for r in skills/cook/recipes/*.md; do
  head -n 1 "$r" | grep -q '^# ' || fail "$r: line 1 must be a '# <title>' heading"
  grep -q '^\*\*Reply:\*\*' "$r" || fail "$r: missing a final **Reply:** line"
done

tracked_mdc=$(git ls-files '*.mdc')
[ -z "$tracked_mdc" ] || fail "tracked .mdc files (generate them, do not commit): $tracked_mdc"

exit "$status"
