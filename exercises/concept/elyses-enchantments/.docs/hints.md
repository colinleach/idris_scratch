# Hints

## General

- The library documentation describes the functions in [`Data.Vect`][ref-api-vect].
- The [Vectors concept][concept-vectors] shows how the length of a vector changes in a type.
- If the compiler reports a mismatch between two lengths, a card may have been lost, or added by mistake.
  It may also be that Idris cannot see that two lengths are equal, or that a deck is not empty.

## 1. Look at the top card

- One function from the library gives the first element, or you can use a pattern.

## 2. Add a card to the top

- The top card is the first element, so there is an operator for this.

## 3. Remove the top card

- One function from the library gives everything after the first element.

## 4. Swap the two top cards

- One pattern can give names to the first two cards and to the rest.
- The type says that there are at least two cards, so no other case is needed.

## 5. Add a card to the bottom

- `deck ++ [card]` has the right cards, but its length is `n + 1`, and Idris does not see by itself that this is the same as `S n`.
  The message is `Can't solve constraint between: plus n 1 and S n.`, where `plus` is the function behind `+`.
- Use recursion instead: in an empty deck, the new card is the only one.
  The [Recursion concept][concept-recursion] shows how to keep the first element, and change the rest.

## 6. Remove the bottom card

- A deck with exactly one card is the simplest case.
- In any other case there are at least two cards, and the first one stays.
- The type of the recursive call needs a deck that is not empty, so its pattern has to show a second card.

## 7. Compare two decks

- One function combines two vectors of the same length, element by element, and an operator can be the function that it uses.

[concept-recursion]: https://exercism.org/tracks/idris/concepts/recursion
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[ref-api-vect]: https://idris-lang.github.io/Idris2/base/docs/Data.Vect.html
