# Design

## Goal

Teach the `implicit-arguments` concept, through the form that is most useful by itself: default arguments.

## Learning objectives

- Read a signature with default arguments.
- Use an implicit argument in a definition.
- Pass an argument by name, also to pass on one's own.
- Know that a default is used when an argument is left out.

## Out of scope

- Writing a type argument such as `{a : Type}`, and named explicit arguments, which the introduction covers, but no task needs.
- `auto` implicits, which belong to the `proof-arguments` concept, and quantities.

## Concepts

- `implicit-arguments`: implicit and default arguments, and passing them by name.

## Prerequisites

- `generics`: not used, but type variables are implicit arguments.
- `data-types` and `maybe`: the style and the weight.
- `lists` and `numbers`: the layers, and `cast`.

## Notes for maintainers

- The stub gives all the signatures, since the tests need them to compile.
- Tasks 3 and 5 have tests that fail if a default argument is not passed on.
- The default time for a layer in task 1 is new, since a list needs no optional argument.
- The style of task 2 replaces the keywords of the original.
