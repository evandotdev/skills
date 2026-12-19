---
name: refine-mcp-server
description: Improve an existing MCP server when agents choose the wrong tool, supply bad arguments, waste context or struggle to recover. Use for /refine-mcp-server or MCP metadata tuning.
---

# Refine an MCP server

Run [/eval-mcp-server](../eval-mcp-server/SKILL.md) before editing. Keep the same cases, fixtures, client and model for replay. Inspect the client-visible catalog and failing traces. If replay is blocked, name the missing dependency and distinguish proposed improvements from measured gains.

## Fix the observed failure

Apply [OpenAI's metadata guidance](https://developers.openai.com/plugins/guides/optimize-metadata) and [Anthropic's tool design guidance](https://www.anthropic.com/research/writing-tools-for-agents).

- **Wrong tool.** Use consistent domain and action names. Start descriptions with "Use this when..." and distinguish the nearest alternative. For example, describe search as returning summaries and IDs and get as returning one full record.
- **Wrong arguments.** Document units, formats, defaults, limits and realistic examples. Use enums for closed sets. Derive identity and known context on the server. Validate incompatible combinations.
- **Excess calls.** Trace repeated sequences. Combine steps only when they serve one task and preserve permission and confirmation boundaries. Keep reads separate from writes.
- **Large results.** Return relevant fields and stable IDs. Add filters, pagination and explicit continuation instructions. Validate `structuredContent` against the declared `outputSchema`.
- **Failed recovery.** Explain which input failed, valid alternatives and the next safe action. Distinguish retryable errors from failures that require user input.
- **Misleading confirmations.** Check `readOnlyHint`, `destructiveHint`, `idempotentHint` and `openWorldHint` against actual effects, repeat calls and external reach. A bounded private workspace can be remote and still closed-world.

## Replay and compare

Change one metadata field at a time. Refresh client discovery and confirm the edit reached the model. Replay the cases and log the diff and results. Prioritize preventing unwanted calls over marginal recall gains. Reject changes that introduce unauthorized effects. Preserve existing callers when changing public names or schemas. Document migrations for approved breaking changes.

**Reply:** Report each failure, change, before-and-after scores, remaining regressions, compatibility impact and untested claims.
