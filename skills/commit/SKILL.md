---
name: commit
description: Creates a CC style git commit, use when making git commits, writing a commit message, or when the user asks to commit.
---

## Format

```text
<type>(scope): <description>
```

- `type` (required): fix, feat, build, chore, ci, docs, style, refactor, perf, test
- `scope` (optional): use an existing scope from step 4 if one fits
- `description` (required): imperative, <= 72 chars, no trailing period

## Notes

- Imperative present tense.
- No body. If a body is needed, the commit is too large: split it into smaller commits.
- No breaking-change markers, footers, or `Signed-off-by`.
- Commit only; no push.
- Unsure if file belongs? Ask user.
- Split changes into small, narrow-scope commits.

## Steps

1. Get file paths/globs and extra instructions from prompt, if any.
2. Run git hooks if present.
3. Review `git status` and `git diff` (limit to given files). `git diff` skips untracked files.
4. Get common scopes:

```bash
git log --pretty=format:%s \
| grep -Ei '^(feat|fix|build|chore|ci|docs|style|refactor|perf|test|revert)(\([^()]+\))?(!)?: ' \
| sed -nE 's/^[^()]*\(([^()]+)\)(!)?: .*/\1/p' \
| tr '[:upper:]' '[:lower:]' \
| tr ',' '\n' \
| sed -E 's/^[[:space:]]+|[[:space:]]+$//g' \
| sed '/^$/d' \
| sort \
| uniq -c \
| sort -nr \
| head -n 50
```

5. If there are ambiguous extra files, ask the user for clarification before committing.
6. Stage only the intended files (all changes if no files specified).
7. Run `git commit -m "<subject>"`.

## Examples

- docs: update readme
- chore: update gitignore
- docs(agent): update readme
- docs(agent): update changelog
- fix(api): serialize json
- feat(frontend): add more posts section to blog posts
