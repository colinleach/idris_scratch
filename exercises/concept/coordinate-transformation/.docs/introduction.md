# Introduction

## Currying

### Every function takes one argument

```idris
add : Integer -> Integer -> Integer
add x y = x + y
```

This type means `Integer -> (Integer -> Integer)`: `add` takes one `Integer`, and returns a function that takes the second.
This is called *currying*.

So a function can be called with fewer arguments than it has parameters.
The result is a new function, which waits for the rest:

```idris
addTen : Integer -> Integer
addTen = add 10
```

```idris
addTen 5 -- => 15
map (add 10) [1, 2, 3] -- => [11, 12, 13]
```

This is known as *partial application*.

### Functions that return functions

A function can also return a function explicitly, with a lambda:

```idris
scaleBy : Double -> (Double -> Double)
scaleBy factor = \x => factor * x
```

```idris
scaleBy 2 1.5 -- => 3.0
```

`scaleBy factor x = factor * x` would mean the same.

A function on points can be made in this way too, then stored, passed on and combined with others:

```idris
stretch : Integer -> (Integer, Integer) -> (Integer, Integer)
stretch factor (x, y) = (x * factor, y)

twice : ((Integer, Integer) -> (Integer, Integer)) -> (Integer, Integer) -> (Integer, Integer)
twice move point = move (move point)
```

```idris
twice (stretch 3) (2, 5) -- => (18, 5)
```

### When an argument is missing

A missing argument is not an error by itself.
Instead, you get a type error at the place where the result is used, such as `Mismatch between: Integer -> Integer and Integer.`
If a message mentions an arrow where you expected a value, count the arguments.
