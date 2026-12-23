# About

A function is a value, like a number or a string.
It can be passed to another function, put in a list, or returned as a result.
A function that takes or returns another one is called a [*higher-order function*][wiki-hof].

## Functions as arguments

```idris
applyTwice : (Integer -> Integer) -> Integer -> Integer
applyTwice f n = f (f n)

triple : Integer -> Integer
triple n = 3 * n
```

```idris
applyTwice triple 5 -- => 45
```

The parentheses in the type matter.
`(Integer -> Integer) -> Integer -> Integer` takes a function and a number.
Without them, `Integer -> Integer -> Integer -> Integer` takes three numbers.

`triple` is passed by its name alone, with no arguments.

## Anonymous functions

A small function that is used once does not need a name.
A [*lambda*][ref-docs-lambda] starts with a backslash, and has an arrow `=>` before the result:

```idris
applyTwice (\n => n * n) 3 -- => 81
```

Two parameters are separated by a comma, as in `\x, y => x + y`.

Everything after the `=>` belongs to the lambda, which is why it usually stands in parentheses.

### Operator sections

A lambda that only applies an operator has a shorter form.
Put the operator in parentheses, with one of its operands:

| Section | Means |
| ------- | ----- |
| `(* 2)` | `\n => n * 2` |
| `(2 *)` | `\n => 2 * n` |
| `(> 5)` | `\n => n > 5` |
| `(== "yes")` | `\s => s == "yes"` |
| `` (`div` 2) `` | `\n => div n 2` |

`-` is an exception: `(- 1)` is the number minus one.
Use a lambda, `\n => n - 1`.

## Transforming every element

`map` applies a function to each element of a list, and returns the list of results:

```idris
map triple [1, 2, 3] -- => [3, 6, 9]
map (* 2) [1, 2, 3] -- => [2, 4, 6]
map show [1, 2, 3] -- => ["1", "2", "3"]
```

The new list has the same length, but its elements may have another type.

## Selecting elements

`filter` keeps the elements for which a function returns `True`:

```idris
filter (> 5) [3, 8, 5, 9] -- => [8, 9]
```

A function that returns a `Bool` is often called a *predicate*.

`map` and `filter` replace most [recursive functions][concept-recursion] that build a list.
They are clearer, because the reader knows at once what kind of work is done.

## Asking about a list

```idris
any (> 5) [3, 8] -- => True
all (> 5) [3, 8] -- => False
```

`any` tells whether the predicate holds for at least one element, and `all` whether it holds for every one.
For an empty list, `any` gives `False` and `all` gives `True`.

More functions are in [`Data.List`][ref-api-data-list]:

```idris
import Data.List
```

```idris
find (> 5) [3, 8, 9] -- => Just 8
partition (> 5) [3, 8, 5, 9] -- => ([8, 9], [3, 5])
zipWith (+) [1, 2, 3] [10, 20, 30] -- => [11, 22, 33]
```

- `find` returns the first element that fits, in a `Maybe`.
- `partition` returns two lists in a [tuple][concept-tuples], the elements that fit and the others.
- `zipWith` combines two lists, element by element, and stops at the end of the shorter one.
  `(+)`, in parentheses, is the operator as an ordinary function.

`mapMaybe` transforms and selects at once.
It keeps the values in each `Just`, and drops each `Nothing`:

```idris
import Data.String

readAll : List String -> List Integer
readAll words = mapMaybe parseInteger words
```

```idris
readAll ["12", "x", "7"] -- => [12, 7]
```

## Using names from outside

A lambda can use any name that is in scope where it is written:

```idris
atLeast : Integer -> List Integer -> List Integer
atLeast limit scores = filter (\score => score >= limit) scores
```

```idris
atLeast 10 [5, 10, 15] -- => [10, 15]
```

Such a function is called a [*closure*][wiki-closure].
`limit` never changes, so there are no surprises about which value the lambda sees.

A function in a `where` does the same, and is a good choice when the lambda grows long.

## Further

Calling a function with only some of its arguments gives a new function, as in the [Currying concept][concept-currying].
To combine all the elements into one value, see the [Folds concept][concept-folds].
`map` also works on `Maybe` and other types, as the [Functors concept][concept-functors] shows.

[concept-currying]: https://exercism.org/tracks/idris/concepts/currying
[concept-folds]: https://exercism.org/tracks/idris/concepts/folds
[concept-functors]: https://exercism.org/tracks/idris/concepts/functors
[concept-recursion]: https://exercism.org/tracks/idris/concepts/recursion
[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[ref-api-data-list]: https://idris-lang.github.io/Idris2/base/docs/Data.List.html
[ref-docs-lambda]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#aside-anonymous-functions-and-operator-sections
[wiki-closure]: https://en.wikipedia.org/wiki/Closure_(computer_programming)
[wiki-hof]: https://en.wikipedia.org/wiki/Higher-order_function
