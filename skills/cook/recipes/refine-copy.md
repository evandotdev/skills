# Refine copy

Rewrite user-facing text piece by piece (cards, pages, emails) against its sources, and record the decisions.

1. **List.** List the pieces to refine and the sources each one draws on (records, notes, analytics). Open a tasklist with one item per piece.
2. **Interview.** Run `/interview` per piece against its sources, in this session: a subagent cannot ask the user. More than three pieces: first fan out one read-only subagent per piece to read its sources and report where they disagree.
3. **Record.** Each claim where sources disagree, and each copy policy the user settles, goes in a copy ADR in `docs/copy/` per `/learn-copy`. New or renamed terms go through `/ubiquitous-language`.
4. **Tighten.** Run `/antislop` on the changed text.
5. **Learn.** Run `/learn-copy` on the session.
6. **Commit.** One commit per piece. `/commit-cc`

**Reply:** each piece with its final text location, copy ADRs and terms written, source conflicts still open and which source must change.
