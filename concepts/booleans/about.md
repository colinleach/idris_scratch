# About

A value of type [`Bool`][ref-api-bool] is either `True` or `False`, both with a capital letter.

```idris
isRaining : Bool
isRaining = True

haveUmbrella : Bool
haveUmbrella = False
```

## Operators

| Operator | Meaning | `True` when |
| -------- | ------- | ----------- |
| `a && b` | and | both are `True` |
| `a \|\| b` | or | at least one is `True` |
| `not a` | not | `a` is `False` |

```idris
isRaining && haveUmbrella -- => False
isRaining || haveUmbrella -- => True
not haveUmbrella -- => True
```

`not` is an ordinary function, and not an operator such as `!` in Java and JavaScript.
As with any function, an argument that is more than a name needs parentheses:

```idris
not (isRaining && haveUmbrella) -- => True
not isRaining && haveUmbrella -- => False
```

The second line means `(not isRaining) && haveUmbrella`.

## Precedence

`&&` binds more tightly than `||`, as in Python, Java and JavaScript:

```idris
True || True && False -- => True
(True || True) && False -- => False
```

Both group to the right, which makes no difference to the result.
When both appear in one expression, parentheses make it easier to read, even where they are not needed.

## Functions that return a `Bool`

The result of an expression with `&&` or `||` is already a `Bool`, so a function can return it directly:

```idris
staysDry : Bool -> Bool -> Bool
staysDry raining umbrella = not raining || umbrella
```

```idris
staysDry True False -- => False
staysDry True True -- => True
```

Comparisons, such as `<`, give a `Bool` too, and `if` chooses between two results.
Both are in the [Conditionals concept][concept-conditionals].

## Only `Bool` will do

`&&`, `||` and `not` work only on `Bool`.
Numbers, strings and lists do not count as true or false, as they do in Python and JavaScript:

```idris
oops : Bool
oops = not 0 -- Error: Can't find an implementation for Num Bool.
```

The message says that `0` cannot be a `Bool`.

## Short-circuit evaluation

`&&` looks at its right-hand side only if the left-hand side is `True`, and `||` only if the left-hand side is `False`.
Otherwise, the result is already known.
This is called [short-circuit evaluation][wiki-short-circuit].

It never changes the result in Idris, because evaluating an expression has no side effects, but it can save work.

The type of `&&` shows how it is done:

```idris
:t (&&) -- => Prelude.(&&) : Bool -> Lazy Bool -> Bool
```

`Lazy` marks an argument that is worked out only when it is needed.
Your own functions can do the same, as the [Laziness concept][concept-laziness] shows.

## `Bool` is not special

`Bool` is defined in the library, in one line that you could have written yourself:

```text
data Bool = False | True
```

The [Data Types concept][concept-data-types] shows how, and when a type of your own is clearer than a `Bool`.

[concept-conditionals]: https://exercism.org/tracks/idris/concepts/conditionals
[concept-data-types]: https://exercism.org/tracks/idris/concepts/data-types
[concept-laziness]: https://exercism.org/tracks/idris/concepts/laziness
[ref-api-bool]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Basics.html#Prelude.Basics.Bool
[wiki-short-circuit]: https://en.wikipedia.org/wiki/Short-circuit_evaluation
