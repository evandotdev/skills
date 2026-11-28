---
name: learn-copywriting
description: Runs /learn-harness on a copywriting session (landing pages, emails, ads, product copy, docs) and routes each struggle to a writing-environment fix (voice guide, banned-phrase check, audience brief, approved claims, examples). Proposes only; edits nothing until the user picks. Use when the user runs /learn-copywriting, or asks for a retro on why copy took many rewrites, missed the brand voice, or got rejected.
---

Follow [/learn-harness](../learn-harness/SKILL.md) in full. Replace only its routing table: use the one below for copy struggles, and the base table for the rest (tool cost, unreachable info, guardrails).

# Route each fix

| Struggle | Fix |
| --- | --- |
| User rewrote tone, voice, or word choice | Rule and before/after pair in the voice guide (e.g. `VOICE.md`); propose creating one if none exists |
| Banned word, phrase, spelling, or casing slipped through | Automated check: Vale rule, `/antislop` pattern, or grep in pre-commit |
| Copy missed the reader, offer, or pain point | Audience and offer brief the agent reads before drafting |
| Invented or wrong claim, number, price, or feature | Approved-claims source (pricing page, spec, changelog) linked from the brief; never trust recall |
| Wrong length or format for the channel | Per-channel spec: character limits, structure, CTA count; a length check where a limit is hard |
| Many drafts before one landed | Approved examples folder the agent reads first |
| Reviewer approved copy the user later rejected | Judgement rule in the copy reviewer's checklist |

**Reply:** as in /learn-harness.
