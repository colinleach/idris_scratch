# Hints

## General

- The Idris documentation has a chapter about [proving theorems][ref-docs-proofs].
- The [Equality Proofs concept][concept-equality-proofs] shows a tool for each of these claims.
- Leave the hole where it is and ask for its type with `:t`, to see what still has to be proved, and which proofs you have.

## 1. Read the first numeral

- Idris can work out both sides of this equation.

## 2. Turn a tile twice

- As long as the tile is not known, Idris cannot work out how it looks after a turn.
- There are only two tiles, so prove the claim for each of them.

## 3. Weigh two things

- One tool applies a function to both sides of an equation.

## 4. Follow the trail

- One tool joins two equations if the right side of the first is the left side of the second.
- One of your two equations is the wrong way round for this, and another tool can turn it round.

## 5. Count the marks

- Match on the number, as `marks` does.
- For a number that is not `0`, the recursive call proves the claim for one mark fewer.
- Both sides then need an `S` in front.

## 6. Change a label

- One construct replaces one side of an equation by the other in the type that is wanted, which is the type of the result.
- It replaces the left side by the right side, so look at which of the two numbers is in the type of the result.

[concept-equality-proofs]: https://exercism.org/tracks/idris/concepts/equality-proofs
[ref-docs-proofs]: https://idris2.readthedocs.io/en/latest/tutorial/theorems.html
