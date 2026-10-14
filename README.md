# skills

## Motivation

[Mattpocock's skills](https://github.com/mattpocock/skills) and [Poteto's pstack](https://github.com/cursor/plugins/tree/main/pstack) were too good, but I didn't understand a lot of it so just building my own after tinkering a lot of this stuff when I used to use Pi.

## Layout

- `skills/` -> modular, repeatable steps that recipes can call.
- `skills/cook/recipes/` -> workflows to achieve X. Run with `/cook`.

## Install

```bash
npx skills add evandotdev/skills
# or during development
cd evandotdev/skills
npx skills add .
```

## Skills

| Skill                                                                     | For                                                                    |
| ------------------------------------------------------------------------- | ---------------------------------------------------------------------- |
| [`/commit`](skills/commit/SKILL.md)                                       | Create a Conventional Commits-style git commit.                        |
| [`/cook`](skills/cook/SKILL.md)                                           | Pick a recipe from `skills/cook/recipes/` and run its steps in order.  |
| [`/principle-smallest-change`](skills/principle-smallest-change/SKILL.md) | Make the smallest coherent change that solves the problem.             |
| [`/setup`](skills/setup/SKILL.md)                                         | Install these skills, then write `~/.cursor/rules/kitchen-models.mdc`. |
| [`/ubiquitous-language`](skills/ubiquitous-language/SKILL.md)             | Keep domain terms consistent by documenting them in `CONTEXT.md`.      |
