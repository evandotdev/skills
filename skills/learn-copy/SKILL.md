---
name: learn-copy
description: Reviews a finished session that wrote any user-facing text (landing pages, emails, ads, UI labels, error messages, empty states, notifications, CLI output, docs, portfolio or resume copy) for moments the agent missed the brief, voice, or facts, and proposes fixes to the writing environment (voice guide, banned-phrase check, audience brief, approved claims, examples) plus copy ADRs in docs/copy/ and CONTEXT.md entries for decisions and terms the session settled. Proposes only; edits nothing until the user picks. Use when the user invokes the learn-copy skill, or asks for a retro on why copy or UI text took many rewrites, missed the brand voice, or got rejected.
---

Find where copy went wrong in one session and propose fixes so the next draft lands sooner. Also capture the decisions and terms the session settled. Never edit files until the user picks a candidate.

# Pick the session

- Default: the current session, while its struggles are still in context.
- If the user names a past session, or this one is too long to recall well, read its log. Resolve the log directory per [/handoff](../handoff/SKILL.md); [/manage-sessions](../manage-sessions/SKILL.md) lists candidates.

# Find struggles and decisions

List each moment that cost the most: user rewrites of tone or wording, claims the user corrected, rejected drafts, review misses, information the agent could not reach. Also list each decision the user made about the product, audience, or positioning, and each term they defined, renamed, or banned. Quote or cite each moment. Drop any candidate you cannot trace to one; never fill a category with generic advice.

# Route each fix

| Struggle or finding | Fix |
| --- | --- |
| User rewrote tone, voice, or word choice | Rule and before/after pair in `docs/copy/VOICE.md` per [VOICE-FORMAT.md](VOICE-FORMAT.md); propose creating one if none exists |
| Banned word, phrase, spelling, or casing slipped through | Automated check: Vale rule, `/antislop` pattern, or grep in pre-commit |
| Copy missed the reader, offer, or pain point | Audience and offer brief the agent reads before drafting |
| Invented or wrong claim, number, price, or feature | Approved-claims source (pricing page, spec, changelog, the user's career records) linked from the brief; never trust recall |
| Wrong length or format for the surface | Per-surface spec in `VOICE.md` Surfaces (page, email, UI component, CLI, notification): character limits, structure, CTA count; a length check where a limit is hard |
| UI text unclear, inconsistent, or broke the layout (vague button verb, error without a next step, truncated label) | Surfaces rule in `VOICE.md` (button = verb, error = what happened + what to do); same action named two ways goes to `CONTEXT.md`; layout breaks get a [/break-ui](../break-ui/SKILL.md) pass |
| Many drafts before one landed | Approved examples folder the agent reads first |
| Reviewer approved copy the user later rejected | Judgement rule in the copy reviewer's checklist |
| Agent needed information it couldn't reach | Widen access: link the source in the brief, read-only access to the page or tool |
| Tool call expensive for what it returned | Streamline or replace the tool |
| Positioning, audience, tone, or claim policy decided, or a claim picked between conflicting sources | Copy ADR in `docs/copy/` per [COPY-ADR-FORMAT.md](COPY-ADR-FORMAT.md) |
| Product or domain term defined, renamed, or banned (e.g. "workspace", not "project") | `CONTEXT.md` entry with an `_Avoid_` line per [CONTEXT-FORMAT.md](../ubiquitous-language/CONTEXT-FORMAT.md); follow [/ubiquitous-language](../ubiquitous-language/SKILL.md) |

- Classify before writing any rule: mechanical gets a check, because a check fails and prose does not. Only judgement calls become prose, and they go to the voice guide or the reviewer's checklist, never `CLAUDE.md`/`AGENTS.md`, which load every session.
- Read existing copy ADRs, `docs/copy/VOICE.md`, and `CONTEXT.md` first. Skip a decision or term already recorded; if the session contradicts one, report the conflict instead of overwriting it.
- If a check exists but is not wired in, the fix is to wire it, not build a new one.
- Write every proposed steering text per the [authoring recipe](../cook/recipes/authoring-or-modifying-a-skill.md). Run [/antislop](../antislop/SKILL.md) on each proposed text and apply its rewrites before reporting; after applying, run it again on the changed files.

# Report

List numbered candidates, most severe first: the session moment, category, the exact fix (file and text or check), and why it prevents a repeat. Ask with the question tool which to apply. Apply only those; try any new check against the repo before it blocks merges.

**Reply:** candidates, which were applied, copy ADRs and `CONTEXT.md` terms written, and each new check's result against the repo.
