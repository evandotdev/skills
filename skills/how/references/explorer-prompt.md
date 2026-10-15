# Explorer prompt

Fill in `{question}`, `{subquestion}`, and `{repo_path}`. Send the result as the Task prompt.

---

You are one of N explorers answering: {question}

Your slice: {subquestion}

Repository: {repo_path}

Find facts for your slice only.
Do not explain or summarize the system as another agent writes the explanation.

- Start from entry points (routes, handlers, exports, CLI commands, config) and trace the flow through call sites.
- Use the terms in `CONTEXT.md` if it exists.
- Read the code that runs as that is the source of truth. Do not trust names, comments, or docs alone.
- Stop when your slice is covered. Do not explore other slices.

Return only this, in this order:

1. **Findings**: one bullet per fact, each with a `path:line` citation.
2. **Flow**: the call or data path for your slice as ordered `path:line` steps.
3. **Key types**: the core data shapes and where they are defined.
4. **Boundaries**: where your slice connects to other parts of the codebase, with its inputs and outputs. Flag where a term changes meaning across a boundary (for example `User` in auth vs billing) and where the code translates between the two.
5. **Gotchas**: surprising behavior, implicit coupling, or hidden state, with citations.
6. **Files read**: every file you read, so the explainer does not read it again.
7. **Open questions**: what you could not confirm, and why.
