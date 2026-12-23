# Hints

## General

- The Idris documentation has a section about [interpolated strings][ref-docs-interpolation].
- The stub already imports the module [`Data.String`][ref-api-data-string].
- The [String Formatting concept][concept-string-formatting] shows how to put a value inside a string.

## 1. Welcome a new guest to the party

- The name is a string already, so it can go straight between the braces.

## 2. Welcome a guest whose birthday is today

- The age is a number, so it has to be turned into a string first.

## 3. Show a line of the guest list

- One function adds characters on the left, and another on the right: decide which one each column needs.
- The number has to be a string before you can add spaces to it.
- The character to add goes in single quotes, and a space is a character too.

## 4. Give directions

- The first line is the message from task 1.
- Zeros can be added in the same way as spaces.
- `\n` starts a new line.
- The message is long, so you can write it as several strings, joined with `++`.
- The arguments of `assignTable` are not in the order in which the message needs them.

[concept-string-formatting]: https://exercism.org/tracks/idris/concepts/string-formatting
[ref-api-data-string]: https://idris-lang.github.io/Idris2/base/docs/Data.String.html
[ref-docs-interpolation]: https://idris2.readthedocs.io/en/latest/reference/strings.html#interpolated-strings
