# Refine animations

Find where an existing site or screen should move, and fix motion that already exists.

1. **Find.** Run `/find-animation-opportunities` on the target and `/improve-animations` for existing motion. Merge their proposals, worst first.
2. **Pick.** Ask the user to pick the proposals to build, with the question tool.
3. **Build.** Implement each picked proposal with `/animate`, one per change.
4. **Review.** Run `/review-animations` on the changed motion and fix what it flags.
5. **Verify.** Render each change with `/browser`, including with reduced motion on. If the project has a verification skill, use it.
6. **Learn.** Run `/learn-taste` on the session.
7. **Commit.** One commit per kept change. `/commit-cc`

**Reply:** proposals picked and skipped, each change with its screenshot path, open review findings, proposed `/learn-taste` rules.
