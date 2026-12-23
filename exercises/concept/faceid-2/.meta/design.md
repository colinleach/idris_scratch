# Design

## Goal

Teach the `decidable-equality` concept: comparisons that answer with a proof.

## Learning objectives

- Implement `DecEq` for a small type.
- Use only the answer of `decEq`.
- Pass on the proof in a `Yes` to a function that asks for one.
- Match on the proof to change a type.

## Out of scope

- `DecEq` for types whose constructors have arguments, which needs proofs about both parts.
- Using the proof in a `No`.

## Concepts

- `decidable-equality`: `Dec`, `DecEq` and `decEq`.

## Prerequisites

- `proof-arguments`: the function `enter`.
- `interfaces`: implementing `DecEq`.
- `vectors` and `implicit-arguments`: the code in task 4.

## Notes for maintainers

- `csharp/faceid-2` is about equality of objects and hash codes, and stores identities.
  Only the story, and the idea of comparing eyes and faces, are kept.
- A wrong `decEq` usually does not compile, so it gives `error`.
- `DecEq` for `Eyes` is given, since it has the same form as the example in the introduction.
