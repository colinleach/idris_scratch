# Hints

## General

- The [Chars concept][concept-chars] shows how to go from a string to a list of characters, and back.
- The library documentation lists the [functions for characters][ref-api-types].
- A character has single quotes, and a string has double quotes.

## 1. Replace the hyphens

- The result has one character for each character of the name, so this is work for one of the functions of the [Higher-Order Functions concept][concept-higher-order-functions].
- The function for one character returns it unchanged, unless it is a hyphen.

## 2. Remove the whitespace

- You want to keep some characters, and leave out the others.
- `not` turns a `Bool` into its opposite, as the [Booleans concept][concept-booleans] shows.

## 3. Convert camel case to snake case

- One character can become two, so let the function for it return a string.
- `concat` joins the strings again.

## 4. Check if a character is allowed

- There is a function that recognizes small letters.
- The other two characters can be patterns, or be compared with `==`.

## 5. Clean a name

- Use the functions from the other tasks, one after the other, in the order of the instructions.
- `let` can name the result of each step.

[concept-booleans]: https://exercism.org/tracks/idris/concepts/booleans
[concept-chars]: https://exercism.org/tracks/idris/concepts/chars
[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[ref-api-types]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Types.html
