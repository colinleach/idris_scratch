# Introduction

## Ordering

### `Ordering`

`compare` tells which of two values comes first.
Its result has the type `Ordering`, with the constructors `LT` (less than), `EQ` (equal) and `GT` (greater than):

```idris
compare 3 5 -- => LT
compare "pear" "apple" -- => GT
```

### The interface `Ord`

`compare` is a method of the interface `Ord`.
Implement it to give your own type an order.
`Ord` builds on `Eq`, so that is needed first:

```idris
data Size = Small | Medium | Large

rank : Size -> Nat
rank Small = 0
rank Medium = 1
rank Large = 2

Eq Size where
  a == b = rank a == rank b

Ord Size where
  compare a b = compare (rank a) (rank b)
```

```idris
Small < Large -- => True
max Medium Small -- => Medium
```

`<`, `max` and the others have default definitions that use `compare`.

### Sorting

`sort`, from `Data.List`, sorts from the smallest to the largest.
`sortBy` takes a comparison function, for any other order:

```idris
import Data.List
```

```idris
sort [Large, Small, Medium] -- => [Small, Medium, Large]
sortBy (\a, b => compare b a) [3, 1, 2] -- => [3, 2, 1]
```

Exchanging the arguments, as here, reverses the order.

To sort by one part of a value, `comparing` turns a function that finds the part into a comparison function:

```idris
sortBy (comparing snd) [("Ada", 9), ("Bo", 7)] -- => [("Bo", 7), ("Ada", 9)]
```

`<+>` combines two orderings.
It gives the first one, unless that is `EQ`:

```idris
byScoreThenName : (String, Integer) -> (String, Integer) -> Ordering
byScoreThenName (name, score) (name', score') = compare score' score <+> compare name name'
```

```idris
sortBy byScoreThenName [("Cy", 7), ("Ada", 9), ("Bo", 7)] -- => [("Ada", 9), ("Bo", 7), ("Cy", 7)]
```
