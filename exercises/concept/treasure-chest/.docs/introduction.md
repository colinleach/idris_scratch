# Introduction

## Generics

Some functions do not care what type of value they work on.
A *generic* function is written once, for all types.

### Type variables

A name in a type that starts with a lower-case letter is a *type variable*, and stands for any type:

```idris
exchange : (a, b) -> (b, a)
exchange (x, y) = (y, x)
```

```idris
exchange (1, "one") -- => ("one", 1)
```

The same variable means the same type everywhere in a signature:

```idris
firstOr : a -> List a -> a
firstOr fallback [] = fallback
firstOr _ (x :: _) = x
```

```idris
firstOr 0 [7, 8] -- => 7
firstOr "none" [] -- => "none"
```

Inside a generic function, nothing is known about a value of type `a`.
It can be passed on, stored or returned, but not added, compared or shown.

### Generic data types

A data type can have parameters, which go after its name:

```idris
data Delivery a
  = Arrived a
  | Delayed Nat a
  | Lost
```

So there can be a `Delivery String`, a `Delivery Integer`, and so on.

```idris
contents : Delivery a -> Maybe a
contents (Arrived item) = Just item
contents (Delayed _ item) = Just item
contents Lost = Nothing
```

```idris
contents (Delayed 3 "books") -- => Just "books"
```

`Maybe` and `List` are defined in the same way.

A function can change what is inside, and so the type:

```idris
convert : (a -> b) -> Delivery a -> Delivery b
convert f (Arrived item) = Arrived (f item)
convert f (Delayed days item) = Delayed days (f item)
convert _ Lost = Lost
```

```idris
convert show (Arrived 42) -- => Arrived "42"
```
