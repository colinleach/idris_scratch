# Introduction

## Streams

A `Stream` is a list without an end.
It is built with `::`, like a list, but there is no empty stream:

```idris
countFrom : Integer -> Stream Integer
countFrom n = n :: countFrom (n + 1)
```

This does not run forever, because the part after the `::` is lazy.
Each element is worked out only when somebody asks for it.

`take` turns the first elements into a list:

```idris
take 5 (countFrom 1) -- => [1, 2, 3, 4, 5]
```

### Making streams

There are functions for the common cases in the module `Data.Stream`:

```idris
import Data.Stream
```

```idris
take 4 (iterate (* 2) 1) -- => [1, 2, 4, 8]
take 3 (repeat "x") -- => ["x", "x", "x"]
take 5 (cycle [1, 2]) -- => [1, 2, 1, 2, 1]
```

`iterate f x` starts with `x`, and applies `f` again and again.

A function with more arguments can carry along whatever the next element depends on:

```idris
powersAndSums : Integer -> Integer -> Stream (Integer, Integer)
powersAndSums power sum = (power, sum) :: powersAndSums (power * 2) (sum + power)
```

```idris
take 4 (powersAndSums 1 0) -- => [(1, 0), (2, 1), (4, 3), (8, 7)]
```

### Using streams

```idris
head (countFrom 5) -- => 5
take 2 (tail (countFrom 5)) -- => [6, 7]
take 3 (map (* 10) (countFrom 1)) -- => [10, 20, 30]
takeBefore (> 20) (iterate (* 2) 1) -- => [1, 2, 4, 8, 16]
```

`takeBefore` takes elements until one fits the condition.
If none ever does, it never finishes.

`x :: xs` is also a pattern, and it is the only one that is needed, since a stream is never empty:

```idris
label : Stream Integer -> Stream String
label (x :: xs) = "no. \{show x}" :: label xs
```

```idris
take 2 (label (countFrom 5)) -- => ["no. 5", "no. 6"]
```

### Total, but without an end

A function that makes a stream can be total, even though it never comes to an end.
It only has to give the next element after a finite time, every time.
Idris checks this by looking for the recursive call directly after a `::`.
Inside another function call, such as a `map`, it is not accepted:

```idris
total
doubling : Stream Integer
doubling = 1 :: map (* 2) doubling -- Error: doubling is not total
```
