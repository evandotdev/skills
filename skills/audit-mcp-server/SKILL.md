---
name: audit-mcp-server
description: Review an existing MCP server for protocol compliance, access control, tool safety and production readiness. Use for /audit-mcp-server or a read-only MCP review.
---

# Audit an MCP server

Keep the review read-only. Inspect source, configuration, existing tests and redacted traces. On authorized endpoints, limit calls to discovery, listing and confirmed reads. Never rely on annotations alone to decide a call is safe.

## Establish coverage

Record the revision, transport, supported versions, available roles and environments. Match each version to its [MCP specification](https://modelcontextprotocol.io/specification/2026-07-28). Compare advertised capabilities with registered handlers and client-visible definitions. Follow pagination. Mark inaccessible paths unverified.

## Review each boundary

- **Protocol.** Check discovery or initialization for each version, request metadata, transport headers, capability declarations, schemas and error formats. Compare actual results with declared outputs.
- **Identity.** Trace a request through authentication and authorization. Check token audience, issuer, expiry, scopes and downstream credentials against [MCP security guidance](https://modelcontextprotocol.io/specification/2026-07-28/basic/security_best_practices). Verify public access is intentional.
- **Data access.** Check that handlers derive identity from verified credentials and enforce tenant and object permissions on reads, writes, search results and resource URIs. Review existing denial tests.
- **Tool safety.** Compare annotations with actual writes, retries and external calls. Check confirmation boundaries for irreversible actions. Treat retrieved content as untrusted data. Check origin validation, outbound destination restrictions and redirect handling.
- **Operations.** Check timeouts, cancellation, rate limits, result bounds and duplicate writes after retries. Verify logs support request tracing without exposing credentials or private payloads.

Rank findings by impact and reachability. Separate protocol violations from hardening suggestions. For each finding, cite a file and line or redacted observation, the affected task, likely impact, smallest fix and a regression check. If evidence is missing, name the artifact or access needed. Never infer a pass from missing evidence.

**Reply:** Report scope, severity-ranked findings, evidence, fixes and unverified checks. State when no findings were confirmed.
