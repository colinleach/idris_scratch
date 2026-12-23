# About

[Idris][wiki-idris] is a compiled, statically typed, purely functional language.
Programs are built from functions and from values that never change.
Its types can say much more than the types of other languages, up to facts such as "a list of exactly three numbers", and the compiler checks them before the program runs.
This is *type-driven development*: write the type first, then let it guide you to the program.

This track uses Idris 2.
Many older books and web pages describe Idris 1, which [differs in places][ref-docs-updates].

In this syllabus, `-- => ...` after an expression shows the result that Idris prints for it.

## Definitions

A definition has two parts, a *type signature* and one or more equations:

```idris
width : Integer
width = 10

height : Integer
height = width + 5
```

Read `:` as "has the type".
Write a signature for every definition at the top level of a file.
Idris can work out the type of some simple definitions, but not of all.
A signature is required after `export`, and for a function that is defined by [pattern matching][concept-pattern-matching].

`=` says that both sides are the same thing, for good.
This is not a variable that can be assigned a new value later, and a second signature for the same name is an error.

Idris reads a file from top to bottom, so a definition can use only the names above it:

```idris
perimeter : Integer
perimeter = 2 * (width + depth) -- Error: Undefined name depth.
```

This message means that `depth` is misspelled, or that its definition is further down the file.

## Functions

A [function][ref-docs-functions] is defined in the same way, with its parameters after its name:

```idris
area : Integer -> Integer -> Integer
area w h = w * h
```

Read the type from left to right: `area` takes an `Integer`, then another `Integer`, and returns an `Integer`.
The last type is the result, and the others are the parameters, in order.

There are no parentheses or commas around the parameters, and there is no `return`.
The right-hand side is a single expression, and its value is the function's result.

To call a function, write its name, then its arguments, separated by spaces:

```idris
area 3 4 -- => 12
```

This is called *function application*.
It binds more tightly than any operator, so an argument that is more than a name or a number needs parentheses:

```idris
area 3 4 + 1 -- => 13
area 3 (4 + 1) -- => 15
```

The first of these means `(area 3 4) + 1`.
Two mistakes are common:

- `area (3, 4)` passes a single argument, a pair of numbers, and is a type error.
  The [Tuples concept][concept-tuples] covers pairs.
- `area 3 -4` means `area 3` minus `4`, and is an error too.
  Write `area 3 (-4)`.

A call with too few arguments gives a new function that waits for the rest, which the [Currying concept][concept-currying] explains.
Until then, if an error message mentions a type with an arrow in it where you expected a number, check whether an argument is missing.

## Integers

`Integer` is the type of whole numbers, of any size:

```idris
2 + 3 -- => 5
2 - 3 -- => -1
2 * 3 -- => 6
99999999999 * 99999999999 -- => 9999999999800000000001
```

Multiplication comes before addition and subtraction, and parentheses change the order:

```idris
2 + 3 * 4 -- => 14
(2 + 3) * 4 -- => 20
```

Underscores can make long numbers easier to read, as in `1_000_000`.
The [Numbers concept][concept-numbers] covers division, and the other types of number.

## Type errors

If a value has the wrong type, the program does not compile, and nothing runs:

```idris
depth : Integer
depth = "ten" -- Error: Can't find an implementation for FromString Integer.
```

The text in quotes is a string, from the [Strings concept][concept-strings].
The message says that Idris knows no way to read a string as an `Integer`.
A message about a missing *implementation* often means only that a value has another type than you intended.

An error message gives the line and column where the problem was found.
Fix the first error first, since the others may follow from it.

One mistake gives a puzzling message.
Types start with a capital letter, and a type written in lower case, such as `integer`, is not reported as unknown.
Idris takes it to mean "any type at all", which the [Generics concept][concept-generics] explains.

```idris
length : integer
length = 5 -- Error: Can't find an implementation for Num integer.
```

## Holes

A name that starts with `?` is a [*hole*][ref-docs-holes]: a part of the program that is not written yet.

```idris
volume : Integer -> Integer -> Integer -> Integer
volume w h d = ?volume_rhs
```

