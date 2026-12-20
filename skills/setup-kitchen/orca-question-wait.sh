#!/bin/sh
# Stop hook: if Claude's last message asks the user something, mark the Orca pane as waiting
# so it shows in the Agent Dashboard's "Needs You" column. Relies on Orca's Elicitation handling.
[ -n "${ORCA_PANE_KEY:-}${ORCA_AGENT_PANE:-}" ] || exit 0
command -v jq >/dev/null 2>&1 || exit 0
[ -f "$HOME/.orca/agent-hooks/claude-hook.sh" ] || exit 0
input=$(cat)
printf '%s' "$input" | jq -e '.stop_hook_active != true' >/dev/null 2>&1 || exit 0
msg=$(printf '%s' "$input" | jq -r '.last_assistant_message // empty')
if [ -z "$msg" ]; then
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
send() {
  payload=$(printf '%s' "$input" | jq -c --arg note "$1" '{hook_event_name:"Elicitation", session_id, transcript_path, cwd,
    mcp_server_name:"orca-question-hook", message:$note, requested_schema:{}}')
  printf '%s' "$payload" | sh "$HOME/.orca/agent-hooks/claude-hook.sh"
}
if [ -n "${note:-}" ]; then
  # Let Orca's own Stop event land first, then switch done to waiting, using Orca's script for auth and transport.
  ( sleep 1; send "$note" ) </dev/null >/dev/null 2>&1 &
  exit 0
fi
# 3. Last resort: ask Haiku whether the message needs a reply. Runs in the background so Stop isn't delayed.
# The child runs without Orca pane env, so neither this hook nor Orca's hooks fire for it (no recursion).
[ -n "$prose" ] || exit 0
command -v claude >/dev/null 2>&1 || { echo "claude not installed" >&2; exit 1; }
(
  verdict=$(printf '%s' "$prose" | tail -c 4000 | env -u ORCA_PANE_KEY -u ORCA_AGENT_PANE \
    timeout 45 claude -p --model claude-haiku-5-5 --effort high --settings '{"fastMode":true}' --tools "" --no-session-persistence \
    'Below (on stdin) is the final message an AI coding agent sent its user before stopping. Does it ask the user anything, wait on a decision, or say the agent is blocked on the user? Reply with exactly one line: "YES: <the question or blocker, max 100 chars>" or "NO".' 2>/dev/null | grep -m1 '^YES:')
  [ -n "$verdict" ] || exit 0
  note=$(printf '%s\n' "${verdict#YES:}" | clean)
  send "${note:-Agent needs input}"
) </dev/null >/dev/null 2>&1 &
exit 0
