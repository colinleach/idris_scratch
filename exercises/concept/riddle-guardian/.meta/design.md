# Design

## Goal

Teach the `io` concept: describing effects, putting them in order, and keeping them apart from pure code.

## Learning objectives

- Carry out an action for each element of a list, with and without results.
- Use the result of an action with `<-`, and an ordinary value with `let`.
- Give an action a result with `pure`.
- Keep a calculation out of `IO`.
- Treat actions as values, and use those that are passed as arguments.

## Out of scope

- `HasIO`, files, and exit codes, which only the concept's `about.md` covers.
- `main`, since the tests are a program with a `main` of their own.

## Concepts

- `io`: `IO` and actions as values.

## Prerequisites

- `monads`: `do` notation.
- `strings`, `lists` and `tuples`: answers and riddles.

## Notes for maintainers

- The tests cannot supply input or capture output, so the functions take the actions to run as arguments.
  The tests pass actions that work on references from `Data.IORef`, which students meet only later.
- `lean/riddle-guardian` is part of a longer story, so this version has an opening of its own.
  Task 1 is new: it needs `for_`.
- The riddles are not numbered, unlike in the original, since that needs a counter.
