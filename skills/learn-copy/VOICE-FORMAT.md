# VOICE.md Format

`VOICE.md` lives in `docs/copy/` at the main repo root, beside the copy ADRs. It is the voice guide the agent reads before drafting copy. It holds judgement rules about tone and word choice. Domain terms go in `CONTEXT.md`; mechanical bans go in a check.

```md
# {Brand} Voice

{One or two sentences: who we write for and how we sound.}

## Principles

- **{Trait}.** {What it means in practice, in one sentence.}

## Rules

**{Rule, imperative}**
Why: {the reader or brand reason}
Not: {draft line the user rewrote}
Use: {the line they wanted}
updated_at: 19112026

## Surfaces

- **{Surface}** (page, email, UI component, CLI, notification): {tone shift, limits, CTA count}
```

## Rules

- Write each rule from a real rewrite in a session. Keep the user's before and after, word for word. Skip a rule with no pair.
- One rule per behavior. State it as an instruction, not a trait ("Lead with the outcome", not "Be clear").
- Keep Principles to 3-5 traits. Every other line goes under Rules or Surfaces.
- Add a rule only when the agent can break it in a draft and the user can see the break. A banned word or phrase is a check, not a rule: link the check instead.
- Terms and their `_Avoid_` words belong in `CONTEXT.md`, not here.
- Edit a stale rule in place. Do not keep the old one.
- Add updated_at: ddmmyyyy for each rule to flag stale ones.
- Link, do not copy: point to the approved-examples folder and the audience brief.
