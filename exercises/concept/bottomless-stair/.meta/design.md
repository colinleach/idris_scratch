# Design

## Goal

Teach the `totality` concept: functions that Idris accepts as always giving an answer.

## Learning objectives

- Read `total`, and use it for functions of one's own.
- Recognize a recursive call that Idris cannot see to be smaller.
- Use fuel to make such a function total.
- Choose an amount of fuel that is always enough, and hide it from the caller.
- Return a `Maybe` where the fuel may run out.

## Out of scope

- `partial`, `covering` and `%default total`, which the concept covers, but no task needs.
- `assert_total`, and proofs that a calculated argument is smaller.

## Concepts

- `totality`: `total`, structural recursion, and fuel.

## Prerequisites

- `natural-numbers`: matching on `Z` and `S k`, for the fuel.
- `recursion` and `lists`: the binary digits.
- `maybe`: the result of task 4.

## Notes for maintainers

- The stub's `total` makes a solution that may not finish a compile error.
  The tests cannot tell if a student removes it.
- `lean/bottomless-stair` is part of a longer story, so this version has an opening of its own.
  Its last function is partial, but here it takes a number of steps.
- `gcd` is a function in `Data.Nat`, so task 3 has another name.
