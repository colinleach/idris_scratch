# Hints

## General

- The library documentation describes `take`, `takeBefore`, `head` and `tail` in [the prelude][ref-api-prelude-types], and more functions for streams in [`Data.Stream`][ref-api-data-stream].
- The [Streams concept][concept-streams] shows how to make a stream, and how to take elements from it.

## 1. Add up two numbers, again and again

- A stream is built with `::`, and has no last element.
- The rest of the stream is one of the same kind, with other first numbers.
- Put the recursive call directly after the `::`, or Idris does not accept the function as total.

## 2. Define the Lucas numbers

- You already have a function that does this for any two first numbers.

## 3. Generate some of them

- One function turns the first elements of a stream into a list.

## 4. Stop at a limit

- One function takes elements until a condition is true.
- The first number that is too large is the first one that you do not want.

## 5. Look for a pattern

- `head` and `tail` give the first number, and the stream after it.
  Together, they also give the second number.
- `/` is only for `Double`, so the numbers need a conversion, as in the [Numbers concept][concept-numbers].
- The other ratios are those of the rest of the stream.

[concept-numbers]: https://exercism.org/tracks/idris/concepts/numbers
[concept-streams]: https://exercism.org/tracks/idris/concepts/streams
[ref-api-data-stream]: https://idris-lang.github.io/Idris2/base/docs/Data.Stream.html
[ref-api-prelude-types]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Types.html
