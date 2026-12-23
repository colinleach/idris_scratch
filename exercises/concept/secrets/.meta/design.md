# Design

## Goal

Teach the `bitwise-operations` concept: changing and reading single bits of a number.

## Learning objectives

- Read numbers in binary.
- Shift the bits of a number.
- Set, flip and clear bits with a mask.
- Check a single bit.
- Combine several of these operations.

## Out of scope

- Fixed-width types other than `Bits8`, and what happens when a number is too large.
- `testBit`, `setBit` and `popCount`, which only the concept's `about.md` covers.
- `Fin`, which has a concept of its own: the instructions say only what `Fin 8` means here.

## Concepts

- `bitwise-operations`: `Bits8`, masks and shifts.

## Prerequisites

- `conditionals`: comparing the result in task 5, and choosing in task 6.

## Notes for maintainers

- Task 5 is not in `julia/secrets`: it combines a shift with a mask.
- Task 6 is new too: reviewers who played students found the exercise too easy, and missed the message that the story promises.
  Each character is an ASCII code of 7 bits, moved one place to the left, with a marker in the free bit that says if the key was used.
  The tests turn the results into a string, as the student does not know strings or lists yet.
