import json
import re
import shlex
import sys


def deny(reason):
    print(reason, file=sys.stderr)
    sys.exit(2)


def check_agent(args):
    model = args.get("model")
    effort = args.get("reasoning_effort")
    description = args.get("description") or args.get("message") or ""
    if not model or not effort or not description.startswith(f"{model}-{effort}: "):
        deny("Set model and reasoning_effort explicitly and prefix the task message with '<model>-<reasoning_effort>: '. Use fork_turns=none when required.")


def check_shell(command):
    if "worktree" not in command:
        return
    for line in command.splitlines():
        lexer = shlex.shlex(line, posix=True, punctuation_chars=";&|()")
        lexer.whitespace_split = True
        lexer.commenters = ""
        words = []
        try:
            for token in lexer:
                if re.fullmatch(r"[;&|()]+", token):
                    words = []
                    continue
                words.append(token)
                if len(words) >= 2 and words[-2] == "worktree" and token in ("add", "remove"):
                    if re.match(r"^(?:(?:env|command|sudo|\w+=\S+) )*(?:\S*/)?git ", " ".join(words)):
                        deny('Use wtc "<branch>" to create or wtr "<path>" to remove a clean, merged worktree.')
        except ValueError:
            continue


event = json.load(sys.stdin)
args = event["tool_input"]
if event["tool_name"] == "Bash":
    check_shell(args["command"])
else:
    check_agent(args)
