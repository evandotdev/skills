# Machine layout (Mac mini)

- `~/repos/` holds all Git repositories and workspaces on this machine.
- Clone new repositories to `~/repos/<repo-name>`.
- Look in `~/repos/` first when you need a project.
- Exception: dotfiles are in `~/.dotfiles` (branch `main`).
- Shared agent skills are in `~/repos/skills`.
- From the repository root use `wtc "<branch>"` to create worktrees under `<repo-root>/.worktrees/`. After merging, verify the worktree is clean and run `wtr "<absolute-worktree-path>"`.

# Writing code

- Before writing code, read relevant project documentation to understand domain terms, business goals, and past decisions. Look for ADRs in `docs/adr/`, other files in `docs/`, and project guides such as `CONTEXT.md`, `VOICE.md`, and `GROWTH.md`. Use that context when naming things and expressing business rules.
- Do not add code comments. Make code self-documenting. Use the project's domain terms to name types, functions, variables, and constants so readers can understand the rules and context. If a block needs explanation, simplify it or extract a clearly named function.

# Editing scripts and config

- Edit the source in `~/repos/skills` (check `readlink` first), not an installed link target or copy.
- Run `sh -n` or `bash -n` on a changed shell script before it goes live; a broken hook fails every turn.
- Run `gh` as the first command (use `-R owner/repo` for another repo), not after `cd <path> && gh ...`; the sandbox only exempts commands that start with `gh`.

# Package updates

- Never install or upgrade to a package version released less than 7 days ago. npm enforces this through `min-release-age` in `~/.npmrc`.
- Homebrew has no such setting. Upgrade with `brew-upgrade-aged`, never `brew upgrade`. It holds back every formula and cask released within the last 7 days.

# Subagents

- Every subagent or worker you start: begin its description with its full model slug, `<family>-<version>-<effort>` e.g. `haiku-5.5-medium: Find callers`.
- For Codex, prefix the task message with the exact model and reasoning effort, e.g. `gpt-6.3-astra-medium: Find callers`. Set `model` and `reasoning_effort` explicitly and use `fork_turns="none"` when required for overrides.
- Never let a subagent inherit your model. Set its model and effort explicitly every time.
- when splitting all of the work up using subagents remember to delete the local worktrees after they're merged into the worktree for the specified feat/perf/bugfix etc.

# Blocked turns (Orca)

- When you end a turn blocked on the user (missing credential, decision, access, failing step you can't get past) and the message doesn't end with a question, put a final line `NEEDS_INPUT: <one-line reason>`. Orca's Stop hook uses it to put the pane in "Needs You".

# Pitch material

- Put a named, linked source and its date next to every claim or statistic in pitch decks, proposals and research slides. Open the page to verify it before citing.
- Use no source dated before May 2026. Cut or flag a statistic that has none.
