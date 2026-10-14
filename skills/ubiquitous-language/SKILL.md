---
name: ubiquitous-language
description: Keeps domain terms and concepts consistent by documenting them in CONTEXT.md. Use when naming domain concepts, writing code, docs, ADRs, or tickets that use project terms, when a term is vague or overloaded, or when the user asks to update CONTEXT.md.
---

# Ubiquitous Language

`CONTEXT.md` is the single source of truth for domain language. Every domain noun in code, docs, ADRs, tickets, and replies uses its terms.

## Steps

1. Load the language:

- If `CONTEXT-MAP.md` exists at the repo root, read it and open the `CONTEXT.md` for the topic. If the topic is unclear, ask.
- Else read the root `CONTEXT.md`. If none exists, create it when the first term is resolved.
- Read the ADRs in `docs/adr/` that cover the topic.

2. Check each domain noun in the request and in the text you write:

- Defined term: use it exactly, with the same capitalization.
- Word under an `_Avoid_` line: replace it with the defined term. Tell the user which word you replaced.
- Term used with a different meaning than its definition: stop. Quote the definition and ask which meaning is correct.
- Vague or overloaded word (one word, two concepts): propose one term per concept and ask.

3. Cross-check the code. If code names or behavior contradict a definition, report the contradiction. Do not rename code unless the user asks.

4. Update `CONTEXT.md` when the user confirms a term. Write it then, not in a batch at the end. Follow [CONTEXT-FORMAT.md](CONTEXT-FORMAT.md).

5. Keep ADRs aligned:

- ADR titles and prose use `CONTEXT.md` terms.
- A name an ADR rejects goes under that term's `_Avoid_` line.
- The reason for a decision goes in the ADR, not in `CONTEXT.md`.

6. Report the terms you added or changed, and every replaced word or open conflict.
