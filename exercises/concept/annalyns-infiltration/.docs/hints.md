# Hints

## General

- The library documentation describes [`Bool`][ref-api-bool] and the functions that work on it.
- The result of a boolean expression already is `True` or `False`, so a function can return it directly.
- The [Booleans concept][concept-booleans] shows where `not` needs parentheses.

## 1. Check if a fast attack can be made

- The result is the opposite of the argument, and there is a [function][ref-api-not] for that.

## 2. Check if the group can be spied upon

- It is enough for one of the three to be awake, so look for the operator that needs only one side to be `True`.

## 3. Check if the prisoner can be signaled

- Two conditions must both hold, and one of them is that somebody is *not* awake.

## 4. Check if the prisoner can be freed

- There are two separate ways to free the prisoner: work out each one, then combine them.
- Parentheses around each of the two ways make the result easier to read.

[concept-booleans]: https://exercism.org/tracks/idris/concepts/booleans
[ref-api-bool]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Basics.html#Prelude.Basics.Bool
[ref-api-not]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Basics.html#Prelude.Basics.not
