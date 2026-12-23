# Instructions

Your design company draws its web pages with transformations that move and resize shapes.
You have decided to write these transformations in Idris, as functions that can be used again and again.

A point is a pair of integers: its distance from the left, `x`, and its distance from the bottom, `y`.
A *transformation* is a function that takes a point and returns another one, so its type is `(Integer, Integer) -> (Integer, Integer)`.

Each of your functions gives back a function that is ready to use.
The types show this with parentheses around the last part, although Idris does not need them there.
Where a type is not given below, it is in the stub.

## 1. Move a point

Define the function `translate`, of type `Integer -> Integer -> ((Integer, Integer) -> (Integer, Integer))`.
It takes two distances, and returns a transformation that adds the first to `x` and the second to `y`:

```idris
moveRight : (Integer, Integer) -> (Integer, Integer)
moveRight = translate 2 0
```

```idris
moveRight (4, 8) -- => (6, 8)
```

## 2. Scale a point

Define the function `scale`, which has the same type as `translate`.
It takes two factors, and returns a transformation that multiplies `x` by the first and `y` by the second:

```idris
double : (Integer, Integer) -> (Integer, Integer)
double = scale 2 2
```

```idris
double (6, -3) -- => (12, -6)
```

## 3. Transform a shape

A shape is a list of points.

Define the function `transformShape`.
It takes a transformation, and returns a function that takes a shape and transforms each of its points:

```idris
doubleShape : List (Integer, Integer) -> List (Integer, Integer)
doubleShape = transformShape double
```

```idris
doubleShape [(0, 0), (4, 0), (0, 3)] -- => [(0, 0), (8, 0), (0, 6)]
```

## 4. Combine two transformations

Define the function `combine`.
It takes two transformations, and returns a transformation that applies the first to a point, and then the second to the result:

```idris
moveThenDouble : (Integer, Integer) -> (Integer, Integer)
moveThenDouble = combine moveRight double
```

```idris
moveThenDouble (0, 1) -- => (4, 2)
```

Moving `(0, 1)` to the right gives `(2, 1)`, and doubling that gives `(4, 2)`.

## 5. Stay on the canvas

The canvas runs from 0 to its width along `x`, and from 0 to its height along `y`.
The edges belong to it.
A transformation should never move a point off the canvas.

Define the function `keepOnCanvas`.
It takes the width of the canvas, its height, and a transformation, in this order.
It returns a new transformation, which applies the old one to a point.
If the result is on the canvas, it returns the result, and otherwise the point it was given.

```idris
carefulMoveRight : (Integer, Integer) -> (Integer, Integer)
carefulMoveRight = keepOnCanvas 10 10 moveRight
```

```idris
carefulMoveRight (3, 4) -- => (5, 4)
carefulMoveRight (9, 4) -- => (9, 4)
```

The second point stays where it is, because `(11, 4)` is off the canvas.
