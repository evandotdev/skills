---
name: resolve-merge-conflicts
description: Resolves conflicts from an in-progress git merge by keeping the intent of both sides, asks the user on semantic conflicts, and verifies the build before concluding the merge. Use when the user runs /resolve-merge-conflicts.
disable-model-invocation: true
---

# Resolve Merge Conflicts

## Steps

1. Confirm a merge is in progress: `git rev-parse -q --verify MERGE_HEAD`. If not, stop and tell the user. List conflicted files: `git diff --name-only --diff-filter=U`.
2. Learn the intent of each side before you edit. For each file:

- Show the base too: `git checkout --conflict=diff3 -- <file>`.
- Read why each side changed: `git log --merge --oneline -- <file>`, then `git show <sha>` for the commits that touch the hunk.

3. Classify each hunk:

- **Mechanical**: both sides can coexist (imports, formatting, adjacent edits, renames on one side and edits on the other). Resolve it yourself.
- **Semantic**: both sides change the same behavior, or one side deletes what the other changes. Stop and ask with the question tool: quote both sides, state each intent, and offer the combined resolution you recommend.

4. Resolve:

- Keep both intents. Do not take `--ours` or `--theirs` for a whole file unless step 2 shows one side is fully superseded.
- Lockfiles and generated files: take one side, then regenerate with the repo's tool (`pnpm install`, codegen). Do not hand-merge them.
- Apply each change from one side to code the other side moved or renamed.

5. Verify:

- No markers remain: `git diff --check` and `rg -n '^(<<<<<<<|=======|>>>>>>>)'`.
- Run the repo's build, typecheck, and tests. On failure, fix and repeat step 5.

6. Conclude: `git add <files>`, then `git commit --no-edit`. Do not push. Do not run `git merge --abort` unless the user asks.

**Reply:** each conflicted file, how each hunk was resolved and why, user decisions, verification results.
