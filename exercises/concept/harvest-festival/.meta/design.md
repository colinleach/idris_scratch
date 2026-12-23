# Design

## Goal

Teach the `monoids` concept: saying how two values combine, and getting the combination of a whole list from that.

## Learning objectives

- Implement `Semigroup` and `Monoid` for types of one's own.
- Find the neutral value for a way of combining.
- Combine a list with `concat` and `concatMap`.
- Write a function that works for any monoid.

## Out of scope

- The named implementations for numbers and `Bool`, and `Maybe` as a monoid, which only the concept's `about.md` covers.
- Proving the laws.

## Concepts

- `monoids`: `Semigroup`, `Monoid`, `concat` and `concatMap`.

## Prerequisites

- `interfaces`: the implementations, and the constraint in task 5.
- `folds`: what `concat` replaces.
- `records` and `data-types`: the two types.

## Notes for maintainers

- The story is new.
- The tests cannot tell `concat` from recursion.
- The first of two equal pumpkins wins, so that `<+>` is still associative.
