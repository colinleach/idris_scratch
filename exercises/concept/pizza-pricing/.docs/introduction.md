# Introduction

## Recursive Types

A data type can refer to itself:

```idris
data Train
  = Engine
  | Wagon String Train
```

A train is an engine, or a wagon with some cargo behind another train.
So a train can have any number of wagons:

```idris
freight : Train
freight = Wagon "coal" (Wagon "timber" (Wagon "coal" Engine))
```

A list has the same form: it is `[]`, or an element in front of another list.

### Functions follow the type

A function on such a type is usually recursive in the same places as the type:

```idris
wagons : Train -> Nat
wagons Engine = 0
wagons (Wagon _ rest) = 1 + wagons rest

carries : String -> Train -> Bool
carries _ Engine = False
carries wanted (Wagon cargo rest) = cargo == wanted || carries wanted rest
```

```idris
wagons freight -- => 3
carries "timber" freight -- => True
```

Write one clause for each constructor, and one recursive call for each place where the type contains itself.
Then you only have to decide how to combine the results.

### More than one

A constructor can contain the type twice, and a type can have several recursive constructors:

```idris
data Expr
  = Number Integer
  | Negate Expr
  | Add Expr Expr

evaluate : Expr -> Integer
evaluate (Number n) = n
evaluate (Negate a) = 0 - evaluate a
evaluate (Add a b) = evaluate a + evaluate b
```

```idris
evaluate (Add (Number 3) (Negate (Number 1))) -- => 2
```
