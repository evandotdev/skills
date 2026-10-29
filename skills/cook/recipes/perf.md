# Perf

1. **Plan.** `/make-plan` with type perf. It must:
   - **Define the target.** Name the metric (latency p95, CPU time, cost, throughput, bundle size), the workload, and the target value. If the target is unclear, run `/interview` with the user.
   - **Measure the baseline.** Measure the metric on the real workload, or the closest local copy. Record the number and how you measured it. Do not change code before you have a baseline.
   - **Explore.** Run `/how` over the hot path.
   - **Profile.** Find where the time or cost goes, with a profiler, traces, or logs. Rank the causes by their share of the metric. Do not guess. `/principle-guard-context-window`
   - **Pick the change.** Take the largest cause first. If the choice is unclear, compare 2 or 3 options, score each 1-10 on expected gain, diff size, and risk, and pick the highest. Prefer removing work over adding caches or layers. `/principle-write-less-code`, `/principle-minimize-reader-load`
2. **Implement.** Make one change at a time, so that each gain stays measurable. Behavior must not change. `/principle-write-less-code`, `/principle-single-source-of-truth`
3. **Test.** Existing tests pass. Add a test if the change touches behavior that tests do not cover.
4. **Measure again.** Use the plan's baseline method. Keep the change only if the metric improved. Repeat steps 2-4 for the next cause until you reach the target or the gains stop.
5. **Verify against the real thing.** Run the changed path and read the actual output. If the project has a verification skill, use it.
6. **Clean up.** Delete profiling code and reverted experiments. `/principle-write-less-code`
7. **Commit.** One commit per kept change, with the before and after numbers in the message. `/commit-cc`
8. **Open a PR.** State the metric, the baseline, the result, and how you measured both.
9. **Review and CI.** Fix review comments and CI failures. Ask the user for permission to merge.

**Reply:** metric and target, baseline and final numbers with method, changes kept and reverted, remaining bottlenecks.
