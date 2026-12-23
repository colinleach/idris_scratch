# Hints

## General

- The Idris documentation has a section about [laziness][ref-docs-laziness].
- The [Laziness concept][concept-laziness] shows functions that build and read a scroll.
- Idris converts between a `Lazy` value and an ordinary one by itself, so you can write your functions as if the scroll were an ordinary type.

## 1. Read what shows

- Write one equation for each constructor.
- The number from the tables is worked out only in an equation that uses it.

## 2. Turn the crank

- There are three cases: a blank scroll, no turns left, and at least one turn left.
- One turn takes away the first line of the scroll.

## 3. Set the pegs

- Deal with an empty list of pegs first.
- A local function can go through the pegs, and start again with the full list when there are none left.
  The [Local Definitions concept][concept-local-definitions] shows how it can use the arguments of the outer function.

## 4. Couple two drums

- Only the case with two lines gives a line.
- The rest of the new scroll is the sum of the two rests.

## 5. Wait for a large number

- A local function with one more argument can count the turns.

[concept-laziness]: https://exercism.org/tracks/idris/concepts/laziness
[concept-local-definitions]: https://exercism.org/tracks/idris/concepts/local-definitions
[ref-docs-laziness]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#laziness
