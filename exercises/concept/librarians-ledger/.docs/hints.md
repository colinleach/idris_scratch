# Hints

## General

- The library documentation describes [`foldl` and `foldr`][ref-api-foldable], which work on more than lists.
- The [Folds concept][concept-folds] shows how to choose the first value of the accumulator.
- For each task, ask what you have to remember between one entry and the next: that is the accumulator.
- `total` and `partial` are words with a meaning of their own in Idris, so they cannot be names.

## 1. Calculate the balance

- The accumulator is the balance so far.
- An operator in parentheses can be passed to a fold like any other function.

## 2. Protect the balance

- Only the step from one balance to the next changes.
- `max` returns the larger of two numbers.

## 3. Find the largest entry

- An empty list has no largest entry, so deal with it first, as in the [Lists concept][concept-lists].
- In any other list, the first entry is a good start for the accumulator.
  Starting with 0 would be wrong for a list with only payments.

## 4. Find the highest balance

- There are two things to remember: the balance now, and the highest one so far.
  A tuple can hold both.
- A function for the step, in a `where`, is easier to read than a long anonymous function.
- At the end, only one part of the tuple is the answer.

## 5. Show the running balance

- The two things to remember are the balance now, and the list of balances so far.
- `::` puts the newest balance at the front, so think about the order at the end.

[concept-folds]: https://exercism.org/tracks/idris/concepts/folds
[concept-lists]: https://exercism.org/tracks/idris/concepts/lists
[ref-api-foldable]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Interfaces.html#Prelude.Interfaces.Foldable