A file with holes still compiles, so you can check the parts that are finished.
Better still, Idris knows what is missing.
At the REPL, described below, `:t volume_rhs` shows the names that you can use in the hole, and, under the line, the type that it needs:

```text
Main> :t volume_rhs
   d : Integer
   h : Integer
   w : Integer
------------------------------
volume_rhs : Integer
```

In the exercises on this track, each function starts out as a hole.
A program that reaches a hole while it runs stops there, with a message such as `Encountered unimplemented hole`.

The [Interactive Editing concept][concept-interactive-editing] shows how editors can fill in part of a hole for you.

## Comments

`--` starts a comment that runs to the end of the line.
A longer comment goes between `{-` and `-}`, and such comments can be nested:

```idris
-- The number of tiles along the longer wall.
tiles : Integer
tiles = 12 -- tiles, not meters

{- These tiles are square,
   so one number is enough. -}
tileSize : Integer
tileSize = 30
```

`|||` before a definition starts a [*documentation comment*][ref-docs-documenting], which tools can show:

```idris
||| The area of the floor, in tiles.
floorArea : Integer
floorArea = area tiles 8
```

## Names

Names are case-sensitive.
Types start with a capital letter, and parameters with a lower-case letter.
By convention, functions start with a lower-case letter too, and names of several words are written in [camelCase][wiki-camel-case], as in `floorArea`.
A name can contain `'`, which is often used for a variant of something, as in `area'`.

A parameter that is not used can be written as `_`.

## Modules and `export`

An exercise file starts like this:

```text
module Lasagna

export
expectedMinutesInOven : Integer
expectedMinutesInOven = ?expectedMinutesInOven_rhs
```

The first line gives the name of the *module*, which must match the name of the file, `Lasagna.idr`.

Everything in a module is private unless its definition is marked otherwise.
`export` lets other modules, such as the tests, use it.
If you delete it, the tests do not compile.
You can add functions of your own without it.

The [Modules concept][concept-modules] covers this in full.

## The REPL

`idris2 Shapes.idr`, or `pack repl` with a package manager, starts the [REPL][ref-docs-repl], where you can try things out:

| Command | Meaning |
| ------- | ------- |
| `area 3 4` | show the value of an expression |
| `:t area` | show a type |
| `:doc area` | show the documentation |
| `:r` | load the file again after a change |
| `:q` | quit |

```idris
:t area -- => Main.area : Integer -> Integer -> Integer
```

## Printing

The exercises return values, and the tests look at them, so nothing has to be printed.
A program of its own starts with an action called `main`:

```idris
main : IO ()
main = putStrLn "Hello from Idris"
```

```idris
:exec main -- => Hello from Idris
```

The [IO concept][concept-io] explains the type `IO ()`, and how a program reads and prints.

[concept-currying]: https://exercism.org/tracks/idris/concepts/currying
[concept-generics]: https://exercism.org/tracks/idris/concepts/generics
[concept-interactive-editing]: https://exercism.org/tracks/idris/concepts/interactive-editing
[concept-io]: https://exercism.org/tracks/idris/concepts/io
[concept-modules]: https://exercism.org/tracks/idris/concepts/modules
[concept-numbers]: https://exercism.org/tracks/idris/concepts/numbers
[concept-pattern-matching]: https://exercism.org/tracks/idris/concepts/pattern-matching
[concept-strings]: https://exercism.org/tracks/idris/concepts/strings
[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[ref-docs-documenting]: https://idris2.readthedocs.io/en/latest/reference/documenting.html
[ref-docs-functions]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#functions
[ref-docs-holes]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#holes
[ref-docs-repl]: https://idris2.readthedocs.io/en/latest/tutorial/starting.html#the-interactive-environment
[ref-docs-updates]: https://idris2.readthedocs.io/en/latest/updates/updates.html
[wiki-camel-case]: https://en.wikipedia.org/wiki/Camel_case
[wiki-idris]: https://en.wikipedia.org/wiki/Idris_(programming_language)
