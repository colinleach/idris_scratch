# About

A [*list*][wiki-linked-list] holds any number of values in order.
All of them have the same type:

```idris
primes : List Integer
primes = [2, 3, 5, 7]

nobody : List String
nobody = []
```

`List Integer` is the type of lists of integers, just as `Maybe Integer` is the type of optional ones.
A list that mixes types, such as `[1, "two"]`, is an error.

Lists never change.
Every function here returns a new list, and leaves the old one as it was.

## How a list is built

A list is either empty, or an element in front of another list.
The library defines it in about this way:

```text
data List a = Nil | (::) a (List a)
```

- `[]` is the empty list, also called `Nil`;
- `x :: xs` is the list with `x` in front of the list `xs`.

`[2, 3, 5]` is a shorter way to write `2 :: 3 :: 5 :: []`:

```idris
2 :: 3 :: 5 :: [] -- => [2, 3, 5]
1 :: primes -- => [1, 2, 3, 5, 7]
```

The left side of `::` is an element, and the right side is a list.
Haskell programmers should note that `:` and `::` have swapped roles.

## Matching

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

A pattern with `::` needs parentheses.
The first element is called the *head*, and the rest the *tail*.
By convention, a name such as `xs`, the plural of `x`, stands for a list.

Patterns can look further into the list, as in `(x :: y :: rest)`, which matches a list of at least two elements.

## Common functions

These need no import:

```idris
primes ++ [11, 13] -- => [2, 3, 5, 7, 11, 13]
length primes -- => 4
reverse primes -- => [7, 5, 3, 2]
elem 5 primes -- => True
sum primes -- => 17
```

`elem` tells whether a value is in a list.
As for strings, `length` returns a `Nat`.

More are in [`Data.List`][ref-api-data-list]:

```idris
import Data.List
```

```idris
take 2 primes -- => [2, 3]
drop 2 primes -- => [5, 7]
sort [3, 1, 2] -- => [1, 2, 3]
nub [1, 2, 1, 3] -- => [1, 2, 3]
```

`nub` removes duplicates.
`take` and `drop` accept a number that is larger than the length.

## The first and the last element

An empty list has no first element, so `head'` and `last'` return a `Maybe`:

```idris
head' primes -- => Just 2
last' primes -- => Just 7
head' nobody -- => Nothing
```

There is also `head`, without the `'`, which returns the element itself.
It accepts only a list that is *known* not to be empty, so it cannot fail when the program runs:

```idris
firstName : List String -> String
firstName names = head names -- Error: Can't find an implementation for NonEmpty names.
```

The [Proof Arguments concept][concept-proof-arguments] explains how this works.
Most of the time, pattern matching or `head'` is what you want.

## Lists are not arrays

A list is a chain of elements, each of which knows only the next one.
Some operations are therefore fast, whatever the length, and others have to walk along the chain:

| Fast | Takes longer for longer lists |
| ---- | ----------------------------- |
| `x :: xs` | `xs ++ ys`, depending on the length of `xs` |
| matching on `x :: xs` | `length`, `reverse`, `last'`, `elem` |

So add elements at the front where you can.

There is no `xs[3]`.
If you find that you need one, look for a way to go through the list from the start instead.
For a collection with a known length and safe indexing, see the [Vectors][concept-vectors] and [Fin][concept-fin] concepts.

The [Arrays concept][concept-arrays] covers real arrays, which are rarely needed in Idris.

## Working through a list

To do something with every element, write a [recursive function][concept-recursion], or use [`map` and `filter`][concept-higher-order-functions].

[concept-arrays]: https://exercism.org/tracks/idris/concepts/arrays
[concept-fin]: https://exercism.org/tracks/idris/concepts/fin
[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[concept-proof-arguments]: https://exercism.org/tracks/idris/concepts/proof-arguments
[concept-recursion]: https://exercism.org/tracks/idris/concepts/recursion
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[ref-api-data-list]: https://idris-lang.github.io/Idris2/base/docs/Data.List.html
[wiki-linked-list]: https://en.wikipedia.org/wiki/Linked_list
