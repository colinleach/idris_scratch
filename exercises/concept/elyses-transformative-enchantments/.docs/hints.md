# Hints

## General

- The Idris documentation has a section about [dependent pairs][ref-docs-dpair].
- The [Dependent Pairs concept][concept-dependent-pairs] shows how to make one, and how to take it apart.
- You never have to calculate a size yourself: Idris can work it out from the vector.

## 1. Double every card

- One function applies another function to every element, and keeps the length, as in the [Vectors concept][concept-vectors].

## 2. Keep only the twos

- `Data.Vect` has a function that keeps only the elements that fit a condition, and returns a dependent pair.

## 3. Copy every three

- Use recursion, with an empty deck as the simplest case.
- The recursive call returns a pair, and you need only its second part.
- The two results of an `if` can have different sizes, since each of them is a pair of its own.

## 4. Make a deck

- This has the same form as the previous task, but nothing has to be decided about a card.
- `Data.Vect` also has a function that makes a vector from a list, if you would rather look for it.

## 5. Describe a deck

- A pattern gives you both the size and the cards.

## 6. Join two decks

- Take both pairs apart first.
- One operator joins two vectors, and Idris works out the new length.

[concept-dependent-pairs]: https://exercism.org/tracks/idris/concepts/dependent-pairs
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[ref-docs-dpair]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#dependent-pairs
