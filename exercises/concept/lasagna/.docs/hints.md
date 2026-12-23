# Hints

## General

- The Idris documentation has a chapter about [types and functions][ref-docs-types-and-functions].
- The [Basics concept][concept-basics] shows how to define a value and a function, and how one function can use a name defined above it.
- Each name that starts with `?` is a [hole][ref-docs-holes]: replace all of it, including the `?`, with your own code.
- The type signatures are already written, and do not need to change.

## 1. Define the expected oven time in minutes

- This is a value with no parameters, so all that is missing is the number after the `=`.

## 2. Calculate the remaining oven time in minutes

- Subtract the time already spent from the expected time.
- You can use the name from task 1, rather than writing the same number again.

## 3. Calculate the preparation time in minutes

- Every layer takes the same time, so multiply.

## 4. Calculate the total working time in minutes

- The total has two parts, which you add together.
- You already have a function that works out one of the parts.
- To [call a function][ref-docs-functions], write its name and then its arguments, with spaces between them and no commas.
- A function call comes before any operator, so it needs no parentheses around it here.

[concept-basics]: https://exercism.org/tracks/idris/concepts/basics
[ref-docs-functions]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#functions
[ref-docs-holes]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#holes
[ref-docs-types-and-functions]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html
