# Perf

1. **Define the target.** Name the metric (latency p95, CPU time, cost, throughput, bundle size), the workload, and the target value. If the target is unclear, ask the user with `AskQuestion`.
2. **Measure the baseline.** Measure the metric on the real workload, or the closest local copy. Record the number and how you measured it. Do not change code before you have a baseline.
3. **Explore.** `/how` over the hot path.
4. **Profile.** Find where the time or cost goes, with a profiler, traces, or logs. Rank the causes by their share of the metric. Do not guess.
5. **Pick the change.** Take the largest cause first. If the choice is not clear, compare 2 or 3 options, score each 1-10 on expected gain, diff size, and risk, and pick the highest. Prefer removing work over adding caches or layers. `/principle-write-less-code`
6. **Implement.** Make one change at a time, so that each gain stays measurable. Behavior must not change. `/principle-single-source-of-truth`
7. **Test.** Existing tests pass. Add a test if the change touches behavior that tests do not cover.
8. **Measure again.** Use the same method as step 2. Keep the change only if the metric improved. Repeat steps 4-8 until you reach the target or the gains stop.
9. **Verify against the real thing.** Run the changed path and read the actual output. If the project has a verification skill, use it.
10. **Clean up.** Delete profiling code and reverted experiments. `/principle-write-less-code`
11. **Commit.** One commit per kept change, with the before and after numbers in the message. `/commit`
12. **Open a PR.** State the metric, the baseline, the result, and how you measured both.
13. **Review and CI.** Fix review comments and CI failures. Ask the user for permission to merge.

**Reply:** metric and target, baseline and final numbers with method, changes kept and reverted, remaining bottlenecks.
