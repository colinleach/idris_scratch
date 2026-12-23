# Hints

## General

- The Idris documentation has a section about [`case`][ref-docs-case].
- The [Pattern Matching concept][concept-pattern-matching] shows how to write several equations for one function.
- If the message is that a function `is not covering`, some value fits none of the patterns.

## 1. Calculate the value of a card

- Write one equation for each card in the table.
  They replace the single equation in the stub, below the same type signature.
- One pattern fits every card that you did not list.

## 2. Name a hand

- Two of the names belong to a single number, and the others to a range.
- A pattern cannot describe a range of numbers.
  Use a name as the last pattern, and compare it on the right-hand side, as in the [Conditionals concept][concept-conditionals].

## 3. Decide what to do in the first turn

- You already have functions that find the value of each card, and the name of the hand.
- Match on the name of the hand.
  For some names, the result also depends on the dealer's card.
- The value of the dealer's card is needed more than once, so give it a name, as in the [Local Definitions concept][concept-local-definitions].

[concept-conditionals]: https://exercism.org/tracks/idris/concepts/conditionals
[concept-local-definitions]: https://exercism.org/tracks/idris/concepts/local-definitions
[concept-pattern-matching]: https://exercism.org/tracks/idris/concepts/pattern-matching
[ref-docs-case]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#case-expressions
