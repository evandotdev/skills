# Skill folders hold only runtime files

`npx skills add -g .` copies each `skills/<name>/` folder whole into `~/.agents/skills/`, so anything in it lands on every agent's machine. `skills/<name>/` holds only what an agent loads when the skill runs: `SKILL.md` and the files it links. Eval cases, eval reports, skill-creator workspaces, and dev notes live outside `skills/`; eval cases go in `evals/<name>/<case>/` at the repo root.

## Status

accepted

## Considered Options

- Evals inside the skill folder plus an install ignore file — rejected; no verified ignore support in `npx skills`, and any copy-based install still ships them.
- Separate evals repo — rejected; cases drift from the skill commit they test.
- Run `claude plugin eval . --eval-dir evals/<name>` from the repo root — rejected; the root as plugin target may load every repo skill into the with-skill arm. The CLI rejects `--eval-dir` paths with `..`, so `./run-evals` moves cases into the skill folder for the run and back after.

## Consequences

- Placement per path:

  | Path | Installed | Loaded by agent |
  | --- | --- | --- |
  | `skills/<name>/SKILL.md` + linked files | yes | yes |
  | `skills/<name>/` unlinked files | yes | no: delete or move out |
  | `evals/<name>/<case>/` | no | no |
  | `evals/<name>/results/` | no (git-ignored) | no |
  | `<name>-workspace/` (skill-creator) | no: keep outside `skills/` | no |

- `/create-skill-eval` and `/maintain-skill-eval` read and write `evals/<name>/`; [EVAL-FORMAT.md](../../skills/create-skill-eval/EVAL-FORMAT.md) holds the layout and run command.
- Migration: `skills/answer/evals/` moved to `evals/answer/`. Reinstall with `npx skills add -g .` to drop the stale copy in `~/.agents/skills/answer/evals/`.
- The lefthook pre-commit check (`scripts/check-eval-location.sh`) fails while any `skills/*/evals/` exists, including mid-run; run `lefthook install` once per clone.
- Globally installed copies in `~/.claude/skills/` may reach the baseline arm. Gate: confirm with one `--keep-temp` run which skills each arm loaded before trusting deltas.
- Rollback: move `evals/<name>/` back under `skills/<name>/` and restore the per-skill run command; nothing else depends on the location.
