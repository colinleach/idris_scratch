# Hints

## General

- The Idris documentation has a section about [functors and applicatives][ref-docs-applicative].
- The [Applicatives concept][concept-applicatives] shows how to call a function whose arguments may be missing.

## 1. Share the cage

- An operator in parentheses is a function with two arguments.
- One operator goes after the function, and another between the arguments.

## 2. Collect the faults

- There are two arguments with two constructors each, so there are four cases.
- Only one of the four has both a function and a value.
- When both sides have faults, two lists have to become one.

## 3. Check a manifest

- `MkManifest` is a function with three arguments.
- This has the same form as the first task, with one argument more, and your `<*>` collects the faults.

## 4. Check the crew

- One function applies a check to every element of a list, and works with your applicative, too.
- An entry is a tuple, so a function that takes one apart is needed, as in the [Tuples concept][concept-tuples].

[concept-applicatives]: https://exercism.org/tracks/idris/concepts/applicatives
[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[ref-docs-applicative]: https://idris2.readthedocs.io/en/latest/tutorial/interfaces.html#functors-and-applicatives
