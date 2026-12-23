# Introduction

## List Comprehensions

### Ranges

A *range* is a short way to write a list of evenly spaced values.
Both ends are included, and a second value sets the step:

```idris
[1..5] -- => [1, 2, 3, 4, 5]
[1, 3..9] -- => [1, 3, 5, 7, 9]
```

If the end is smaller than the start, the range counts down, so `[1..0]` is `[1, 0]`, and not empty.

### Comprehensions

A *list comprehension* describes a list by how its elements are made:

```idris
[n * n | n <- [1..5]] -- => [1, 4, 9, 16, 25]
```

Read it as "all `n * n`, where `n` is drawn from `[1..5]`".
The part with `<-` is called a *generator*.

After a generator, a condition decides which values are kept:

```idris
[n | n <- [1..20], mod n 3 == 0] -- => [3, 6, 9, 12, 15, 18]
```

### Several generators

With two generators, every value of the first is combined with every value of the second:

```idris
seats : List (String, Integer)
seats = [(row, seat) | row <- ["A", "B"], seat <- [1..2]]
```

```idris
seats -- => [("A", 1), ("A", 2), ("B", 1), ("B", 2)]
```

The last generator changes fastest.

### Patterns

A generator can take values apart with a pattern:

```idris
stock : List (String, Integer)
stock = [("tea", 12), ("coffee", 0), ("cocoa", 3)]

available : List String
available = [name | (name, count) <- stock, count > 0]
```

```idris
available -- => ["tea", "cocoa"]
```

### Names for values

`let` gives a name to a value that is needed more than once:

```idris
[area | side <- [1..5], let area = side * side, area > 5] -- => [9, 16, 25]
```
