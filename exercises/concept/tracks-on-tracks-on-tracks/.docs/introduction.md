# Introduction

## Lists

A *list* holds any number of values in order.
All of them have the same type:

```idris
primes : List Integer
primes = [2, 3, 5, 7]

nobody : List String
nobody = []
```

Lists never change: every function returns a new list.

### Building lists

`::` puts an element in front of a list, and `++` joins two lists:

```idris
1 :: primes -- => [1, 2, 3, 5, 7]
primes ++ [11, 13] -- => [2, 3, 5, 7, 11, 13]
```

Every list is made with `::` and the empty list `[]`: `[2, 3, 5]` is a shorter way to write `2 :: 3 :: 5 :: []`.

### Common functions

```idris
length primes -- => 4
reverse primes -- => [7, 5, 3, 2]
elem 5 primes -- => True
```

`length` returns a `Nat`, and `elem` tells whether a value is in the list.

An empty list has no first element, so `head'`, from the module `Data.List`, returns a `Maybe`.
The `'` is a part of its name:

```idris
import Data.List
```

```idris
head' primes -- => Just 2
head' nobody -- => Nothing
```

### Matching

`[]` and `x :: xs` are patterns too, and together they cover every list:

```idris
describe : List String -> String
describe [] = "nobody"
describe [name] = "only \{name}"
describe (name :: rest) = "\{name} and \{show (length rest)} more"
```

```idris
describe [] -- => "nobody"
describe ["Ada"] -- => "only Ada"
describe ["Ada", "Bob", "Cy"] -- => "Ada and 2 more"
```

`[name]` matches a list of exactly one element, and `[a, b]` would match one of exactly two.
In the last equation, `name` stands for the first element, and `rest` for the list of all the others.
A pattern with `::` needs parentheses.

Patterns can look further into the list: `(x :: y :: rest)` matches a list of at least two elements.
