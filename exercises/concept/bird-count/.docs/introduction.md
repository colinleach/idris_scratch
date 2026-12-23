# Introduction

## Recursion

A function is *recursive* if it calls itself.
Idris has no loops: recursion does the same work.

### Recursion on a list

Every list is either `[]` or `x :: xs`, and `xs` is a shorter list.
That gives most recursive functions on lists their form:

```idris
product' : List Integer -> Integer
product' [] = 1
product' (x :: xs) = x * product' xs
```

- The *base case* gives the answer for the empty list directly.
- The *recursive case* handles one element, and calls the function for the rest.

```text
product' [3, 4, 5]
3 * product' [4, 5]
3 * (4 * product' [5])
3 * (4 * (5 * product' []))
3 * (4 * (5 * 1))
60
```

To write such a function, ask two questions.
What is the answer for the empty list?
And if someone gives me the answer for `xs`, how do I get the answer for `x :: xs`?

The recursive call must be on something smaller, such as `xs`.
Otherwise, the function never finishes.

### Building a list

If the result is a list too, `::` puts it together:

```idris
doubleAll : List Integer -> List Integer
doubleAll [] = []
doubleAll (x :: xs) = 2 * x :: doubleAll xs
```

```idris
doubleAll [3, 4, 5] -- => [6, 8, 10]
```

### Stopping early

Not every function has to reach the end of the list:

```idris
hasNegative : List Integer -> Bool
hasNegative [] = False
hasNegative (x :: xs) = x < 0 || hasNegative xs
```

```idris
hasNegative [3, -4, 5] -- => True
```

A function that needs only the first element needs no recursion at all.

### Accumulators

An *accumulator* is an extra parameter that holds the result so far:

```idris
longestFrom : Nat -> List String -> Nat
longestFrom longest [] = longest
longestFrom longest (word :: words) = longestFrom (max longest (length word)) words

longestWord : List String -> Nat
longestWord words = longestFrom 0 words
```

```idris
longestWord ["fig", "banana", "kiwi"] -- => 6
```
