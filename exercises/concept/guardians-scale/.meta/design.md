# Design

## Goal

Teach the `proof-arguments` concept: functions that ask for a proof, and checks that supply one.

## Learning objectives

- Read a type with an `auto` implicit proof.
- Use `LTE`, `NonEmpty` and `So`.
- Get a proof at run time, with `isLTE`, `choose` or a pattern.
- Pass on a proof that a function has received.

## Out of scope

- Writing such a type: all of them are given, since the tests need them to compile.
- `Elem`, which the introduction only mentions, and predicates of one's own.
- What to do with the proof in a `No`.

## Concepts

- `proof-arguments`: predicates, `auto` implicits, and checks that give proofs.

## Prerequisites

- `equality-proofs`: claims as types.
- `either`: the result of `choose`.
- `lists`, `recursion` and `strings`: the travelers and the words.

## Notes for maintainers

- `lean/guardians-scale` is part of a longer story, so this version has an opening of its own.
  Its loads are pairs of a number and a proof, and its tasks are about working with them, so only the check in task 2 is close to it.
- `cross` and `answer` are given, since they are close to the examples in the introduction.
- The limit is 20 and not 130, since Idris stops searching for a proof of `LTE` at a depth of 50.
- The tests contain `failing` blocks, which check that the functions still ask for their proofs.
