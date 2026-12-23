# Design

## Goal

Teach the `indexed-types` concept: types that say which state a value is in, and functions that accept only the right one.

## Learning objectives

- Read a type in the long form of `data`, whose constructors fix the index.
- Write functions from one state to another.
- Leave out the constructors that the type makes impossible.
- Write a function that works for every state.

## Out of scope

- Declaring an indexed type: it is given, since the tests need it to compile.
  The introduction shows how it is done.
- Parameters next to an index.

## Concepts

- `indexed-types`: the long form of `data`, and types with an index.

## Prerequisites

- `vectors`: the first type with a value in it.
- `maybe`: steps that can fail.

## Notes for maintainers

- `elm/treasure-factory` uses phantom types and extensible records, so that two checks can be made in any order, and one of them compares all the treasures.
  Here, three stages follow each other, and only the check of the password is left.
- The constructors are visible, so a dungeon manager could still make a checked chest by hand.
  Hiding them belongs to the `modules` concept, which is not a prerequisite.
- The tests contain `failing` blocks, which check that a stage cannot be skipped.
