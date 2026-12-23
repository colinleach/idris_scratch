# Design

## Goal

Teach the `type-level-functions` concept: types that are worked out from a value.

## Learning objectives

- Read a function that returns a type, and a type synonym.
- Write functions whose result type, or whose later argument, depends on the first argument.
- Match on a value to find out a type.
- Pass on such an argument without matching on it.

## Out of scope

- Defining a function that returns a type: it is given, since the tests need it to compile.
  The introduction shows how it is done.
- Functions with a varying number of arguments.

## Concepts

- `type-level-functions`: `Type` as a result, and types that depend on an argument.

## Prerequisites

- `indexed-types`: not used, but it comes first since it is another way for a type to depend on a value.
- `maybe`, `booleans` and `tuples`: the types of the readings.

## Notes for maintainers

- `julia/factory-sensors` is about errors and logging.
  The story and the two limits are kept, but the tasks are new, and so is the sensor for the door.
