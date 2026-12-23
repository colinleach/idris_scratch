# Hints

## General

- The Idris documentation has a section about [default arguments][ref-docs-default].
- The [Implicit Arguments concept][concept-implicit-arguments] shows how to use them, and how to pass them by name.
- The name of a default argument can be used on the right-hand side, although it does not appear on the left.

## 1. Calculate the preparation time

- Every layer takes the same time.
- The length of a list is a `Nat`, and the time is an `Integer`, so one of them needs a conversion, as in the [Numbers concept][concept-numbers].

## 2. Choose a cooking style

- There is no argument on the left of the `=` to match on, but `case` works for any value.

## 3. Calculate the remaining time in the oven

- You already have a function that finds the expected time.
- If you call it without a style, it uses its own default, and not the style that your caller chose.
  So pass on the style by name.

## 4. Split the leftovers

- Both numbers of containers are ordinary integers inside the function.

## 5. Describe the leftovers

- The [Maybe concept][concept-maybe] shows how to match on `Just` and `Nothing`, and a pattern can also contain a number.
- The function from task 4 does the calculation, and needs both numbers of containers.

[concept-implicit-arguments]: https://exercism.org/tracks/idris/concepts/implicit-arguments
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[concept-numbers]: https://exercism.org/tracks/idris/concepts/numbers
[ref-docs-default]: https://idris2.readthedocs.io/en/latest/tutorial/miscellany.html#default-implicit-arguments
