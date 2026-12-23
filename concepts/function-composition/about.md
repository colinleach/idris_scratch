# About

Programs often pass a value through several functions, one after another.
Written with parentheses, the steps have to be read from the inside out:

```idris
import Data.String

slug : String -> String
slug title = pack (map (\c => if c == ' ' then '-' else c) (unpack (toLower (trim title))))
```

Idris has several operators that make this easier to read.
They are ordinary functions, defined in the library.

## `|>`: pass on a value

`x |> f` means `f x`.
The value comes first, and the steps follow in the order in which they happen:

```idris
dashForSpace : Char -> Char
dashForSpace ' ' = '-'
dashForSpace c = c

slug' : String -> String
slug' title =
  title
    |> trim
    |> toLower
    |> unpack
    |> map dashForSpace
    |> pack
```

```idris
slug' "  Learning Idris " -- => "learning-idris"
```

This is called a *pipeline*, and exists in F#, Elm and Elixir too.
Each step is a function that still needs one argument.
[Partial application][concept-currying] provides such functions: `map dashForSpace` waits for a list.

This works because functions in Idris take the data they work on as the last argument.

## `$`: fewer parentheses

`f $ x` means `f x` too, but `$` binds more weakly than any other operator.
So everything to the right of it is worked out first, and no parentheses are needed:

```idris
show $ 3 + 4 -- => "7"
sum $ map (* 2) $ filter (> 1) [1, 2, 3] -- => 10
```

Read `$` as an opening parenthesis that is closed at the end of the expression.
It is very common in Idris code.

`<|` is another name for the same thing, and mirrors `|>`.

## `.`: join two functions

`f . g` is a new function, which applies `g` first, and then `f`:

```idris
isBlank : String -> Bool
isBlank = (== "") . trim
```

```idris
isBlank "   " -- => True
(show . length . trim) "  abc " -- => "3"
```

This is [function composition][wiki-composition], and `f . g` is read as "f after g".
The order is that of `f (g x)`: the last function is applied first.

The type of `.` says which functions fit together.
The result of `g` must be what `f` takes:

```idris
:t (.) -- => Prelude.(.) : (b -> c) -> (a -> b) -> a -> c
```

A call binds more tightly than `.`, so parentheses are needed when you apply a composed function directly, as in the example.
Without them, `show . length "abc"` means `show . (length "abc")`, which is a type error.

Composition is useful to build an argument for a [higher-order function][concept-higher-order-functions]:

```idris
map (length . trim) [" a ", "bcd"] -- => [1, 3]
```

## Leaving out the last argument

`isBlank` above has no parameter on the left of the `=`.
It could be written as `isBlank s = trim s == ""` too.
The style without the parameter is called [*point-free*][wiki-point-free].

It is pleasant for a chain of two or three functions.
With more arguments it soon becomes a puzzle, so give the arguments names there.

For a second function that takes two arguments, there is `.:`:

```idris
(show .: div) 17 5 -- => "3"
```

## Small helpers

`id` returns its argument, and `const` ignores its second one:

```idris
id 5 -- => 5
const 5 "ignored" -- => 5
map (const 0) [1, 2, 3] -- => [0, 0, 0]
```

They are useful where a function is required, but there is nothing to do.

## Which one?

| You write | Good for |
| --------- | -------- |
| `x \|> f \|> g` | several steps, in the order in which they happen |
| `g $ f $ x` | removing a pair of parentheses that ends at the end of the line |
| `g . f` | making a function to pass on, or to name |

All of them give the same result, so choose what is clearest, and do not mix directions in one expression.

[concept-currying]: https://exercism.org/tracks/idris/concepts/currying
[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[wiki-composition]: https://en.wikipedia.org/wiki/Function_composition_(computer_science)
[wiki-point-free]: https://en.wikipedia.org/wiki/Tacit_programming
