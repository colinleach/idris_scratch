# Design

## Goal

Teach the `quantities` concept: types that say how often a value is used.

## Learning objectives

- Write functions with a linear argument, by matching on it or by passing it on.
- Use a constructor with linear arguments.
- Take a linear function as an argument, and write one.
- Know that an erased argument cannot be a part of the result.

## Out of scope

- Choosing a quantity: all of them are given, since the tests need them to compile.
- Resource protocols and `Data.Linear`.

## Concepts

- `quantities`: the quantities `0` and `1`.

## Prerequisites

- `implicit-arguments`: names for arguments in a type.
- `higher-order-functions`: the function in task 4.

## Notes for maintainers

- The story is new.
- `Couple` is a type of its own, and not an ordinary tuple, because Idris does not treat the parts of a tuple as linear after a match.
- The introduction defines `handIn` for one ticket, so task 4 is about two.
- The tests contain `failing` blocks for tickets that are lost or copied, and functions that compile only if the quantities are still there.
