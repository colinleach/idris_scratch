# Hints

## General

- The Idris documentation has a section about [records][ref-docs-records].
- The [Records concept][concept-records] shows how to make, read and update a record.

## 1. Create a coach

- The constructor of a record is a function, which takes the fields in order.

## 2. Create the stats of a team

- This works in the same way as the previous task.

## 3. Create a team

- A field that holds a record is given to the constructor like any other.

## 4. Replace the coach

- There is no need to write all the fields again: an update copies the team, with one field changed.

## 5. Add a win

- The wins are in a record inside the team's record, so there are two records to update.
- You can give the new stats a name first, as in the [Local Definitions concept][concept-local-definitions].
- The new number of wins depends on the old one, which you can read with dots.

## 6. Check for the same team

- `==` does not work on a new type, but it does on the strings, numbers and `Bool` values in the fields.
- A function of its own for comparing two coaches, and another for the stats, keep the main one short.

## 7. Decide whether to root for a team

- The [Booleans concept][concept-booleans] shows how to join conditions of which only one has to be true.
- `formerPlayer` is already a `Bool`, so there is nothing to compare it with.

[concept-booleans]: https://exercism.org/tracks/idris/concepts/booleans
[concept-local-definitions]: https://exercism.org/tracks/idris/concepts/local-definitions
[concept-records]: https://exercism.org/tracks/idris/concepts/records
[ref-docs-records]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#records
