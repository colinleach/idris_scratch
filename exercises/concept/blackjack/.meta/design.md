# Design

## Goal

Teach the `pattern-matching` concept: choosing a result by comparing a value with patterns.

## Learning objectives

- Define a function with several equations.
- Use strings and numbers as patterns.
- Use a name or `_` as the last pattern, so that every case is covered.
- Combine patterns with `if`, where the result depends on a range.
- Match on the value of an expression with `case`.

## Out of scope

- Patterns for tuples and for types of one's own, which belong to the `tuples` and `data-types` concepts.
- `partial` and matching in a lambda, which only the concept's `about.md` covers.

## Concepts

- `pattern-matching`: several equations, literal patterns, names and `_`, and `case`.

## Prerequisites

- `local-definitions`: naming the value of the dealer's card.
- `string-formatting`: not used, but the concept's introduction needs it.
- `conditionals`: ranges of values.

## Notes for maintainers

- Task 2 is not in `r/blackjack`: it mixes literal patterns with comparisons, and gives task 3 something to match on.
- Idris has no guards and no or-patterns, so the ranges need `if`, and each card needs its own equation.
- In every table, the tests cover the values on both sides of each limit.
