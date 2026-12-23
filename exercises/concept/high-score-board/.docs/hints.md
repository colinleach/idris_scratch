# Hints

## General

- The library documentation describes all the functions in [`Data.SortedMap`][ref-api-sortedmap].
- The [Maps concept][concept-maps] shows the most important ones.
- A map never changes, so every function returns a new board.

## 1. Create a new board

- A map can be made from a list of pairs.

## 2. Add a player

- One function from the library does this.
  Look at the order of its arguments.

## 3. Remove a player

- One function does this, too, and it accepts a key that is not in the map.

## 4. Increase a score

- There is a function that changes the value for a key, and does nothing if the key is not there.
- It needs to know how to turn the old score into the new one, so give it a function.

## 5. Give the Monday bonus

- The same change is made to every value, as with the elements of a list in the [Higher-Order Functions concept][concept-higher-order-functions].

## 6. Look up a score

- Looking up a key gives a `Maybe`, since the key may not be there.
- The [Maybe concept][concept-maybe] shows ways to replace a missing value.

## 7. Count the games of a day

- The [Folds concept][concept-folds] shows how to go through a list with an accumulator, which can be a board.
- For each game, you need the player's score so far, and the function from task 6 returns 0 for somebody new.

[concept-folds]: https://exercism.org/tracks/idris/concepts/folds
[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[concept-maps]: https://exercism.org/tracks/idris/concepts/maps
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[ref-api-sortedmap]: https://idris-lang.github.io/Idris2/base/docs/Data.SortedMap.html
