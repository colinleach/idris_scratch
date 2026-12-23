# Design

## Goal

Teach the `mutable-references` concept: values that change, and what it means to share one.

## Learning objectives

- Make, read and change a reference.
- Tell a reference from its content.
- Change a reference that is an argument, so that the caller sees it.
- Know that two names can stand for the same reference.

## Out of scope

- When not to use a reference, which the introduction says, but no task practises.
- `Ref` and other kinds of mutable state.

## Concepts

- `mutable-references`: `IORef` and its functions.

## Prerequisites

- `io`: actions, `for_`, and `pure`.
- `monads`: `when`.

## Notes for maintainers

- Tasks 1, 2 and 4 follow `go/election-day`.
  Task 3 is new, and task 5 replaces the last task, which changes a Go map.
- The original's counter may be `nil`; an `IORef` always exists.
- The original has a function that reads the counter.
  Here it would be `readIORef` itself, so the tests use that directly.
- The last test in task 5 fails for a solution that reads both counters before it changes them.
