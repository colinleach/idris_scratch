# Design

## Goal

Teach the `list-comprehensions` concept: describing a list by how its elements are made.

## Learning objectives

- Write a range with a step.
- Write a comprehension with two generators, and know the order of its results.
- Take pairs apart in a generator.
- Leave out elements with a condition.
- Name a value with `let` in a comprehension.

## Out of scope

- Ranges without an end, which belong to the `streams` concept.
- Comprehensions as a form of `do`, which belongs to the `monads` concept.

## Concepts

- `list-comprehensions`: ranges, generators, conditions and `let`.

## Prerequisites

- `tuples`: pairs and their patterns.
- `higher-order-functions`: not used, but comprehensions are another way to do what `map` and `filter` do.
- `string-formatting`: the descriptions of the outfits.

## Notes for maintainers

- Task 1 is not in `elixir/boutique-suggestions`: it needs a range.
- `records` is not a prerequisite, so the clothes are pairs, with only the values that each task needs.
- The results are strings, since Idris prints longer tuples as nested pairs, which would be hard to read.
