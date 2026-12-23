# Design

## Goal

Teach the `operators` concept: arithmetic for a type of one's own, and new operators.

## Learning objectives

- Implement `Num` and `Neg`.
- Know that `fromInteger` gives a meaning to literals.
- Define an operator, also between two different types.
- Understand what a fixity declaration does in an expression without parentheses.

## Out of scope

- Writing a fixity declaration: both are given, since the tests need them to compile.
  The introduction shows how it is done.
- `prefix` operators, and backticks with a fixity.

## Concepts

- `operators`: defining operators, `Num` and `Neg`.

## Prerequisites

- `interfaces`: implementing `Num` and `Neg`.
- `records`: the type for vectors.
- `recursion`: the list of positions in task 5.

## Notes for maintainers

- `lean/dead-reckoning` is part of a longer story, so this version has an opening of its own.
- In the original, only `0` is a literal, and a number times a vector uses `*`.
  Idris's `Num` needs a meaning for every literal, and for `*` on two vectors, so `*.` is an operator of its own here.
- `course` takes a list of strides, and not one stride and a number: `natural-numbers` is not a prerequisite.
- `*` works coordinate by coordinate, so that `3 * v` and `3 *. v` agree.
