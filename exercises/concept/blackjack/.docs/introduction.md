# Introduction

## Pattern Matching

*Pattern matching* compares a value with a list of patterns, and chooses the first one that fits.

### Several equations for one function

A function can have more than one equation, each with a pattern in place of a parameter:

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

The equations are tried from the top, and only the first one that fits is used.

- A literal, such as `1`, `"cat"` or `True`, matches that value.
- `_` matches anything.
- A name matches anything too, and stands for the value on the right-hand side.

```idris
visitorLabel : Integer -> String
visitorLabel 0 = "no visitors"
visitorLabel n = if n < 10 then "a few visitors" else "many visitors"
```

```idris
visitorLabel 5 -- => "a few visitors"
```

With several parameters, all the patterns in an equation have to fit:

```idris
describe : Bool -> Bool -> String
describe True True = "warm and dry"
describe True False = "warm and wet"
describe False _ = "cold"
```

A name in a pattern is always a new name.
It does not compare the value with something else that has the same name.

### `case`

`case ... of` matches on the value of any expression, inside a function:

```idris
ticketPrice : Integer -> String -> Integer
ticketPrice zones passenger =
  case passenger of
    "child" => zones
    "student" => 2 * zones
    _ => 3 * zones
```

```idris
ticketPrice 4 "student" -- => 8
```

Every case must have a result of the same type.

### Every case must be covered

If some value fits none of the patterns, the program does not compile:

```idris
stairs : Integer -> String
stairs 0 = "ground floor" -- Error: stairs is not covering.
stairs 1 = "first floor"
```

A match on numbers or strings always needs a name or `_` at the end, since there are too many values to list.
