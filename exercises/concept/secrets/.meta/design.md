# Design

## Goal

Teach the `bitwise-operations` concept: changing and reading single bits of a number.

## Learning objectives

- Read numbers in binary.
- Shift the bits of a number.
- Set, flip and clear bits with a mask.
- Check a single bit.

## Out of scope

- Fixed-width types other than `Bits8`, and what happens when a number is too large.
- `testBit`, `setBit` and `popCount`, which only the concept's `about.md` covers.
- `Fin`, which has a concept of its own: the instructions say only what `Fin 8` means here.

## Concepts

- `bitwise-operations`: `Bits8`, masks and shifts.

## Prerequisites

- `conditionals`: comparing the result in task 5.

## Notes for maintainers

- Task 5 is not in `julia/secrets`: it combines a shift with a mask.
