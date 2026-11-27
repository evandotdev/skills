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
# Treat it as a question if any line of the message ends with "?"
printf '%s\n' "$msg" | grep -q '?[*_`)"]*[[:space:]]*$' || exit 0
payload=$(printf '%s' "$input" | jq -c '{hook_event_name:"Elicitation", session_id, transcript_path, cwd,
  mcp_server_name:"orca-question-hook", message:"Agent asked a question", requested_schema:{}}')
# Let Orca's own Stop event land first, then switch done to waiting, using Orca's script for auth and transport.
( sleep 1; printf '%s' "$payload" | sh "$HOME/.orca/agent-hooks/claude-hook.sh" ) </dev/null >/dev/null 2>&1 &
exit 0
