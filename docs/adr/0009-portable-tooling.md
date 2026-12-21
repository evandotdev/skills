# Keep setup, skills, and repository tooling portable

Prefer tools already required by the workflow to minimize installation costs. When code is needed, justify the language choice against two alternatives on portability, type safety, and diagnostic quality. For the [skill metadata check](../../scripts/check-skills/main.go), we chose Go with `go.yaml.in/yaml/v4` for compile-time checks and YAML syntax errors with line numbers.

## Status

accepted

## Considered Options

- Bash already runs the hooks, but it lacks static types and a built-in YAML parser. Handwritten parsing missed valid YAML forms and would require custom syntax diagnostics.
- Ruby with Psych provides YAML parsing and line-level syntax errors. It requires Ruby with Psych and catches type errors at runtime.

## Consequences

- Prefer statically typed languages with actionable error messages. Document required runtimes, versions, and packages.
- The Go validator still checks YAML field types at runtime and reports the affected file and expected value.
- Running the check requires Go 1.26 or newer and access to the pinned module on first use unless it is cached. Installing a skill alone does not require Go.
