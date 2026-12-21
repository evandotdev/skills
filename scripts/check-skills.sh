#!/usr/bin/env bash
# Enforces the repo layout rules in AGENTS.md on the staged index, so a commit is judged by what it holds.
set -u
cd "$(git rev-parse --show-toplevel)"
verbose=0
[ "${1:-}" = -v ] && verbose=1
status=0
failures=0
failures_before_check=0
fail() { echo "check-skills: $*" >&2; status=1; failures=$((failures + 1)); }
report() {
  if [ "$verbose" -eq 1 ]; then
    if [ "$failures" -eq "$failures_before_check" ]; then echo "ok    $1"; else echo "FAIL  $1 ($((failures - failures_before_check)))"; fi
  fi
  failures_before_check=$failures
}

for d in $(git ls-files 'skills/*/evals/*' | cut -d/ -f1-3 | sort -u); do
  fail "$d: eval cases belong in evals/<skill>/ at the repo root"
done
report "eval cases live in evals/<skill>/"

expanded_home=$(git grep --cached -lF '/Users/' -- skills evals README.md)
[ -z "$expanded_home" ] || fail "write home paths as ~, not /Users/<name>, in: $expanded_home"
report "home paths written as ~"

readme=$(git show :README.md)
plugins=$(git show :.claude-plugin/marketplace.json)
for skill in $(git ls-files 'skills/*/SKILL.md'); do
  name=$(basename "$(dirname "$skill")")
  body=$(git show ":$skill")
  count=$(grep -cF "\"./skills/$name\"" <<<"$plugins")
  [ "$count" -eq 1 ] || fail "skills/$name: listed in $count plugins of .claude-plugin/marketplace.json, want 1"
  grep -qF "(skills/$name/SKILL.md)" <<<"$readme" || fail "skills/$name: not linked in README.md as skills/$name/SKILL.md"
  case $name in principle-*|answer) ;; *) grep -q '^\*\*Reply:\*\*' <<<"$body" || fail "skills/$name/SKILL.md: missing a final **Reply:** line" ;; esac
done
report "skills: one plugin, README link, **Reply:** line ($(git ls-files 'skills/*/SKILL.md' | wc -l | tr -d ' ') skills)"

for r in $(git ls-files 'skills/cook/recipes/*.md'); do
  git show ":$r" | head -n 1 | grep -q '^# ' || fail "$r: line 1 must be a '# <title>' heading"
  git show ":$r" | grep -q '^\*\*Reply:\*\*' || fail "$r: missing a final **Reply:** line"
done
report "recipes: # title heading, **Reply:** line"

orca_owned=$(git grep --cached -lF '.orca/agent-hooks' -- skills/setup-kitchen/claude-settings.json skills/setup-kitchen/codex-hooks.json)
[ -z "$orca_owned" ] || fail "Orca owns its hook entries (docs/adr/0010-orca-owns-its-agent-hooks.md); remove them from: $orca_owned"
report "no Orca hook entries in kitchen templates"

tracked_mdc=$(git ls-files '*.mdc')
[ -z "$tracked_mdc" ] || fail "tracked .mdc files (generate them, do not commit): $tracked_mdc"
report "no tracked .mdc files"

if (cd scripts/check-skills && go run -mod=readonly .); then report "frontmatter, openai.yaml, ADR numbering (Go)"; else status=1; failures=$((failures + 1)); report "frontmatter, openai.yaml, ADR numbering (Go)"; fi
exit "$status"
