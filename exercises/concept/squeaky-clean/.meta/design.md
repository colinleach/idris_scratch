# Design

## Goal

Teach the `chars` concept: single characters, and strings as lists of them.

## Learning objectives

- Write a character literal, and tell it from a string.
- Use `isSpace`, `isUpper` and `isLower`, and `toLower` on a character.
- Go from a string to a list of characters with `unpack`, and back with `pack`.
- Change, keep or leave out characters with the functions for lists.
- Replace a character by several, with a string for each one and `concat`.

## Out of scope

- `ord` and `chr`, which the introduction covers, but no task needs.
- Characters outside ASCII.

## Concepts

- `chars`: `Char`, the functions on it, `unpack` and `pack`.

## Prerequisites

- `higher-order-functions`: `map` and `filter`.
- `pattern-matching`: characters as patterns.

## Notes for maintainers

- `julia/squeaky-clean` changes one function for a single character in each task.
  Here, as in the OCaml track's version, each task has a function of its own.
- The original replaces Greek letters by question marks, but Idris's functions for characters know only ASCII, so task 4 asks which characters are allowed instead.
