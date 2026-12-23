# About

A function is [*recursive*][wiki-recursion] if it calls itself.
Idris has no loops, since a loop needs a variable that changes.
Recursion does the same work.

## Recursion on a list

Every list is either `[]` or `x :: xs`, and `xs` is a shorter list.
That gives most recursive functions on lists their form:

```idris
product' : List Integer -> Integer
product' [] = 1
product' (x :: xs) = x * product' xs
```

- The *base case* gives the answer for the empty list directly.
- The *recursive case* handles one element, and calls the function for the rest.

Each call waits for the next one, until the base case is reached:

```text
product' [3, 4, 5]
3 * product' [4, 5]
3 * (4 * product' [5])
3 * (4 * (5 * product' []))
3 * (4 * (5 * 1))
60
```

```idris
product' [3, 4, 5] -- => 60
```

To write such a function, ask two questions.
What is the answer for the empty list?
And if someone gives me the answer for `xs`, how do I get the answer for `x :: xs`?

The base case often holds the value that changes nothing: `0` for a sum, `1` for a product, `True` for "all of them", and `[]` for a new list.

## Building a list

If the result is a list too, `::` puts it together on the way back:

```idris
doubleAll : List Integer -> List Integer
doubleAll [] = []
doubleAll (x :: xs) = 2 * x :: doubleAll xs

withoutZeros : List Integer -> List Integer
withoutZeros [] = []
withoutZeros (0 :: xs) = withoutZeros xs
withoutZeros (x :: xs) = x :: withoutZeros xs
```

```idris
doubleAll [3, 4, 5] -- => [6, 8, 10]
withoutZeros [3, 0, 4, 0] -- => [3, 4]
```

The function call comes first, then `*`, then `::`, so no parentheses are needed.

These two patterns are so common that the library has functions for them, in the [Higher-Order Functions concept][concept-higher-order-functions].

## Stopping early

Not every function has to reach the end of the list:

```idris
hasNegative : List Integer -> Bool
hasNegative [] = False
hasNegative (x :: xs) = x < 0 || hasNegative xs
```

```idris
hasNegative [3, -4, 5] -- => True
```

`||` does not look at its right side if the left side is `True`, so the recursion ends at the first negative number.

## Changing only the front

A function that needs only the first elements needs no recursion:

```idris
swapFront : List Integer -> List Integer
swapFront (x :: y :: rest) = y :: x :: rest
swapFront short = short
```

```idris
swapFront [5, 6, 7] -- => [6, 5, 7]
```

## Accumulators

An *accumulator* is an extra parameter that holds the result so far.
It plays the part of the variable that a loop would change:

```idris
totalFrom : Integer -> List Integer -> Integer
totalFrom acc [] = acc
totalFrom acc (x :: xs) = totalFrom (acc + x) xs
```

```idris
totalFrom 0 [3, 4, 5] -- => 12
```

Users of the function should not have to know about the first `0`, so the function with the accumulator is often a helper in a `where`, from the [Local Definitions concept][concept-local-definitions]:

```idris
reversed : List Integer -> List Integer
reversed list = go [] list
  where
    go : List Integer -> List Integer -> List Integer
    go acc [] = acc
    go acc (x :: xs) = go (x :: acc) xs
```

```idris
reversed [3, 4, 5] -- => [5, 4, 3]
```

The name `go` is a common choice for such a helper.

### Tail calls

In `totalFrom`, the recursive call is the last thing that happens, with nothing left to do afterwards.
This is a [*tail call*][wiki-tail-call], and the usual backends of Idris turn it into a loop that needs no extra memory.
In `product'`, the multiplication still has to wait for the result, so the memory needed grows with the list.

For lists of an ordinary size this does not matter, so write the version that is easier to read.

## Two functions that call each other

A function can use only what is defined above it, which is a problem if two functions need each other.
Giving both signatures first solves it:

```idris
evenPositions : List Integer -> List Integer
oddPositions : List Integer -> List Integer

evenPositions [] = []
evenPositions (x :: xs) = x :: oddPositions xs

oddPositions [] = []
oddPositions (_ :: xs) = evenPositions xs
```

```idris
evenPositions [10, 11, 12, 13, 14] -- => [10, 12, 14]
```

A [`mutual` block][ref-docs-mutual] around both functions does the same.

## Does it ever stop?

If the recursive call is not on a smaller value, the function may never finish.
Always recurse on the tail `xs`, and not on the whole list.
Idris can check this for you, as the [Totality concept][concept-totality] shows.

Recursion is not only for lists: see the [Natural Numbers][concept-natural-numbers] and [Recursive Types][concept-recursive-types] concepts.

[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[concept-local-definitions]: https://exercism.org/tracks/idris/concepts/local-definitions
[concept-natural-numbers]: https://exercism.org/tracks/idris/concepts/natural-numbers
[concept-recursive-types]: https://exercism.org/tracks/idris/concepts/recursive-types
[concept-totality]: https://exercism.org/tracks/idris/concepts/totality
[ref-docs-mutual]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#note-declaration-order-and-mutual-blocks
[wiki-recursion]: https://en.wikipedia.org/wiki/Recursion_(computer_science)
[wiki-tail-call]: https://en.wikipedia.org/wiki/Tail_call
