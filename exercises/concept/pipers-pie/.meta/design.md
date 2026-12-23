# Design

## Goal

Teach the `natural-numbers` concept: `Nat` as a data type, and recursion on it.

## Learning objectives

- Match on `Z` and `S k`.
- Match on `S (S k)`, to take two steps at once.
- Write a recursive function on a `Nat`, with a number or a list as the result.
- Convert a `Nat` to a `Double` with `cast`.

## Out of scope

- `minus` and `integerToNat`, which the concept covers, but no task needs.
- Matching on two numbers at once, which only the concept's `about.md` covers.
- Checking that a function finishes, which belongs to the `totality` concept.

## Concepts

- `natural-numbers`: `Nat`, `Z` and `S`, recursion on numbers, and conversion.

## Prerequisites

- `recursion`: base cases and recursive cases.
- `lists`: `++`.
- `numbers`: `Double` arithmetic and `cast`.

## Notes for maintainers

- Task 4 is not in `elm/pipers-pie`: it builds a list by recursion on a number.
- The tests compare `Double` results with a tolerance of 1e-9.
