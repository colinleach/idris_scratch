# Hints

## General

- The Idris documentation has a section about [types as values][ref-docs-types].
- The [Type-Level Functions concept][concept-type-level-functions] shows functions whose types depend on an argument.
- Match on the sensor first.
  Before that, Idris does not know what type a reading has.
- If the message is only `Couldn't parse declaration.`, a parameter may have the name of a keyword, such as `open`.

## 1. Know the ideal

- Write one equation for each sensor, and look up the type of its reading in `Reading`.

## 2. Display a reading

- For the temperature, there are two cases.
- The sign `°` can be typed as it is.

## 3. Check a reading

- Each sensor needs a comparison of its own, or none at all.

## 4. Report a reading

- You do not have to match on the sensor here, since your other two functions do it.

## 5. Expect the worst

- `max` works for two readings of type `Double`, but not for the two `Maybe` values as you need it.
- For two `Bool` values, an operator says whether at least one of them is `True`.

## 6. Monitor a machine

- `Machine` is another name for a tuple, so a pattern can take it apart, as in the [Tuples concept][concept-tuples].

[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[concept-type-level-functions]: https://exercism.org/tracks/idris/concepts/type-level-functions
[ref-docs-types]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#first-class-types
