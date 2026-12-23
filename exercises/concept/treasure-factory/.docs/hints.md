# Hints

## General

- The Idris documentation has a section about [dependent data types][ref-docs-dependent].
- The [Indexed Types concept][concept-indexed-types] shows functions that accept only one state of a door.
- The type of the argument says which constructor it must have, so one equation is often enough.
- `open` is a keyword of Idris, so it cannot be the name of a parameter.
  The message is only `Couldn't parse declaration.`

## 1. Lock a chest

- The result type leaves only one constructor to choose from.

## 2. Unlock a chest

- The pattern gives you the password and the treasure.
- The result is a `Maybe`, as in the [Maybe concept][concept-maybe].

## 3. Check a chest

- The password is needed for the check, but not in the result.

## 4. Sell a chest

- The two parts of the chest belong into the string in the other order.

## 5. Describe any chest

- This is the only function that needs an equation for each constructor.

## 6. Do everything at once

- Start with an open chest, and use your functions from tasks 1, 3 and 4.
- One of the steps gives a `Maybe`, so match on its result.
- If you leave out a step, the compiler complains.

[concept-indexed-types]: https://exercism.org/tracks/idris/concepts/indexed-types
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[ref-docs-dependent]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#dependent-types
