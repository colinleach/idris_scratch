# Design

## Goal

Teach the `dependent-pairs` concept: a value together with a second one whose type mentions it.

## Learning objectives

- Know when the length of a result cannot be part of an ordinary type.
- Make a dependent pair, and let Idris find its first part.
- Take a dependent pair apart, also the result of a recursive call.
- Use a library function that returns one.

## Out of scope

- `DPair`, `Exists` and `Subset`, and dependent records, which only the concept's `about.md` covers.

## Concepts

- `dependent-pairs`: `(n ** Vect n a)`.

## Prerequisites

- `fin`: not used, but it comes first since it is the easier way to use a length.
- `vectors`: decks.

## Notes for maintainers

- Tasks 1 to 3 come from `javascript/elyses-transformative-enchantments`, in another order, and tasks 4 to 6 are new.
  The tricks of the original that keep the size, or that use positions, are left out.
