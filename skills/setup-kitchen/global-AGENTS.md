# Machine layout (Mac mini)

- `~/repos/` holds all Git repositories and workspaces on this machine.
- Clone new repositories to `~/repos/<repo-name>`.
- Look in `~/repos/` first when you need a project.
- Exception: dotfiles are in `~/.dotfiles` (branch `main`).
- Shared agent skills are in `~/repos/skills`.
- Git worktrees go in `<repo-root>/.worktrees/`, not in a separate folder under `~/repos/`.

# Subagents

- Every subagent or worker you start: begin its description with its full model slug, `<family>-<version>-<effort>` e.g. `haiku-5.5-medium: Find callers`.
- Never let a subagent inherit your model. Set its model and effort explicitly every time.

# Blocked turns (Orca)

- When you end a turn blocked on the user (missing credential, decision, access, failing step you can't get past) and the message doesn't end with a question, put a final line `NEEDS_INPUT: <one-line reason>`. Orca's Stop hook uses it to put the pane in "Needs You".
