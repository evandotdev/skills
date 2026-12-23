---
name: principle-write-less-code
description: "Apply before writing code, when evaluating diff size, or when tempted to add abstractions, layers, or options. Stop at the first rung of the question ladder that holds, make the smallest coherent change, and prefer deletion."
---

# Write Less Code

- **Minimize the diff.** Make the smallest change that solves the problem. Fewer lines beat "elegant" boilerplate.
- **Prefer deletion.** Remove code before you add code.

## Question ladder

Read the surrounding code first. Then, before writing code, stop at the first rung that holds:

1. Does this need to exist? If not, skip it.
2. Is it already in this codebase? Reuse it.
3. Does the standard library do it? Use it.
4. Does a native platform feature do it? Use it.
5. Does an installed dependency do it? Use it.
6. Can it be one line? Write one line.
7. Only then write the minimum that works, plus one small test if it has logic.

Pick the simplest solution that works, but read the code in full first. Never cut validation, security, or accessibility.
