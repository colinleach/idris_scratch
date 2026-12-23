# Introduction

## Folds

A *fold* goes through a list, and combines its elements into one value.

### `foldl`

This function has an accumulator:

```idris
sumFrom : Integer -> List Integer -> Integer
sumFrom acc [] = acc
sumFrom acc (x :: xs) = sumFrom (acc + x) xs
```

`foldl` does the same for any way of combining the accumulator with an element:

```idris
foldl (+) 0 [3, 4, 5] -- => 12
```

It takes three arguments:

1. a function that takes the accumulator and an element, and returns the new accumulator;
2. the first value of the accumulator, which is also the result for an empty list;
3. the list.

The accumulator can have a different type from the elements:

```idris
totalLength : List String -> Nat
totalLength words = foldl (\acc, word => acc + length word) 0 words
```

```idris
totalLength ["fig", "kiwi"] -- => 7
```

To keep track of more than one thing, use a tuple as the accumulator:

```idris
sumAndCount : List Integer -> (Integer, Nat)
sumAndCount = foldl step (0, 0)
  where
    step : (Integer, Nat) -> Integer -> (Integer, Nat)
    step (sum, count) n = (sum + n, count + 1)
```

```idris
sumAndCount [3, 4, 5] -- => (12, 3)
```

`sumAndCount` has no parameter on the left, because `foldl step (0, 0)` is a function that waits for the list.
`where` holds definitions that only the function above it can use.

### `foldr`

`foldr` starts at the other end.
Its function takes the element first, and the accumulator second.
It is a good fit for building a list, since the order is kept:

```idris
foldr (\n, rest => 2 * n :: rest) [] [1, 2, 3] -- => [2, 4, 6]
foldl (\acc, n => n :: acc) [] [1, 2, 3] -- => [3, 2, 1]
```

### Ready-made folds

The most common folds have names:

```idris
sum [3, 4, 5] -- => 12
product [3, 4, 5] -- => 60
concat ["ab", "c", "de"] -- => "abcde"
```
