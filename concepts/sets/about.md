# About

A *set* is a collection in which each value appears at most once.
It answers one question quickly: is this value in it?

The type is `SortedSet`, from the module [`Data.SortedSet`][ref-api-sortedset]:

```idris
import Data.SortedSet

primes : SortedSet Integer
primes = fromList [2, 3, 5, 7, 5, 3]

toSorted : SortedSet a -> List a
toSorted = Prelude.toList
```

`fromList` drops the duplicates.
As for the keys of a [map][concept-maps], the values must have an [order][concept-ordering].

There is a `toList` in `Data.SortedSet` and another one in the prelude, which do the same for a set.
You have to say which you mean, as in `Prelude.toList` or `SortedSet.toList`.
The function above does it once for this page:

```idris
toSorted primes -- => [2, 3, 5, 7]
```

The values come out in order, whatever the order in which they went in.

## Asking

```idris
contains 5 primes -- => True
contains 6 primes -- => False
null primes -- => False
length (toSorted primes) -- => 4
```

`null` tells whether a set is empty.

## Adding and removing

A set never changes: each function returns a new one.

```idris
toSorted (insert 11 primes) -- => [2, 3, 5, 7, 11]
toSorted (insert 5 primes) -- => [2, 3, 5, 7]
toSorted (delete 2 primes) -- => [3, 5, 7]
```

Adding a value that is there already, or removing one that is not, changes nothing.

`empty` is the set with nothing in it.

## Combining sets

The usual [operations on sets][wiki-set] are there:

```idris
odds : SortedSet Integer
odds = fromList [1, 3, 5, 7, 9]
```

```idris
toSorted (union primes odds) -- => [1, 2, 3, 5, 7, 9]
toSorted (intersection primes odds) -- => [3, 5, 7]
toSorted (difference primes odds) -- => [2]
toSorted (symDifference primes odds) -- => [1, 2, 9]
```

| Function | Holds the values that are in |
| -------- | ---------------------------- |
| `union` | either set |
| `intersection` | both sets |
| `difference` | the first set, but not the second |
| `symDifference` | exactly one of the sets |

There is no function for "is a subset of", but `difference` can tell: every value of `a` is in `b` if nothing remains.

```idris
isSubsetOf : SortedSet a -> SortedSet a -> Bool
isSubsetOf a b = null (difference a b)
```

```idris
isSubsetOf (fromList [3, 5]) primes -- => True
```

To combine a whole list of sets, use a [fold][concept-folds], or `concat`, since sets are [monoids][concept-monoids] with `union`:

```idris
all' : SortedSet Integer
all' = concat [primes, odds, fromList [100]]
```

```idris
toSorted all' -- => [1, 2, 3, 5, 7, 9, 100]
```

There is no such shortcut for `intersection`, because the set that contains everything does not exist.
Start with the first set in the list instead.

## Going through a set

`foldl`, `any`, `all` and `sum` work on sets directly:

```idris
sum primes -- => 17
any (> 6) primes -- => True
```

`map` does not, since the results might be equal to each other, or have no order.
Go through a list:

```idris
lastDigits : SortedSet Integer -> SortedSet Integer
lastDigits = fromList . map (`mod` 10) . Prelude.toList
```

## Removing duplicates from a list

Turning a list into a set and back removes duplicates, and sorts the values.
To keep the original order, use `nub`, from `Data.List`, which is slow for long lists.

[concept-folds]: https://exercism.org/tracks/idris/concepts/folds
[concept-maps]: https://exercism.org/tracks/idris/concepts/maps
[concept-monoids]: https://exercism.org/tracks/idris/concepts/monoids
[concept-ordering]: https://exercism.org/tracks/idris/concepts/ordering
[ref-api-sortedset]: https://idris-lang.github.io/Idris2/base/docs/Data.SortedSet.html
[wiki-set]: https://en.wikipedia.org/wiki/Set_(mathematics)#Basic_operations
