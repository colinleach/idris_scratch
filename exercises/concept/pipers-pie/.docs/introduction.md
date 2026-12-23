# Introduction

## Natural Numbers

The *natural numbers* are the whole numbers from `0` up.
Their type, `Nat`, is an ordinary data type with two constructors:

```text
data Nat = Z | S Nat
```

- `Z` is zero;
- `S k` is the *successor* of `k`, which means `k + 1`.

So `S (S (S Z))` is another way to write `3`.

### Matching and recursion

`Z` and `S k` are patterns that cover every `Nat`.
In `S k`, the name `k` stands for the number that is one smaller, which is just what a recursive call needs:

```idris
countdown : Nat -> List Nat
countdown Z = [0]
countdown (S k) = S k :: countdown k
```

```idris
countdown 3 -- => [3, 2, 1, 0]
```

Literals work as patterns too, and `S` can be nested.
`S (S k)` matches every number from `2` up:

```idris
isEven : Nat -> Bool
isEven 0 = True
isEven 1 = False
isEven (S (S k)) = isEven k
```

```idris
isEven 10 -- => True
```

### Arithmetic and conversion

`+`, `*` and the comparisons work as for other numbers.
`-` does not work on a `Nat`: use `minus`, which stops at `0`.

`cast` converts a `Nat` to an `Integer` or a `Double`:

```idris
average : Nat -> Nat -> Double
average sum count = cast sum / cast count
```

```idris
average 7 2 -- => 3.5
```
