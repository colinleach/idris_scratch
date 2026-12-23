# Hints

## General

- The library documentation describes [`Either`][ref-api-either].
- The [Either concept][concept-either] shows how to return and match a `Left` and a `Right`.
- In `Either Rule String`, the `Left` holds a rule, and the `Right` a string.

## 1. Check the length

- The [Strings concept][concept-strings] shows how to find the length of a string.
- Both results have to be wrapped, one in `Left` and the other in `Right`.

## 2. Check all the rules

- The function from task 1 checks the first rule.
  If it returns an error, that is the answer.
- The other rules can be checked one after another, with `else if`.
- To ask a question about the characters of a string, turn it into a list first, as in the [Chars concept][concept-chars].
- A symbol is a character that is an element of a certain list.

## 3. Hide the password

- An error passes through unchanged.
- The hidden password has one asterisk for each character of the password.

## 4. Explain the broken rule

- A function of its own can give the text for a rule.
- The type of the error changes, so a `Left` with a rule becomes a `Left` with a string.

## 5. Tell the user

- The functions from tasks 2, 3 and 4 do nearly everything, one after another.
- Match on the last result to choose the message.

[concept-chars]: https://exercism.org/tracks/idris/concepts/chars
[concept-either]: https://exercism.org/tracks/idris/concepts/either
[concept-strings]: https://exercism.org/tracks/idris/concepts/strings
[ref-api-either]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Types.html#Prelude.Types.Either
