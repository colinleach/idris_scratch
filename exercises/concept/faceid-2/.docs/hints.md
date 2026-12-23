# Hints

## General

- The library documentation describes the interface [`DecEq`][ref-api-deceq].
- The [Decidable Equality concept][concept-decidable-equality] shows how to implement it, and how to use its proofs.

## 1. Compare shapes

- There are three shapes, so there are nine pairs of them.
- The implementation for `Eyes` shows both kinds of answer.
- `_` does not help here, since Idris has to see which two values a proof is about.

## 2. Compare faces

- Compare the two parts one after the other, or both at once with a tuple.
- The proofs are not needed, only whether there is a `Yes`.

## 3. Open the door

- `enter` needs two proofs, so there are two comparisons, and each `Yes` has one of the proofs.
- It may help to take both faces apart with a pattern first, to have names for their parts.
- The [Proof Arguments concept][concept-proof-arguments] shows how Idris finds a proof by itself.

## 4. Check a code

- `==` compares two vectors only if their types have the same length.
- Compare two numbers first: the `n` in braces is one of them.
- Once Idris knows that `n` is 4, both vectors have the same type, so match on the proof itself.

[concept-decidable-equality]: https://exercism.org/tracks/idris/concepts/decidable-equality
[concept-proof-arguments]: https://exercism.org/tracks/idris/concepts/proof-arguments
[ref-api-deceq]: https://idris-lang.github.io/Idris2/base/docs/Decidable.Equality.html
