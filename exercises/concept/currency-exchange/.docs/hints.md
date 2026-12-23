# Hints

## General

- The Idris documentation has a section about the [types of number][ref-docs-primitive].
- The type signatures say which arguments and results are `Integer`, and which are `Double`.
- If the message is `Mismatch between: Integer and Double.`, a number of one type is used where the other is needed.
- If the message is `Can't find an implementation for Fractional Integer.`, `/` is used on an `Integer`, or its result is needed as one.
  Convert the numbers first, and divide afterwards.
- A function that you wrote for an earlier task can be called in a later one.

## 1. Estimate the value after exchange

- Each unit of foreign currency costs the exchange rate, so find how many times the rate fits into the budget.

## 2. Calculate the money left after an exchange

- What is left is the difference between what you had and what was taken.

## 3. Calculate the value of the bills

- Every bill has the same value, so this is a single multiplication.

## 4. Calculate the number of bills

- The amount is a `Double` and the denomination is an `Integer`, so one of them has to be converted, as the [Numbers concept][concept-numbers] shows.
- Dividing whole numbers has a [function of its own][ref-api-num], since `/` is only for `Double`.

## 5. Calculate the leftover amount

- You need the remainder of a division.

## 6. Calculate the value of the bills after the fee

- First work out the rate including the fee.
  This can be a function of your own, above `exchangeableValue`, with its own type signature.
- The spread is an `Integer`, so convert it before you divide it by 100.
- Then your functions from tasks 1, 4 and 3 do the rest, one after another.
- An argument that is itself a function call needs parentheses.

[concept-numbers]: https://exercism.org/tracks/idris/concepts/numbers
[ref-api-num]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Num.html
[ref-docs-primitive]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#primitive-types
