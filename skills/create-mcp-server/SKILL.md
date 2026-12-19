---
name: create-mcp-server
description: Build a remote Model Context Protocol (MCP) server for a web app. Use for /create-mcp-server or to expose app workflows through a new MCP endpoint.
---

# Create an MCP server

## Map the app

1. Inspect the app's routes, service layer, permission checks, deployment config and tests. Identify the target clients and infer user tasks from the requested scope.
2. Map each task to an existing operation, required role, inputs, output and side effects. Resolve missing permissions or unclear write scope before exposing that operation.
3. Choose tools for actions the model can call, resources for context the client can read and prompts for templates users select. Add completion only for supported prompt or resource template arguments. Derive the tool count from the tasks.

## Build the endpoint

- Serve Streamable HTTP at `https://<domain>/mcp`. Use `https://mcp.<domain>/mcp` when the deployment isolates MCP traffic.
- Choose an SDK compatible with the app and clients. Match the [MCP specification](https://modelcontextprotocol.io/specification/2026-07-28) to each supported version. For 2026-07-28, implement `server/discover` and per-request metadata. Keep older clients' initialization flow where required.
- Advertise only implemented capabilities. For tools, implement `tools/list` and `tools/call`. Register definitions and handlers together so discovery matches execution.
- Reuse app services and enforce access per operation and object. Validate origins and inputs. For protected endpoints, validate token issuer, audience, expiry and scopes. Never forward inbound tokens to downstream services.
- Describe when to call each tool, its side effects and argument constraints. Set annotations from handler behavior. Bound results, validate structured output and return actionable tool failures with `isError: true`. Reserve protocol errors for request or protocol faults.

## Verify

Run project checks and connect a compatible client. Compare discovery and all list pages with the registry. Exercise each advertised capability, invalid input and denied access. Test writes on disposable fixtures and verify state before cleanup. If a client or credential is missing, name the fix and distinguish local checks from deployed checks.

**Reply:** Report the endpoint, versions, exposed tasks, verified methods, test results and gaps.
