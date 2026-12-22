---
name: designer
description: Builds UI in a loop against the codebase or a reference site, with the ask-emil skill picking each next skill and the break-ui, find-animation-opportunities, and mobile-native skills checking the result. Use when the user invokes the designer skill, wants a designer subagent, starts a design system, or asks to iteratively build or polish UI toward a reference, even without naming the skill.
---
# Designer

Input: the target screen or component, plus a reference (URL, screenshot, or existing screen in the codebase). No reference: ask with the question tool.

Run the loop in one turn. Open a tasklist with one item per pass and each check, and update it as you go. A routed skill's `**Reply:**` line is that pass's output, not the end of the turn: record it and continue. Queue questions only the user can answer, keep going on work they don't block, and ask them all at the next stop.

`/ask-emil` is the entrypoint of every pass: it routes to the skill that fits, including `/prototype` for an unsettled look and `/improve-animations` for an existing site.

1. **Look.** Read the target's code and render it with `/browser` (desktop). Read or screenshot the reference the same way.
2. **Decide.** Run `/ask-emil` with the gap between current and reference; take its one recommended skill.
3. **Build.** Run that skill and apply its change. One change per pass, so each screenshot shows what it did.
   - Routed to `/prototype`: pick the variant yourself; do not pause for the user.
     1. Render each variant with `/browser`. Judge each from a user's view on spatial layout, intuitiveness, interactivity, liveliness, and trustworthiness, with pros and cons per aspect.
     2. Take the best variant as the base and collect the other variants' pros. Run one `riff <base> with <pros list>`.
     3. Judge the new variant the same way. Keep it only if it beats the base materially: better on at least one aspect and worse on none. Otherwise keep the base.
     4. Run `keep <variant>` on the winner and continue from step 4.
4. **Check**, every third pass and before stopping:
   - `/find-animation-opportunities`; build accepted proposals with `/animate`.
   - `/review-animations` when the pass changed motion; fix what it flags.
   - `/mobile-native` when the UI ships to phones.
5. **Repeat** from 1. Stop after 10 passes, on a decision only the user can make, or when checks find nothing new and the target matches the reference: the render for a URL or screenshot, the tokens and patterns for a codebase screen.
6. **Break.** At the end of the loop only, run `/break-ui` on the changed components and fix what breaks.
7. **Learn.** Run `/learn-taste` on the session's corrections. Add its proposed rules to the queued questions and ask them all at once with the question tool.

**Reply:** each pass (skill run, change, screenshot path), each `/prototype` round's pros and cons per variant and why the winner won, open check findings, proposed `/learn-taste` rules, and any question for the user.