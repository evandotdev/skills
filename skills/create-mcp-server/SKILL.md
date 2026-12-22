---
name: create-mcp-server
description: Build a remote Model Context Protocol (MCP) server for the current app, with tools scoped to confirmed user intents. Use when the user invokes the create-mcp-server skill or asks to expose app workflows through a new MCP endpoint.
---
# Create an MCP server

Do one thing and one thing only - create an mcp server.

Expose what users come to the app to do, not its API routes. Every tool, resource and prompt traces to a confirmed intent.

## Confirm intents

1. Run `/how` on the app's routes, services, permission checks and infrastructure. Run `/interview` for intents the code does not show.
2. Present candidate intents in one table: intent, who can use it, expected behavior, errors, MCP type, and source: stated or inferred. Mark every intent the user did not state as inferred. Keep only rows the user confirms. A wrong intent is worse than none. The next agent extends it to cases the app doesn't fit.
3. Pick the MCP type per intent: a tool when the model acts, a resource when the client reads context, a prompt when the user picks a template.
4. Write the confirmed rows to `docs/mcp-intent.md`.

## Design rules

- Never create a tool that maps 1:1 to an endpoint, delete it.
- One tool per intent, not per endpoint. Delete a tool that maps one-to-one to an API route, or fold it into the intent it serves with user approval. The MCP caller should finish an intent in one call, not by calling several endpoints.
- Only add tools, resources or prompts defined in `docs/mcp-intent.md`. Methods the MCP specification requires are exempt.
- Write each tool description as one line: when to call it, its side effects and argument constraints.
- Make each tool error name what failed, the valid options and the next step, so the agent can correct itself. Return tool failures with `isError: true`; reserve protocol errors for malformed requests and protocol faults.

```json
// manage_menu_category called with category "Mains"
// bad
{ "content": [{ "type": "text", "text": "'Mains' not found." }], "isError": true }
// good
{ "content": [{ "type": "text", "text": "No menu category titled 'Mains'. Existing: Starters, Desserts." }], "isError": true }
```

## Build the functions & tools

1. Before writing code, propose one table and get approval. List the SDK that fits the existing stack and target clients, each MCP specification version to support with its required features, and the endpoint URL.
   1. Serve Streamable HTTP at `https://<domain>/mcp`, or `https://mcp.<domain>/mcp` when the deployment isolates MCP traffic. For [2026-07-28](https://modelcontextprotocol.io/specification/2026-07-28), include `server/discover` and per-request metadata. Keep the initialization flow older clients need.
2. Declare in `capabilities` only the features that have handlers: `tools`, `resources`, `prompts`, `completions` and `logging`. Set `listChanged` or `subscribe` only when the server sends those notifications.
3. Reuse app services and enforce access per operation and object. Validate origins and inputs. For protected endpoints, validate token issuer, audience, expiry and scopes. Never forward inbound tokens to downstream services.
4. Set annotations from handler behavior. Bound results and validate structured output against `outputSchema`.

## Verify

Run project checks and connect a compatible client. Compare discovery and every list page with `docs/mcp-intent.md`. Exercise each intent, invalid input and denied access, and check each error against its documented message. Test writes on disposable fixtures and verify state before cleanup. If a client or credential is missing, stop, name the fix. Always verify in a local environment before suggesting additional verifications.

**Reply:** Report the endpoint, versions, exposed intents, verified methods, test results and gaps.