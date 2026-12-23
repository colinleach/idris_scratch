# Hints

## General

- The library documentation describes the claims in [`Data.Nat`][ref-api-nat] and [`Data.So`][ref-api-so].
- The [Proof Arguments concept][concept-proof-arguments] shows how to ask for a proof, and how to get one.
- A function that asks for a proof does not have to do anything with it.

## 1. Cross the bridge

- The load is an ordinary number, and can be shown like any other.

## 2. Step on the scale

- An `if` does not give a proof, and `cross` does not accept the load without one.
- One function compares two numbers, and answers with a proof.
- Idris finds the proof by itself in the branch where you have it.

## 3. Cross together

- The proof that you get is exactly the one that `cross` needs for the sum.

## 4. Call the first traveler

- The proof makes the empty list impossible, so one equation is enough.

## 5. Call anybody

- Once a pattern shows that there is a first name, Idris can see that the list is not empty.

## 6. Say the word

- The proof is only for the compiler here, too.

## 7. Try several words

- Use recursion: if the first word does not fit, look at the rest.
- For a condition that is a `Bool`, there is another function that answers with a proof.
- Its result is an `Either`, as in the [Either concept][concept-either], and the proof that you need is in the `Left`.
- The condition has to be written exactly as in the type of `answer`.

[concept-either]: https://exercism.org/tracks/idris/concepts/either
[concept-proof-arguments]: https://exercism.org/tracks/idris/concepts/proof-arguments
[ref-api-nat]: https://idris-lang.github.io/Idris2/base/docs/Data.Nat.html
[ref-api-so]: https://idris-lang.github.io/Idris2/base/docs/Data.So.html
