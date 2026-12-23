# Hints

## General

- The Idris documentation has a section about [checking totality][ref-docs-totality].
- The [Totality concept][concept-totality] shows how fuel limits the number of steps of a function.
- The stub already imports [`Data.Nat`][ref-api-data-nat], which `div` and `mod` on `Nat` need.
- If the message is that a function `is not total`, look for a recursive call in which no argument is a part of what was matched.

## 1. Add the digits

- `mod` gives the last digit of a number, and `div` gives the number without it.
- The result of `div` is calculated, so Idris does not see that it is smaller.
  A function of your own, with one more parameter for the fuel, can do the work.
- Think of a number of steps that is always enough.

## 2. Write a number in binary

- This has the same form as task 1, but the result is a list, and the last digit goes at the end of it.
- A number below 2 is its own only digit.

## 3. Find the greatest common divisor

- The second number gets smaller in every step.
- A pattern can tell a second number that is `0` from one that is not.

## 4. Find the highest landing

- This time, the fuel is a parameter already.
- The explorers may be on the floor when their steps run out, so think about the order of the equations.
- A function of its own for the next landing keeps the main one short.
- The rest of the way may have no answer, as in the [Maybe concept][concept-maybe].
  If it has one, compare it with the landing where you are.

[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[concept-totality]: https://exercism.org/tracks/idris/concepts/totality
[ref-api-data-nat]: https://idris-lang.github.io/Idris2/base/docs/Data.Nat.html
[ref-docs-totality]: https://idris2.readthedocs.io/en/latest/tutorial/theorems.html#totality-checking
