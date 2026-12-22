---
name: interview
description: Interviews the user about a feature, bugfix, or perf change to pin down what it is, who it is for, and what must work out of the box, then records the result as an ADR in docs/adr/. Use when the user invokes the interview skill or wants to scope a change before building it.
---

Interview the user to scope one change. Do not change code.

# Ground

- Find the main repo root: `dirname "$(git rev-parse --path-format=absolute --git-common-dir)"`.
- If present, read `CONTEXT-MAP.md`, the relevant `CONTEXT.md`, and every ADR in `docs/adr/`. Skip superseded ADRs.
- Use only glossary terms in questions. If the query uses a vague or undefined term, call `/ubiquitous-language`.
- Skip any question the code, CONTEXT, or ADRs already answer. State the answer instead.

# Ask

Ask with the question tool. One topic per call. Put the recommended option first and mark it "(Recommended)", grounded in code or ADRs. Define any term you coin before using it in a question.

Run every pass in order:

1. **Classify.** Feature, bugfix, or perf.
2. **What and who.**
   - Feature: which role, plan, or caller (person, agent, API client), and what can they do after that they cannot do now?
   - Bugfix: what happens now, what should happen, who hits it?
   - Perf: which cost, how measured, what target, suspected cause?
   - Who is explicitly excluded?
3. **Out of the box.** Build a state × action matrix from the roles and states in CONTEXT. Ask the expected result per cell. Then cover:
   - empty, missing, and in-flight shapes
   - failure behavior (soft-fail, retry, what stays intact)
   - cost and abuse limits
   - user-facing copy matches the real limit
4. **Constraints.** Name every accepted ADR the change touches or would violate. Ask about migration and backfill, deploy order, rollback, and production gates to prove before ship.
5. **Non-goals.** Offer the tempting alternatives. Record each one rejected and why.

Stop when all passes are done.

# Record

Test the result against "When to write one" in [ADR-FORMAT.md](../principle-domain-modeling/ADR-FORMAT.md).

- **Passes:** write one ADR per that format. The state × action matrix and edge shapes go in the body. Constraints, migration, deploy order, rollback, and gates go in Consequences. Rejected options go in Considered Options. The ADR is the only record of the interview.
- **Fails:** write no file. Reply with the brief in chat: Change, Who (and who not), Out-of-box behavior, Non-goals.

**Reply:** ADR path and any ADRs marked superseded, or the brief when no ADR is needed.
