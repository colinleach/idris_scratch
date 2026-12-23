# About

Some functions do not care what type of value they work on.
Reversing a list is the same work for numbers and for strings.
A *generic* function is written once, for all types.

## Type variables

A name in a type that starts with a lower-case letter is a *type variable*, and stands for any type:

```idris
exchange : (a, b) -> (b, a)
exchange (x, y) = (y, x)
```

```idris
exchange (1, "one") -- => ("one", 1)
```

Whoever calls the function chooses the types, and Idris works out the choice from the arguments.
Here, `a` is `Integer` and `b` is `String`.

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

The default, the elements and the result all have one type, so `firstOr 0 ["a"]` is an error.

Any lower-case name will do.
Short ones, such as `a` and `b`, are usual, and longer ones, such as `key` and `value`, can help.

You have used generic functions all along: `length`, `reverse`, `fst` and `map` are generic.

## Working without knowing the type

Inside a generic function, nothing is known about a value of type `a`.
It can be passed on, stored or returned, but not added, compared or shown:

```idris
increase : a -> a
increase x = x + 1 -- Error: Can't find an implementation for Num a.
```

This may look like a weakness, but it makes types informative.
A function of type `List a -> List a` cannot invent elements, or change them.
Whatever it does, every element of the result comes from the argument.

A function that needs more can take another function as an argument:

```idris
joinWith : (a -> String) -> List a -> String
joinWith describe [] = ""
joinWith describe (x :: xs) = describe x ++ ";" ++ joinWith describe xs
```

```idris
joinWith show [1, 2] -- => "1;2;"
```

A constraint, such as `Show a =>`, is another way, which the [Interfaces concept][concept-interfaces] covers.

## Generic data types

A [data type][concept-data-types] can have parameters, which go after its name:

```idris
data Delivery a
  = Arrived a
  | Delayed Nat a
  | Lost
```

`Delivery` can hold any type of thing: a `Delivery String`, or a `Delivery Integer`.

```idris
contents : Delivery a -> Maybe a
contents (Arrived item) = Just item
contents (Delayed _ item) = Just item
contents Lost = Nothing
```

```idris
contents (Delayed 3 "books") -- => Just "books"
```

`Maybe` and `List` are defined in the same way, in the library.
A parameter in a type may be another generic type, as in `List (Delivery String)`; note the parentheses.

[Records][concept-records] can have parameters too:

```idris
record Labelled a where
  constructor MkLabelled
  label : String
  content : a

relabel : String -> Labelled a -> Labelled a
relabel new item = { label := new } item

convert : (a -> b) -> Labelled a -> Labelled b
convert f (MkLabelled label content) = MkLabelled label (f content)
```

```idris
convert show (MkLabelled "answer" 42) -- => MkLabelled "answer" "42"
```

The type of `convert` says that the content may change its type.

## Types have types

In Idris, types are values, and so they have a type themselves, called `Type`:

```idris
:t Integer -- => Integer : Type
:t Labelled -- => Main.Labelled : Type -> Type
```

`Labelled` is a function: it takes a type, and returns one.
That is why `Labelled` alone cannot be the type of a value, while `Labelled String` can.

## Parameters that are not used

A parameter does not have to appear in any constructor:

```idris
data Meters = InMeters
data Feet = InFeet

record Distance unit where
  constructor MkDistance
  amount : Double

add : Distance unit -> Distance unit -> Distance unit
add x y = MkDistance (x.amount + y.amount)

runway : Distance Meters
runway = MkDistance 2500

wrong : Distance Meters
wrong = add runway (the (Distance Feet) (MkDistance 10)) -- Error: Mismatch between: Feet and Meters.
```

This is a [*phantom type*][web-phantom].
It costs nothing when the program runs, but the compiler uses it to keep apart values that must not be mixed.

## Where the variables come from

A type variable is an extra argument, which Idris adds and fills in for you.
The [Implicit Arguments concept][concept-implicit-arguments] shows how to see it and use it.

[concept-data-types]: https://exercism.org/tracks/idris/concepts/data-types
[concept-implicit-arguments]: https://exercism.org/tracks/idris/concepts/implicit-arguments
[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[concept-records]: https://exercism.org/tracks/idris/concepts/records
[web-phantom]: https://wiki.haskell.org/Phantom_type
