#!/bin/sh
# PreToolUse hook for Claude Code's Agent tool: blocks a subagent whose model or effort is unset or whose description lacks the model slug prefix.
input=$(cat)
command -v jq >/dev/null 2>&1 || exit 0
printf '%s' "$input" | jq -e '.tool_input | (.model // "") != "" and (.effort // "") != "" and (.description // "" | test("^[a-z]+-[0-9]+(\\.[0-9]+)?-(low|medium|high|xhigh|max): "))' >/dev/null 2>&1 && exit 0
echo 'Set model and effort explicitly and start the description with the model slug, e.g. "haiku-5.5-medium: Find callers".' >&2
exit 2
