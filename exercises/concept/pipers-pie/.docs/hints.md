# Hints

## General

- The library documentation describes [`Nat`][ref-api-nat] and its constructors.
- The [Natural Numbers concept][concept-natural-numbers] shows how to match on `Z` and `S k`.

## 1. Factorial

- Decide what the answer is for `Z`.
- For `S k`, the factorial of `k` is nearly the answer: only one factor is missing.

## 2. Double factorial

- Each step makes the number smaller by 2, and a pattern can take off two at once.
- Then two numbers are left without a next step, and both have the same answer.

## 3. Calculate π

- A function of its own for one term, and another for the sum of the terms, keep each step short.
- The factorials are natural numbers, and the terms are not, so [convert][concept-numbers] both factorials before you divide.
- The sum up to `S k` is the sum up to `k`, with one more term.
- Double the total only once, at the end.

## 4. Show how π gets better

- The function from task 3 gives each element of the list.
- `::` adds an element at the front of a list, but here the new one belongs at the end.
  The [Lists concept][concept-lists] shows an operator that joins two lists.

[concept-lists]: https://exercism.org/tracks/idris/concepts/lists
[concept-natural-numbers]: https://exercism.org/tracks/idris/concepts/natural-numbers
[concept-numbers]: https://exercism.org/tracks/idris/concepts/numbers
[ref-api-nat]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Types.html#Prelude.Types.Nat
