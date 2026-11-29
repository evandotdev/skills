#!/usr/bin/env bash
# check-skills.sh must judge the staged commit, not the working tree.
set -u
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
root=$(git rev-parse --show-toplevel)
git clone -q "$root" "$tmp/repo" && cd "$tmp/repo"
cp "$root/scripts/check-skills.sh" scripts/
fails=0
skill() { mkdir -p "skills/$1"; printf -- '---\nname: %s\ndescription: t\n---\n\n**Reply:** t\n' "$1" > "skills/$1/SKILL.md"; }

skill untracked-x
./scripts/check-skills.sh 2>/dev/null || { echo "FAIL: untracked skill folder broke the check"; fails=1; }
rm -rf skills/untracked-x

skill staged-x; git add skills/staged-x
echo "[x](skills/staged-x/SKILL.md)" >> README.md
sed -i.bak 's|"./skills/answer",|"./skills/answer",\n        "./skills/staged-x",|' .claude-plugin/marketplace.json
./scripts/check-skills.sh 2>/dev/null && { echo "FAIL: staged skill whose README and plugin rows are unstaged passed"; fails=1; }

[ "$fails" -eq 0 ] && echo "ok"
exit "$fails"
