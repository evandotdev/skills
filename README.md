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

| Skill                                             | For                                                                   |
| ------------------------------------------------- | --------------------------------------------------------------------- |
| [`/commit`](skills/commit/SKILL.md)               | Create a Conventional Commits-style git commit. User-invoked only.    |
| [`/cook`](skills/cook/SKILL.md)                   | Pick a recipe from `skills/cook/recipes/` and run its steps in order. |
| [`/new-skill`](skills/new-skill/SKILL.md)         | Create a new skill in `skills/`.                                      |
| [`/setup`](skills/setup/SKILL.md)                 | Install these skills into the current project. User-invoked only.     |
| [`/example-skill`](skills/example-skill/SKILL.md) | Placeholder. Replace or delete.                                       |
