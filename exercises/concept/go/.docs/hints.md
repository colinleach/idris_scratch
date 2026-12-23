# Hints

## General

- The Idris documentation has a section about [monads and `do` notation][ref-docs-do].
- The [Monads concept][concept-monads] shows how to connect steps that can fail.
- You never have to match on a `Left` just to pass it on.

## 1. Look into the bowl

- `when` runs a step only if a condition is true.
- The last line of a `do` block has to be an `Either`, too.

## 2. Apply two rules

- One operator passes the value in a `Right` to the next function.

## 3. Apply all the rules

- Write one line for each function in a `do` block, and give each result a name.
- The function that cannot fail gives an ordinary value, so it needs another kind of line.
- The [Records concept][concept-records] shows how to change one field, here the player.

## 4. Report an error

- This time the `Left` matters, so match on the result of the turn, as in the [Either concept][concept-either].
- The game from before the turn is still there, because nothing can change it.

## 5. Replay a game

- With no turns left, the game stays as it is.
- Otherwise, play one turn, and then the rest of them with its result.

[concept-either]: https://exercism.org/tracks/idris/concepts/either
[concept-monads]: https://exercism.org/tracks/idris/concepts/monads
[concept-records]: https://exercism.org/tracks/idris/concepts/records
[ref-docs-do]: https://idris2.readthedocs.io/en/latest/tutorial/interfaces.html#monads-and-do-notation
