# Design

## Goal

Teach the `equality-proofs` concept: claims as types, and proofs that the compiler checks.

## Learning objectives

- Prove a claim by letting Idris work out both sides.
- Prove a claim for every value of a small type.
- Use `cong`, `sym` and `trans`.
- Prove a claim about every number by induction.
- Use a proof to change the type of a vector.

## Out of scope

- Claims other than equations, which belong to the `proof-arguments` concept.
- Stating a claim: all of them are given, since the tests need them to compile.
- Proofs about arithmetic from `Data.Nat`.

## Concepts

- `equality-proofs`: `=`, `Refl` and the tools for equations.

## Prerequisites

- `totality`: `%default total` in the stub.
- `vectors`: the shelves in task 6.
- `recursion` and `natural-numbers`: the proof in task 5.

## Notes for maintainers

- `lean/arbiters-door` is part of a longer story, so this version has an opening of its own.
  Task 1 comes from there.
  The others are new, since Lean's exercise is about logic with "and", "or" and "for all".
- A wrong proof does not compile, so it gives `error`.
  The tests can only find out whether a proof is still a hole, by passing it to a function that Idris does not inline.
  They miss a hole that is an argument of `cong`, `sym` or `trans`, as in `cong S ?rest`, since the proofs there are erased.
- `relabel` can also be solved by matching on `Refl`, which only the `decidable-equality` concept teaches.
