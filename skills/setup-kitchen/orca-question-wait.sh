#!/bin/sh
# Stop hook for Claude Code and Codex: if the agent's last message asks the user something, mark the
# Orca pane as waiting so it shows in the Agent Dashboard's "Needs You" column.
# Usage: orca-question-wait.sh [claude|codex] (default claude).
agent=${1:-claude}
orca_hook="$HOME/.orca/agent-hooks/$agent-hook.sh"
[ -n "${ORCA_PANE_KEY:-}${ORCA_AGENT_PANE:-}" ] || exit 0
command -v jq >/dev/null 2>&1 || exit 0
[ -f "$orca_hook" ] || exit 0
input=$(cat)
printf '%s' "$input" | jq -e '.stop_hook_active != true' >/dev/null 2>&1 || exit 0
msg=$(printf '%s' "$input" | jq -r '.last_assistant_message // empty')
# Transcript fallback reads Claude's transcript format only.
if [ -z "$msg" ] && [ "$agent" = claude ]; then
  t=$(printf '%s' "$input" | jq -r '.transcript_path // empty')
  [ -r "$t" ] && msg=$(tail -n 200 "$t" | jq -rs '[.[]|select(.type=="assistant")|.message.content[]?|select(.type=="text")|.text]|last // empty' 2>/dev/null)
fi
# Drop fenced code blocks so a "?" or marker inside code never counts.
prose=$(printf '%s\n' "$msg" | awk '/^[[:space:]]*(```|~~~)/{c=!c; next} !c')
# Card text: strip markdown emphasis, collapse spaces, cut to 100 chars.
clean() { sed -E 's/[*_`]+//g; s/^[[:space:]>#-]+//; s/[[:space:]]+/ /g; s/[[:space:]]+$//' | awk '{ if (length($0) > 100) print substr($0, 1, 99) "…"; else print }'; }
# 1. Explicit marker: the last line starting with "NEEDS_INPUT:" (markdown emphasis allowed); card shows its reason.
marker=$(printf '%s\n' "$prose" | grep -E '^[[:space:]>*_`]*NEEDS_INPUT:' | tail -n 1)
if [ -n "$marker" ]; then
  note=$(printf '%s\n' "$marker" | sed -E 's/^[[:space:]>*_`]*NEEDS_INPUT:[*_`]*//' | clean)
  [ -n "$note" ] || note="Agent is blocked"
# 2. Fallback: any line ending with "?"; card shows the last such line.
else
  q=$(printf '%s\n' "$prose" | grep '?[*_`)"]*[[:space:]]*$' | tail -n 1)
  [ -n "$q" ] && note=$(printf '%s\n' "$q" | clean) && [ -z "$note" ] && note="Agent asked a question"
fi
# Orca shows a Claude pane as waiting on Elicitation; for Codex it only does so on PermissionRequest.
# Either way the event goes only to Orca's dashboard; the agent never sees it.
send() {
  if [ "$agent" = codex ]; then
    payload=$(printf '%s' "$input" | jq -c --arg note "$1" '{hook_event_name:"PermissionRequest", session_id, turn_id, cwd, model,
      tool_name:"AskUserQuestion", tool_input:{question:$note, description:$note}}')
  else
    payload=$(printf '%s' "$input" | jq -c --arg note "$1" '{hook_event_name:"Elicitation", session_id, transcript_path, cwd,
      mcp_server_name:"orca-question-hook", message:$note, requested_schema:{}}')
  fi
  printf '%s' "$payload" | sh "$orca_hook"
}
if [ -n "${note:-}" ]; then
  # Let Orca's own Stop event land first, then switch done to waiting, using Orca's script for auth and transport.
  ( sleep 1; send "$note" ) </dev/null >/dev/null 2>&1 &
  exit 0
fi
# 3. Last resort: ask a small model (Haiku for Claude, gpt-6-luna for Codex) whether the message needs a reply. Runs in the background so Stop isn't delayed.
# The child runs without Orca pane env, so neither this hook nor Orca's hooks fire for it (no recursion).
[ -n "$prose" ] || exit 0
command -v "$agent" >/dev/null 2>&1 || { echo "$agent not installed" >&2; exit 1; }
ask='Below (on stdin) is the final message an AI coding agent sent its user before stopping. Does it ask the user anything, wait on a decision, or say the agent is blocked on the user? Reply with exactly one line: "YES: <the question or blocker, max 100 chars>" or "NO".'
if [ "$agent" = codex ]; then
  set -- codex exec -m gpt-6-luna -c model_reasoning_effort='"high"' -c service_tier='"fast"' \
    -s read-only --ephemeral --skip-git-repo-check --color never "$ask"
else
  set -- claude -p --model claude-haiku-5-5 --effort high --settings '{"fastMode":true}' --tools "" --no-session-persistence "$ask"
fi
(
  verdict=$(printf '%s' "$prose" | tail -c 4000 | env -u ORCA_PANE_KEY -u ORCA_AGENT_PANE \
    timeout 45 "$@" 2>/dev/null | grep -m1 '^YES:')
  [ -n "$verdict" ] || exit 0
  note=$(printf '%s\n' "${verdict#YES:}" | clean)
  send "${note:-Agent needs input}"
) </dev/null >/dev/null 2>&1 &
exit 0
