# Introduction

## Maps

A *map* stores values under keys, so that each value can be found quickly by its key.
Other languages call it a dictionary.

The type is `SortedMap key value`, from the module `Data.SortedMap`:

```idris
import Data.SortedMap

prices : SortedMap String Integer
prices = fromList [("tea", 3), ("coffee", 4), ("cocoa", 5)]
```

`empty` is the map with nothing in it.

### Looking things up

```idris
lookup "tea" prices -- => Just 3
lookup "milk" prices -- => Nothing
keys prices -- => ["cocoa", "coffee", "tea"]
values prices -- => [5, 4, 3]
kvList prices -- => [("cocoa", 5), ("coffee", 4), ("tea", 3)]
```

The keys are always in order, so their type must be one that can be compared with `<`.

At the REPL, `prices` alone shows how the map is built inside, so use `kvList` to look at a map.

### Changing a map

A map never changes: each of these functions returns a new one.

```idris
kvList (insert "milk" 2 prices) -- => [("cocoa", 5), ("coffee", 4), ("milk", 2), ("tea", 3)]
kvList (delete "tea" prices) -- => [("cocoa", 5), ("coffee", 4)]
kvList (updateExisting (+ 1) "tea" prices) -- => [("cocoa", 5), ("coffee", 4), ("tea", 4)]
```

- `insert` replaces the value if the key is already there.
- `delete` and `updateExisting` do nothing if the key is not there.

`map` applies a function to every value:

```idris
kvList (map (* 2) prices) -- => [("cocoa", 10), ("coffee", 8), ("tea", 6)]
```
