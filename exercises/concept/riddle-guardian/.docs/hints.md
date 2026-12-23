# Hints

## General

- The Idris documentation has a section about [`IO`][ref-docs-io].
- The [IO concept][concept-io] shows how to put actions together, and how to use an action that is an argument.
- `say "text"` is an action, and so is `listen`, without an argument.

## 1. Welcome the travelers

- One function carries out an action for each element of a list.
- The last line is said once, after all the others.

## 2. Hear an answer

- First get the line out of the action, and then work on an ordinary string.
- `trim` from `Data.String`, which the stub imports, removes the spaces around a string.
- The result has to be an action again.

## 3. Check an answer

- The answer is in lower case already, and the expected one may not be.

## 4. Ask a riddle

- Use your functions from tasks 2 and 3.
- The answer is the result of an action, but whether it is right is an ordinary value, so the two need different kinds of lines.
- A `do` block ends with the action that gives the result.

## 5. Run the trial

- One function carries out an action for each element of a list, and collects the results.
- With a list of `Bool` values, the score is the number of those that are `True`.

[concept-io]: https://exercism.org/tracks/idris/concepts/io
[ref-docs-io]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#i-o
