# Introduction

## Basics

Idris is a compiled, statically typed, purely functional language: programs are built from functions and from values that never change.

In this syllabus, `-- => ...` after an expression shows its result.
`-- Error: ...` marks a mistake, and shows part of the compiler's message.

### Definitions

A definition starts with a *type signature*, followed by an equation:

```idris
width : Integer
width = 10

height : Integer
height = width + 5
```

Read `:` as "has the type".
Always write the signature.
Idris can work out some types by itself, but not all, and a definition marked `export` must have one.

A name keeps its value: this is not a variable that can be changed later.
A definition can use only the names defined above it in the file.

### Functions

A function is defined in the same way, with its parameters after its name:

```idris
area : Integer -> Integer -> Integer
area w h = w * h
```

Read the type from left to right: `area` takes an `Integer`, then another `Integer`, and returns an `Integer`.
The last type is the result, and the others are the parameters.

There are no parentheses or commas around the parameters, and there is no `return`.
The right-hand side is an expression, and its value is the function's result.

To call a function, write its name, then its arguments, separated by spaces:

```idris
area 3 4 -- => 12
```

A function call comes before any operator, so an argument that is more than a name or a number needs parentheses:

```idris
area 3 4 + 1 -- => 13
area 3 (4 + 1) -- => 15
```

A negative number needs them too, as in `area 3 (-4)`.

### Integers

`Integer` is the type of whole numbers, such as `42` and `-7`.
`+`, `-` and `*` add, subtract and multiply.
Multiplication comes first, and parentheses change the order:

```idris
2 + 3 * 4 -- => 14
(2 + 3) * 4 -- => 20
```

### Comments and names

`--` starts a comment that runs to the end of the line.
A longer comment goes between `{-` and `-}`.

Names of types start with a capital letter, and names of parameters with a lower-case letter.
By convention, functions start with a lower-case letter too, and names of several words are written like `floorArea`.
A name can contain `'`, as in `area'`.

Some words have a meaning of their own in Idris, so they cannot be used as names.
`open`, `proof`, `total` and `prefix` are easy to choose by accident, and the message is often only `Couldn't parse declaration.`

### The exercise file

The file that you edit starts like this:

```text
module Lasagna

export
expectedMinutesInOven : Integer
expectedMinutesInOven = ?expectedMinutesInOven_rhs
```

The first line gives the name of the file's *module*.
`export` lets the tests use the definition that follows.
Leave both as they are.
You can add definitions of your own, and they do not need `export`.

A name that starts with `?` is a *hole*: a part of the program that is not written yet.
Replace each hole with your own code.
A program that reaches a hole stops, with a message such as `Encountered unimplemented hole`, so work through the tasks in order.
The tests run in the same order, so you also see the results of the tasks before the hole.
Where a test fails, `left` is your result, and `right` is the expected one.

### Trying things out

If you have installed Idris, `pack repl src/Lasagna.idr` starts the *REPL* with your file loaded.
Type an expression there, such as `2 + 3`, to see its value, and `:q` to leave.
