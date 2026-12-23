# Design

## Goal

Teach the `records` concept: grouping named values in a type of one's own.

## Learning objectives

- Read a `record` declaration, including a field that is a record too.
- Make a record with its constructor.
- Read fields, also of a record inside another.
- Copy a record with one field changed, also inside another.
- Compare records field by field.

## Out of scope

- Declaring a record: the types are given, since the tests need them to compile.
  The introduction shows how it is done.
- `$=` and nested updates in one step, which only the concept's `about.md` covers.
- `==` for a new type, which needs the `interfaces` concept.

## Concepts

- `records`: `record` declarations, constructors, projections and updates.

## Prerequisites

- `lists` and `tuples`: not used, but the concept's place in the syllabus follows them.
- `data-types`: constructors.
- `booleans` and `conditionals`: the rules of task 7.

## Notes for maintainers

- The first task of `fsharp/bandwagoner` defines the types, which are given here.
  Task 5 is not in the original: it updates a record inside a record.
- The tests compare records as strings, so that students need no `Eq` or `Show`, and may still add them.
