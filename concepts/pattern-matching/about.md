# About

*Pattern matching* compares a value with a list of patterns, and chooses the first one that fits.
It is the main way to make decisions in Idris, and works on far more than the numbers and strings on this page.

## Several equations for one function

A function can have more than one equation.
Each has a pattern in place of a parameter:

```idris
medal : Integer -> String
medal 1 = "gold"
medal 2 = "silver"
medal 3 = "bronze"
medal _ = "none"
```

```idris
medal 2 -- => "silver"
medal 7 -- => "none"
```

The equations, also called *clauses*, are tried from the top.
Only the first one that fits is used.

All clauses share one type signature, and must follow each other directly.

## Kinds of pattern

### Literals

A number, a string or a character matches a value that is equal to it.

### Names

A name matches anything, and stands for the value on the right-hand side:

```idris
countLabel : Integer -> String
countLabel 0 = "no visitors"
countLabel 1 = "one visitor"
countLabel n = "\{show n} visitors"
```

```idris
countLabel 12 -- => "12 visitors"
```

A parameter, as you have used it since the beginning, is just this kind of pattern.

### The wildcard

`_` matches anything too, and shows the reader that the value is not used.

### Constructors

A name with a capital letter, such as `True`, matches only that value:

```idris
describe : Bool -> Bool -> String
describe True True = "warm and dry"
describe True False = "warm and wet"
describe False _ = "cold"
```

```idris
describe False True -- => "cold"
```

With several parameters, all the patterns in a clause have to fit.

The [Data Types concept][concept-data-types] shows how to define your own.

## `case`

[`case ... of`][ref-docs-case] matches on the value of any expression, inside a function:

```idris
import Data.String

isYes : String -> Bool
isYes answer =
  case toLower (trim answer) of
    "yes" => True
    "y" => True
    _ => False
```

```idris
isYes " Yes" -- => True
isYes "no" -- => False
```

Each case has a pattern, an arrow `=>`, and a result.
The cases must start in the same column.

`case` is an expression, so every case must have a result of the same type.
Unlike a `switch` in C, Java or JavaScript, a case never falls through to the next.

## Every case must be covered

Leaving a case out is an error, not a warning:

```idris
stairs : Integer -> String
stairs 0 = "ground floor" -- Error: stairs is not covering.
stairs 1 = "first floor"
```

The rest of the message says what is missing:

```text
Missing cases:
    stairs _
```

There are infinitely many integers and strings, so a match on one of them always needs a name or `_` at the end.

A function that covers every case is called [*covering*][ref-docs-covering].
With `partial` in front of its signature, Idris accepts a function that is not.
Such a function stops the program when it is called with a value that it does not cover, so avoid it.
The [Totality concept][concept-totality] says more.

There is a warning for the opposite mistake too, a clause that can never be reached because the ones above it catch everything:

```text
Warning: Unreachable clause: medal 4
```

Idris can also split a parameter into all its cases for you, as the [Interactive Editing concept][concept-interactive-editing] shows.

## Conditions

A pattern describes the form of a value, and not a condition such as "less than 10".
Haskell has guards for this, but Idris does not.
Use [`if`][concept-conditionals] on the right-hand side:

```idris
visitorLabel : Integer -> String
visitorLabel 0 = "no visitors"
visitorLabel n = if n < 10 then "a few visitors" else "many visitors"
```

Two more things that a pattern cannot do:

- **Compare with an existing value.**
  A lower-case name in a pattern is always new, even if a definition with the same name exists.
  In the clause `isLimit limit = True`, the pattern matches every number.
- **Use the same name twice**, as in `same x x = True`.
  Compare with `==` instead.

## `if` as pattern matching

`if c then a else b` means the same as a `case` with `True` and `False`.
So use whichever is easier to read: `if` for a condition, and patterns for a value with several forms.

Matching works in a `let` as well, for patterns that always fit, as the [Tuples concept][concept-tuples] shows.

[concept-conditionals]: https://exercism.org/tracks/idris/concepts/conditionals
[concept-data-types]: https://exercism.org/tracks/idris/concepts/data-types
[concept-interactive-editing]: https://exercism.org/tracks/idris/concepts/interactive-editing
[concept-totality]: https://exercism.org/tracks/idris/concepts/totality
[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[ref-docs-case]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#case-expressions
[ref-docs-covering]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#totality-and-covering
