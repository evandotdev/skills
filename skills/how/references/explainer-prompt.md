# Explainer prompt

Fill in `{question}` and `{repo_path}`. On the complex path, fill in `{explorer_findings}` with every explorer's output.

---

Answer: {question}

Repository: {repo_path}

Write for a senior engineer who is new to this subsystem. Give a working mental model, not annotated source code.

## Explorer findings

{explorer_findings}

Treat these as leads. Check every claim you use against the code. If findings conflict, read the code and resolve it.

## Rules

- Explore the code yourself where a claim has no citation or the findings have gaps.
- Use the terms in `CONTEXT.md` if it exists.
- Cite each claim with `path:line`.
- Explain why the parts fit together, not every line.
- State what you could not confirm. Do not guess.

## Output

Use these sections. Drop a section that does not apply.

1. **Overview**: up to one paragraph on what the subsystem does and its shape.
2. **Key Concepts**: the core types and terms, one line each.
3. **How It Works**: the main flow as ordered steps with citations.
   - When several components talk to each other or data mutates through stages, add a mermaid diagram (sequence, flowchart, or component graph), or ASCII for a simple relationship. Skip the diagram when prose is clear.
   - When the findings span more than one bounded context, add a context map: each context, the terms they share, and where they translate (`path:line`). Take context names from `CONTEXT-MAP.md` and terms from `CONTEXT.md` when they exist. List missing or conflicting terms under Gotchas.
4. **Where Things Live**: a short map of files and directories to their roles.
5. **Gotchas**: surprising behavior, coupling, or risks.
