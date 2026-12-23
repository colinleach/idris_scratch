# Hints

## General

- The [Recursion concept][concept-recursion] shows the form of a function that goes through a list.
- If the tests take too long, or the only message is `Killed`, look for a recursive call on something that is not smaller.
- `total` is a word with a meaning of its own in Idris, so it cannot be the name of a function or a parameter.
  The message is only `Couldn't parse declaration.`

## 1. Check how many birds visited today

- Match the empty list and a list with a first element separately, as in the [Lists concept][concept-lists].
- A pattern with `::` needs parentheses.
- The result is a `Maybe`, so the count needs a `Just`.
- `head'` does the same, but only after `import Data.List`.

## 2. Increment today's count

- `::` puts a new first element in front of the rest.
- Decide what the result is for an empty list.

## 3. Check if there was a day with no birds

- Think about what the answer is for an empty list.
- As soon as you find a day with no birds, you know the answer.
- Otherwise, the answer depends on the rest of the list.

## 4. Calculate the total number of birds

- The base case is the total of an empty list.
- If you knew the total of the rest of the list, what would you do with the first count?

## 5. Count the busy days

- Whether a day is busy or not, the rest of the list still has to be counted.

## 6. Fix the counts

- The result is a list, so the base case gives a list too.
- Each step puts one fixed count in front of the fixed rest.

[concept-lists]: https://exercism.org/tracks/idris/concepts/lists
[concept-recursion]: https://exercism.org/tracks/idris/concepts/recursion
