# Hints

## General

- The library documentation describes the interface [`DecEq`][ref-api-deceq].
- The [Decidable Equality concept][concept-decidable-equality] shows how to implement it, and how to use its proofs.

## 1. Compare eyes

- There are two colors, so there are four pairs of them.
- For a pair of equal values, the proof is the same as for any equation that Idris can work out.
- For the other pairs, a proof that they are equal is impossible, and there is a short way to write this.

## 2. Compare shapes

- This is longer than the first task, but not harder: there are nine pairs.
- `_` does not help here, since Idris has to see which two values a proof is about.

## 3. Compare faces

- Compare the two parts one after the other, or both at once with a tuple.
- The proofs are not needed, only whether there is a `Yes`.

## 4. Open the door

- `enter` needs a proof that both shapes are equal, and one of the two answers of `decEq` has it.
- The [Proof Arguments concept][concept-proof-arguments] shows how Idris finds a proof by itself.

## 5. Accept a code

- Compare two numbers here, not two vectors: the `n` in braces is one of them.
- A `Vect n Nat` becomes a `Vect 4 Nat` once Idris knows that `n` is 4, so match on the proof itself.

[concept-decidable-equality]: https://exercism.org/tracks/idris/concepts/decidable-equality
[concept-proof-arguments]: https://exercism.org/tracks/idris/concepts/proof-arguments
[ref-api-deceq]: https://idris-lang.github.io/Idris2/base/docs/Decidable.Equality.html
