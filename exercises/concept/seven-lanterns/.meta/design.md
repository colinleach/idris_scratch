# Design

## Goal

Teach the `fin` concept: positions that always exist.

## Learning objectives

- Read, replace and update an element of a vector at a position.
- Move round a ring of positions.
- Convert an ordinary number to a position, which can fail.

## Out of scope

- Proofs that a number is small enough.
- Arithmetic on `Fin`, which only the concept's `about.md` covers.

## Concepts

- `fin`: `Fin`, `index`, `replaceAt`, `updateAt` and `natToFin`.

## Prerequisites

- `vectors`: the ring of offerings.
- `maybe`: the result of a conversion.

## Notes for maintainers

- `lean/seven-lanterns` is part of a longer story, so this version has an opening of its own.
- Tasks 4 and 6 are new.
- The tests contain a `failing` block, which checks that there is no eighth lantern.
