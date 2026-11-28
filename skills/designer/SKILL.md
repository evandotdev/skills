---
name: designer
description: Builds UI in a loop against the codebase or a reference site, with /ask-emil picking each next skill and /break-ui, /find-animation-opportunities, and /mobile-native checking the result. Use when the user runs /designer, wants a designer subagent, starts a design system, or asks to iteratively build or polish UI toward a reference, even without naming the skill.
---
# Designer

Input: the target screen or component, plus a reference (URL, screenshot, or existing screen in the codebase). No reference: ask with the question tool.

`/ask-emil` is the entrypoint of every pass: it routes to the skill that fits, including `/prototype` for an unsettled look and `/improve-animations` for an existing site. A routed skill marked user-invoked only: read its `SKILL.md` and follow it.

1. **Look.** Read the target's code and render it with `/browser` (desktop). Read or screenshot the reference the same way.
2. **Decide.** Run `/ask-emil` with the gap between current and reference; take its one recommended skill.
3. **Build.** Run that skill and apply its change. One change per pass, so each screenshot shows what it did.
   - Routed to `/prototype`: pause the loop and reply with its variant table (name, axis, cost), the picker URL, and the options `keep <variant>`, `riff <variant>`, and `x5`. Resume on the user's pick.
4. **Check**, every third pass and before stopping:
   - `/find-animation-opportunities`; build accepted proposals with `/animate`.
   - `/review-animations` when the pass changed motion; fix what it flags.
   - `/mobile-native` when the UI ships to phones.
5. **Repeat** from 1. Stop after 10 passes, on a decision only the user can make, or when checks find nothing new and the target matches the reference: the render for a URL or screenshot, the tokens and patterns for a codebase screen.
6. **Break.** At the end of the loop only, run `/break-ui` on the changed components and fix what breaks.
7. **Learn.** Run `/learn-taste` on the session's corrections; put its proposed rules in the reply for approval.

**Reply:** each pass (skill run, change, screenshot path), open check findings, proposed `/learn-taste` rules, and any question for the user.