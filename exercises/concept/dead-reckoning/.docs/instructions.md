# Instructions

You are exploring an old archive, deep under a castle.
There are shelves in every direction, on a floor that is laid out as a grid.
After you have lost your way twice, you continue with pencil and paper.

You navigate by *dead reckoning*: you write down every stride, and calculate from them where you are.
Positions and strides are both vectors, with a coordinate for the east, `x`, and one for the north, `y`.

This type is already defined for you:

```idris
public export
record Vector where
  constructor MkVector
  x : Integer
  y : Integer
```

`public export` lets the tests use the constructor and the fields, as well as the type.
Leave this definition as it is.

## 1. Write a vector as a literal

The point where you started has both coordinates `0`, and you want to write it simply as `0`.

In the implementation of `Num` for `Vector`, complete `fromInteger`.
It takes a number, and returns the vector in which both coordinates are this number.

The examples in this task use `the`, to tell Idris that a literal should be a `Vector`.

```idris
the Vector 0 -- => MkVector 0 0
the Vector 5 -- => MkVector 5 5
```

## 2. Add two vectors

A position and a stride together give a new position.

Complete `+`, in the same implementation.
Vectors are added coordinate by coordinate.

```idris
MkVector 1 2 + MkVector 3 (-1) -- => MkVector 4 1
MkVector 5 7 + 0 -- => MkVector 5 7
```

`Num` needs `*` as well, so it is already defined for you.
You do not need it for the other tasks.

## 3. Turn around and subtract

Complete the implementation of `Neg` for `Vector`:

- `negate` returns the stride that takes you back;
- `-` subtracts coordinate by coordinate.

```idris
negate (MkVector 4 1) -- => MkVector -4 -1
MkVector 5 7 - MkVector 3 1 -- => MkVector 2 6
```

Idris shows a negative number without parentheses here, although you have to write them.

## 4. Repeat a stride

Define the operator `*.`, of type `Integer -> Vector -> Vector`.
It takes a number and a stride, and returns the vector for repeating the stride that many times.
A negative number means going backwards.

```idris
3 *. MkVector 2 1 -- => MkVector 6 3
MkVector 1 1 + 3 *. MkVector 2 1 -- => MkVector 7 4
```

The second example needs no parentheses, because of the line `export infixl 9 *.` at the top of the file.
It gives `*.` the same precedence as `*`, which is higher than that of `+`.

## 5. Plot a course

Define the function `course`, of type `Vector -> List Vector -> List Vector`.
It takes a starting position, and the list of strides that you have written down.
It returns the list of positions, from the start to the position after the last stride.

```idris
course 0 [MkVector 1 2, MkVector 3 0] -- => [MkVector 0 0, MkVector 1 2, MkVector 4 2]
course 5 [] -- => [MkVector 5 5]
```

## 6. Measure a distance

Between the shelves, you can only walk along the rows and the columns of the grid.
So the distance between two positions is the number of steps to the east or west, plus the number of steps to the north or south.

Define the operator `<->`, of type `Vector -> Vector -> Integer`.
It takes two positions, and returns the distance between them, which is never negative.

```idris
MkVector 1 2 <-> MkVector 4 (-2) -- => 7
MkVector 1 1 + MkVector 2 0 <-> 0 -- => 4
```

The line for this operator is `export infix 7 <->`.
Its precedence is lower than that of `+`, so the addition in the second example comes first.
