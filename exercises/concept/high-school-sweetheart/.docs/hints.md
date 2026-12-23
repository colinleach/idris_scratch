# Hints

## General

- Wikipedia has an article about [function composition][wiki-composition].
- The [Function Composition concept][concept-function-composition] shows what a step in a pipeline can be.
- The stub already imports the module [`Data.String`][ref-api-data-string].

## 1. Get the first letter of a name

- One function removes the spaces around a string, and another takes a part of a string, as the [Strings concept][concept-strings] shows.
- A function that has all its arguments except the string is a step in a pipeline.

## 2. Turn the letter into an initial

- The function from task 1 can be the first step.
- Adding something at the end of a string is a step too, if you write it as an operator section.

## 3. Find the initials of a full name

- Turn the full name into a list of names first.
- The function from task 2 works on each of them.
- At the end, join the list again.

## 4. Put the initials into the heart

- Build the line of text first, and pass it to `heart`.
- `$` saves the parentheses around a long argument.

[concept-function-composition]: https://exercism.org/tracks/idris/concepts/function-composition
[concept-strings]: https://exercism.org/tracks/idris/concepts/strings
[ref-api-data-string]: https://idris-lang.github.io/Idris2/base/docs/Data.String.html
[wiki-composition]: https://en.wikipedia.org/wiki/Function_composition_(computer_science)
