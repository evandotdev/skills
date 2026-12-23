---
name: judge-design
description: Critiques an existing screen or component and settles its look, with the ask-emil skill judging and the prototype skill picking between fair fixes. Use when the user invokes the judge-design skill, asks to critique or judge a UI, or the judge skill routes a UI change here.
---

# Judge design

Critique an existing screen or component and settle its look.

Routed here by `/judge`: grade only. Run steps 1-2, change nothing, skip steps 3-6, and reply with the verdict and findings.

1. **Look.** Read the target's code and render it with `/browser` (desktop, and phone when it ships to phones).
2. **Judge.** Run `/ask-emil` on the target and the user's concern. Report its findings, worst first, and take its one recommended skill.
3. **Settle the look.** When a finding has more than one fair fix, run `/prototype` and pick the variant yourself, per the `/prototype` steps in [/designer](../designer/SKILL.md) step 3. Do not pause for the user. One finding per round.
4. **Apply.** Apply the picked fix or the routed skill's change. Render again and compare against step 1. Repeat steps 2-4 until the user stops or `/ask-emil` finds nothing new.
5. **Learn.** Run `/learn-taste` on the session's corrections; put its proposed rules in the reply for approval.
6. **Commit.** One commit per applied fix. `/commit-cc`

Verdict: PASS when the last `/ask-emil` run finds nothing new. Otherwise FAIL, with the open findings.

**Reply:** verdict, findings and the fix picked for each, each `/prototype` round's pros and cons per variant and why the winner won, before and after screenshot paths, proposed `/learn-taste` rules.
