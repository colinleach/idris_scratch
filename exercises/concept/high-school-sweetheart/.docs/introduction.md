# Introduction

## Function Composition

Programs often pass a value through several functions, one after another.
With parentheses, as in `show (length (trim name))`, the steps have to be read from the inside out.
Idris has operators that make this easier to read.

### `|>`: pass on a value

`x |> f` means `f x`.
The value comes first, and the steps follow in the order in which they happen:

```idris
import Data.String

digitsOf : String -> String
digitsOf phone =
  phone
    |> trim
    |> unpack
    |> filter isDigit
    |> pack
```

```idris
digitsOf " 555-0123 " -- => "5550123"
```

This is called a *pipeline*.
Each step is a function that still needs one argument, such as `trim`, or the partial application `filter isDigit`.

### `$`: fewer parentheses

`f $ x` means `f x` too, but everything to the right of the `$` is worked out first:

```idris
show $ 3 + 4 -- => "7"
length $ trim $ "  abc " -- => 3
```

Read `$` as an opening parenthesis that is closed at the end of the expression.

### `.`: join two functions

`f . g` is a new function, which applies `g` first, and then `f`:

```idris
isBlank : String -> Bool
isBlank = (== "") . trim
```

```idris
isBlank "   " -- => True
map (length . trim) [" a ", "bcd"] -- => [1, 3]
```

There is no parameter on the left of the `=`, because the right-hand side is already a function.
