---
name: commit
description: Create a Conventional Commits-style git commit from the current changes. Use when making git commits, writing a commit message, or when the user asks to commit.
---

Create a git commit for the current changes using a concise Conventional Commits-style subject.

## Format

```text
<type>(scope): <description>
```

- `type`: (REQUIRED) Use one of fix, feat, build, chore, ci, docs, style, refactor, perf, test
- `scope`: (OPTIONAL) run the following command to see existing scopes:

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

- `description`: (REQUIRED) Concise, imperative, <= 72 chars, no trailing period.

## Notes

- Always use imperative present tense
- Body is OPTIONAL. If needed, you should be splitting the commit into smaller commits.
- Do NOT include breaking-change markers or footers.
- Do NOT add sign-offs (no `Signed-off-by`).
- Only commit; do NOT push.
- If it is unclear whether a file should be included, ask the user which files to commit.
- Always prefer splitting commits into smaller, narrower scopes.

## Steps

1. Infer from the prompt if the user provided specific file paths/globs and/or additional instructions.
2. Check git hooks. List files in `.git/hooks` that are not `*.sample`. If that list is empty:
   - If `lefthook.yml` exists at the repo root, stop and ask the user to run `hooks:install` or `lefthook install`.
   - Otherwise stop and tell the user to run a setup skill that installs git hooks. Do not name a specific setup skill.
     Do not commit until they have installed hooks or explicitly told you to continue without them.
3. Review `git status` and `git diff` to understand the current changes (limit to argument-specified files if provided). Note that git diff will not include untracked files.
4. Run the following command to see commonly used scopes.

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
7. Run `git commit -m "<subject>"` (and `-m "<body>"` if needed).

## Examples

- docs: update readme
- chore: update gitignore
- docs(agent): update readme
- docs(agent): update changelog
- fix(api): serialize json
- feat(frontend): add more posts section to blog posts
