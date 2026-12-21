#!/usr/bin/env bash
# UserPromptSubmit records the starting tree. Stop checks each new revision once.
set -euo pipefail
trap 'exit 2' ERR
cd "$(git rev-parse --show-toplevel)"
session=$(jq -er '.session_id | select(type == "string" and length > 0)' | git hash-object --stdin)
state=$(git rev-parse --git-path "stop-checks/$session")
mkdir -p "$(dirname "$state")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

check_tree() {
  set +m
  # Keep unstaged files and new files visible to the index-based lint checks.
  export GIT_INDEX_FILE="$tmp/index"
  mkdir "$tmp/objects"
  export GIT_ALTERNATE_OBJECT_DIRECTORIES="$(cd "$(git rev-parse --git-path objects)" && pwd)${GIT_ALTERNATE_OBJECT_DIRECTORIES:+:$GIT_ALTERNATE_OBJECT_DIRECTORIES}"
  export GIT_OBJECT_DIRECTORY="$tmp/objects"
  git read-tree HEAD
  git add -A -- scripts skills .claude/settings.json .codex/hooks.json .claude-plugin lefthook.yml run-evals evals
  tree=$(git write-tree)
  if [[ $1 == start ]]; then
    echo "0 $tree" > "$state"
    return 0
  fi
  count=0
  previous=$(git rev-parse HEAD^{tree})
  if [[ -f $state ]]; then read -r count previous < "$state"; fi
  if (( count >= 3 )) || [[ $tree == "$previous" ]]; then return 0; fi
  echo "$((count+1)) $tree" > "$state"
  # Include companion documentation in lint without triggering on docs alone.
  git add -A -- README.md AGENTS.md docs/adr
  (cd scripts/check-skills && go test -short -count=1 ./... && go vet ./...)
  for file in scripts/*.sh skills/*/*.sh run-evals; do bash -n "$file"; done
  ./scripts/check-eval-location.sh
  ./scripts/check-nbsp.sh
  ./scripts/check-skills.sh
}

# Separate process group so the deadline also stops compilers and test children.
set -m
check_tree "$1" >&2 &
worker=$!
(
  set +m
  sleep 27
  echo "Quick checks timed out. Fix the timeout before finishing." >&2
  kill -TERM -- "-$worker" 2>/dev/null || exit 0
  sleep 2
  kill -KILL -- "-$worker" 2>/dev/null || :
) &
timer=$!
result=0
wait "$worker" || result=2
kill -KILL -- "-$worker" 2>/dev/null || :
kill -- "-$timer" 2>/dev/null || :
wait "$timer" 2>/dev/null || :
if (( result )); then echo "Quick checks failed. Fix the errors and retry." >&2; fi
exit "$result"
