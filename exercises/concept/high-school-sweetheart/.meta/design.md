# Design

## Goal

Teach the `function-composition` concept: building a function from smaller ones, applied one after another.

## Learning objectives

- Write a pipeline with `|>`.
- Join functions with `.`, and leave out the last parameter.
- Avoid parentheses with `$`.
- Use partial applications and operator sections as steps.

## Out of scope

- `.:`, `id` and `const`, which only the concept's `about.md` covers.
- Multiline strings, which would be needed to draw the heart.

## Concepts

- `function-composition`: `|>`, `$` and `.`.

## Prerequisites

- `currying`: partial application.
- `strings` and `string-formatting`: `trim`, `substr` and `toUpper`.
- `higher-order-functions`: `map` and operator sections.
- `chars`: not used, but the concept's introduction needs it.

## Notes for maintainers

- The stub contains `heart`, so that task 4 is about joining functions, and not about copying a drawing.
- The tests cannot tell a pipeline from nested calls.
