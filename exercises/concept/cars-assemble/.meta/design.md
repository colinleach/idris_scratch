# Design

## Goal

Teach the `conditionals` concept: comparing numbers, and choosing a result with `if`.

## Learning objectives

- Compare `Integer` values with `==`, `<` and the other comparison operators.
- Use `if ... then ... else` as an expression.
- Choose between several results with `else if`, in an order that keeps the conditions simple.
- Give every branch the same type.

## Out of scope

- Several equations and `case`, which belong to the `pattern-matching` concept.
- `min` and `max`, which the concept covers, but no task needs.

## Concepts

- `conditionals`: comparison operators, `if`, `else if` and `else`.

## Prerequisites

- `numbers`: `Integer` and `Double` arithmetic, and converting between them.
- `booleans`: the type of a condition.

## Notes for maintainers

- The tests compare `Double` results with a tolerance of 1e-9.
- No test uses a speed outside 0 to 10.
