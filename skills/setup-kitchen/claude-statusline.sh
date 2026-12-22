#!/bin/bash
input=$(cat)
j() { echo "$input" | jq -r "$1 // empty"; }

slug=$(j '.model.id' | sed -E 's/^claude-//; s/\[.*\]$//')
[ -z "$slug" ] && slug=$(j '.model.display_name')
effort=$(j '.effort.level')
fast=$(j '.fast_mode')
[ "$fast" = "true" ] && fast=on || fast=off
dir=$(j '.workspace.current_dir // .cwd')
ctx=$(j '.context_window.used_percentage')
five=$(j '.rate_limits.five_hour.used_percentage')
week=$(j '.rate_limits.seven_day.used_percentage')

white=$'\e[1;97m' reset=$'\e[0m'
five_pct=$(printf '%.0f' "${five:-0}")
if [ "$five_pct" -ge 80 ]; then five_color=$'\e[1;31m'
elif [ "$five_pct" -ge 40 ]; then five_color=$'\e[1;38;5;208m'
else five_color=$'\e[1;32m'; fi

out="$slug"
[ -n "$effort" ] && out="$out-$effort"
out="$white$out$reset"
out="$out | ctx:$(printf '%.0f' "${ctx:-0}")%"
# Time left until a resets_at epoch, as its two largest units.
left() {
  [ -z "$1" ] && return
  local s=$(( ${1%.*} - $(date +%s) )); [ "$s" -lt 0 ] && s=0
  local d=$((s / 86400)) h=$((s % 86400 / 3600)) m=$((s % 3600 / 60))
  if [ "$d" -gt 0 ]; then echo "${d}d${h}h"
  elif [ "$h" -gt 0 ]; then echo "${h}h${m}m"
  else echo "${m}m"; fi
}
five_left=$(left "$(j '.rate_limits.five_hour.resets_at')")
week_left=$(left "$(j '.rate_limits.seven_day.resets_at')")
resets="$five_left${five_left:+${week_left:+/}}$week_left"
usage="${five_color}5h:$five_pct%$reset 7d:$(printf '%.0f' "${week:-0}")%${resets:+ (in $resets)}"

# refreshInterval reruns this often; `claude mcp list` takes seconds, so cache it 60s and refresh in the
# background, showing the stale value meanwhile. mkdir is the lock; mv swaps in a complete file.
mcp_cache="${TMPDIR:-/tmp}/statusline-mcp"
if [ -z "$(find "$mcp_cache" -mmin -1 2>/dev/null)" ] && mkdir "$mcp_cache.lock" 2>/dev/null; then
  (
    claude mcp list 2>/dev/null | awk -F' - ' '/ - / && $NF !~ /Disabled/{
      if ($NF ~ /Connected/) ok++; else bad++
    } END { if (ok + bad) printf "✔%dmcps err:%d", ok, bad }' >"$mcp_cache.$$" &&
      mv "$mcp_cache.$$" "$mcp_cache"
    rmdir "$mcp_cache.lock"
  ) </dev/null >/dev/null 2>&1 &
fi
# A lock left by a killed refresh would block refreshes forever; clear it after 2 minutes.
find "$mcp_cache.lock" -maxdepth 0 -mmin +2 -exec rmdir {} \; 2>/dev/null
mcp=$(cat "$mcp_cache" 2>/dev/null)
# Status JSON has no MCP token count. Prefer the last /context output saved in the transcript;
# else estimate from MCP instructions and tool names (~4 chars/token).
transcript=$(j '.transcript_path')
size=$(j '.context_window.context_window_size')
exact=$([ -f "$transcript" ] && grep -oE '\| MCP (tools|server instructions) \| [^|]* \| [0-9.]+% \|' "$transcript" |
  tail -2 | awk -F'|' '{gsub(/[ %]/, "", $4); s += $4} END { if (NR) printf "%.0f", s }')
if [ -n "$mcp" ] && [ -n "$exact" ]; then
  mcp="${mcp/mcps/mcps (ctx:$exact%)}"
elif [ -n "$mcp" ] && [ -f "$transcript" ] && [ -n "$size" ]; then
  chars=$( { grep '"mcp_instructions_delta"' "$transcript" | tail -1 | jq -r '.attachment.addedBlocks[]?'
    grep '"deferred_tools_delta"' "$transcript" | tail -1 | jq -r '.attachment.addedNames[]? | select(startswith("mcp__"))'; } 2>/dev/null | wc -c)
  mcp="${mcp/mcps/mcps (ctx:$(( (chars / 4 * 100 + size / 2) / size ))%)}"
fi
[ -n "$mcp" ] && out="$out | $mcp"

tilde='~'
path="${dir/#"$HOME"/$tilde}"
line2="$path"
if git -C "$dir" --no-optional-locks rev-parse --git-dir >/dev/null 2>&1; then
  counts=$(git -C "$dir" --no-optional-locks rev-list --left-right --count '@{u}...HEAD' 2>/dev/null)
  behind=0 ahead=0
  if [ -n "$counts" ]; then
    behind=${counts%%[[:space:]]*}
    ahead=${counts##*[[:space:]]}
  fi
  line2="$line2 +$ahead -$behind"
  gd=$(git -C "$dir" rev-parse --absolute-git-dir 2>/dev/null)
  gc=$(git -C "$dir" rev-parse --path-format=absolute --git-common-dir 2>/dev/null)
  branch=$(git -C "$dir" --no-optional-locks branch --show-current 2>/dev/null)
  if [ -n "$gd" ] && [ "$gd" != "$gc" ]; then
    pre="${path%%/.worktrees/*}"
    short="$(sed -E 's#/(\.?[^/]{1,3})[^/]*#/\1#g' <<<"$pre")${path#"$pre"}"
    line2="${line2/#"$path"/$short}"
    branch=${branch:-$(basename "$gd")}
  fi
  branch=${branch:-$(git -C "$dir" --no-optional-locks rev-parse --short HEAD 2>/dev/null)}
  [ -n "$branch" ] && line2="$white$branch$reset $line2"
fi
line3="fast: $fast"
email=$(jq -r '.oauthAccount.emailAddress // empty' "${CLAUDE_CONFIG_DIR:-$HOME}/.claude.json" 2>/dev/null)
if [ -n "$email" ]; then
  user=${email%@*}
  line3="${user:0:1}***${user: -1}@${email#*@} | $line3"
fi
line2="$line2
$line3"

# Running subagents: meta.json holds model/effort; skip transcripts idle >1 min (killed agents never set finished).
transcript=$(j '.transcript_path')
subdir="${transcript%.jsonl}/subagents"
if [ -n "$transcript" ] && [ -d "$subdir" ]; then
  agents=$(find "$subdir" -name 'agent-*.jsonl' -mmin -1 2>/dev/null | sed 's/\.jsonl$/.meta.json/' |
    xargs jq -rs 'map(select(.finished | not)) | group_by([.agentType, .model, .effort])
      | map("\(.[0].agentType)·\(.[0].model // "inherit")/\(.[0].effort // "-") ×\(length)") | join("  ")' 2>/dev/null)
  [ -n "$agents" ] && line2="$line2
⎇ $agents"
fi

printf '%s\n%s\n%s' "$out" "$usage" "$line2"
