# Introduction

## Sets

A *set* is a collection in which each value appears at most once.

The type is `SortedSet`, from the module `Data.SortedSet`:

```idris
import Data.SortedSet

primes : SortedSet Integer
primes = fromList [2, 3, 5, 7, 5, 3]
```

`fromList` drops the duplicates, and `empty` is the set with nothing in it.

`Prelude.toList` gives the values in order.
The `Prelude.` is needed, because `Data.SortedSet` has a `toList` as well:

```idris
Prelude.toList primes -- => [2, 3, 5, 7]
contains 5 primes -- => True
```

### Adding and removing

A set never changes: each function returns a new one.

```idris
Prelude.toList (insert 11 primes) -- => [2, 3, 5, 7, 11]
Prelude.toList (delete 2 primes) -- => [3, 5, 7]
```

Adding a value that is there already, or removing one that is not, changes nothing.

### Combining sets

```idris
odds : SortedSet Integer
odds = fromList [1, 3, 5, 7, 9]
```

```idris
Prelude.toList (union primes odds) -- => [1, 2, 3, 5, 7, 9]
Prelude.toList (intersection primes odds) -- => [3, 5, 7]
Prelude.toList (difference primes odds) -- => [2]
```

- `union` holds the values that are in either set.
- `intersection` holds the values that are in both.
- `difference` holds the values that are in the first, but not in the second.

`null` tells whether a set is empty, and folds such as `foldl` work on sets directly.
`length` does not, so turn the set into a list to count its values:

```idris
length (Prelude.toList primes) -- => 4
```
