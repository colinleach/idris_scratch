# Design

## Goal

Teach the `strings` concept: joining, searching, changing and taking apart strings.

## Learning objectives

- Join strings with `++`.
- Compare strings with `==`, and look for one at the start of another with `isPrefixOf`.
- Find the length of a string, and take a part of it with `substr`.
- Use `trim` and `toLower`.
- Use a module that the file imports, `Data.String`.

## Out of scope

- `show` and interpolation, which belong to the `string-formatting` concept.
- Single characters, which belong to the `chars` concept.
- `toUpper`, `isSuffixOf` and `isInfixOf`, which the introduction covers, but no task needs.
- Multiline and raw strings, and Unicode, which only the concept's `about.md` covers.

## Concepts

- `strings`: `String`, `++`, comparisons, `length`, `substr`, and functions from `Data.String`.

## Prerequisites

- `conditionals`: choosing between the three levels.

## Notes for maintainers

- `local-definitions` is not a prerequisite, so no task needs `let` or `where`.
- Tasks 4 and 5 are not in `julia/log-levels`: they need `==` on strings, and `substr` from a fixed position.
