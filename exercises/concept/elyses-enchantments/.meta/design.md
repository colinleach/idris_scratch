# Design

## Goal

Teach the `vectors` concept: a type that contains the length of a vector, and functions that keep to it.

## Learning objectives

- Read types such as `Vect n a`, `Vect (S n) a` and `Vect (S (S n)) a`.
- Leave out the cases that the type makes impossible.
- Write recursive functions that change the length.
- Combine two vectors of the same length.

## Out of scope

- Positions in a vector, which belong to the `fin` concept.
- Results whose length is not known, which belong to the `dependent-pairs` concept.
- Proofs that two lengths are the same.

## Concepts

- `vectors`: `Vect` and lengths in types.

## Prerequisites

- `natural-numbers`: `S n`.
- `implicit-arguments`: the `n` in the types.
- `recursion`: tasks 5 and 6.

## Notes for maintainers

- The top of the deck is the first element here, and the last one in `r/elyses-enchantments`.
- The original's tasks that use a position or compare the size are left out.
  Tasks 4 and 7 are new.
- The tests contain `failing` blocks, which check that the types do not accept a deck that is too small.
