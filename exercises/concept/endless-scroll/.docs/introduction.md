# Introduction

## Laziness

Idris works out the arguments of a function before it calls the function, whether they are needed or not.
The type `Lazy` changes this for one argument:

```idris
orElse : Maybe a -> Lazy a -> a
orElse (Just x) _ = x
orElse Nothing fallback = fallback
```

```idris
orElse (Just 5) 100 -- => 5
orElse Nothing 100 -- => 100
```

The second argument could be a long calculation.
It is worked out only in the second clause, where its value is needed.

A `Lazy Integer` is not a number, but a calculation that gives one.
Idris converts between the two by itself: it wraps up the argument in the call, and works it out where an `Integer` is needed.

A lazy argument that is used twice is worked out twice.

### Lazy fields

A constructor can have a lazy field.
The value is then built only as far as somebody looks:

```idris
data Scroll = End | Line String (Lazy Scroll)

numbered : Integer -> Scroll
numbered n = Line "line \{show n}" (numbered (n + 1))
```

`numbered 1` has no end, but that does no harm, as each step makes only one line, and a delayed rest.

A function that reads the scroll looks like any other recursive function.
It has to stop by itself, here after a number of lines:

```idris
firstLines : Nat -> Scroll -> List String
firstLines Z _ = []
firstLines _ End = []
firstLines (S k) (Line text rest) = text :: firstLines k rest
```

```idris
firstLines 3 (numbered 1) -- => ["line 1", "line 2", "line 3"]
```
