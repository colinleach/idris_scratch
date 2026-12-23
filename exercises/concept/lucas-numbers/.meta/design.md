# Design

## Goal

Teach the `streams` concept: sequences without an end, and total functions that make them.

## Learning objectives

- Make a stream with a function that carries along what the next element depends on.
- Take elements from a stream, by number or up to a condition.
- Turn one stream into another.
- Know that a function that makes a stream can be total.

## Out of scope

- `iterate`, `repeat` and `cycle`, which the introduction covers, but no task needs.
- Infinite processes.

## Concepts

- `streams`: `Stream` and corecursion.

## Prerequisites

- `laziness`: why a stream does no harm.
- `totality`: the word `total` in the stub.
- `numbers`: `cast` in task 5.

## Notes for maintainers

- `elixir/lucas-numbers` has guards and base cases in its first tasks.
  Tasks 1, 4 and 5 are new, and task 3 is the original's function.
- `takeBefore` is not total, so `lucasUpTo` cannot be.
- The tests cannot tell whether a student deletes `total`.
