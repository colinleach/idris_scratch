# Design

## Goal

Teach the `interfaces` concept: implementing an interface for one's own types, and using it through a constraint.

## Learning objectives

- Read the definition of an interface.
- Use its methods in a function with a constraint.
- Write implementations, with and without the default definition of a method.
- Implement `Show` and `Eq`.

## Out of scope

- Declaring an interface: it is given, since the tests need it to compile.
  The introduction shows how it is done.
- Extending an interface, named implementations, and implementations with constraints of their own.

## Concepts

- `interfaces`: interfaces, implementations, constraints and default methods.

## Prerequisites

- `generics`: the type variable in `sayHello`.
- `records`: the type for passports.

## Notes for maintainers

- `go/airport-robot` has tasks 1 to 3.
  Tasks 4 to 6 are new: they need a default method, `Show` and `Eq`.
- The implementations have to be in the stub, since the tests do not compile without them.
- The REPL shows `á` as `\225`, which the instructions explain; the tests compare the strings themselves.
