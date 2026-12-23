# About

You can define types of your own, and list exactly the values that they have.

## A choice between values

[`data`][ref-docs-data] starts the definition of a type:

```idris
data Season = Spring | Summer | Autumn | Winter
```

`Season` is the *type*, and `Spring`, `Summer`, `Autumn` and `Winter` are its *data constructors*, often just called constructors.
All of them start with a capital letter.
A value of type `Season` is one of these four, and there are no others.

Constructors are used as values, and as [patterns][concept-pattern-matching]:

```idris
averageHigh : Season -> Integer
averageHigh Spring = 15
averageHigh Summer = 25
averageHigh Autumn = 14
averageHigh Winter = 5
```

```idris
averageHigh Summer -- => 25
```

Idris checks that no constructor has been forgotten, so there is no need for a `_` at the end.
It is better to leave it out.
When you add a constructor to a type, the compiler then points to every function that needs a new clause.

Compared with a string such as `"summer"`, a type of your own makes a misspelled name an error before the program runs.
Compared with a `Bool`, it says what the values mean: `Open` and `Closed` are clearer than `True` and `False`.

## Constructors with arguments

A constructor can hold other values.
The types of its arguments follow its name:

```idris
data Shape
  = Circle Double
  | Rectangle Double Double
  | Dot
```

A constructor with arguments is used like a function, whose result is a value of the type:

```idris
:t Rectangle -- => Main.Rectangle : Double -> Double -> Shape
Rectangle 3 4 -- => Rectangle 3.0 4.0
```

In a pattern, names in place of the arguments give access to what the constructor holds.
Such a pattern needs parentheses:

```idris
area : Shape -> Double
area (Circle radius) = pi * radius * radius
area (Rectangle width height) = width * height
area Dot = 0
```

```idris
area (Rectangle 3 4) -- => 12.0
```

Without the parentheses, `area Circle radius` would look like two arguments.

This is the only way to reach the values inside, and it always checks which constructor was used.
So it is not possible to ask for the radius of a rectangle by mistake.

Patterns can be nested, and can contain literals:

```idris
isUnitSquare : Shape -> Bool
isUnitSquare (Rectangle 1 1) = True
isUnitSquare _ = False
```

Types can be built from other types:

```idris
data Activity = Walk Season Integer | StayIn

describe : Activity -> String
describe (Walk Winter _) = "a cold walk"
describe (Walk _ hours) = "a walk of \{show hours} hours"
describe StayIn = "a book"
```

```idris
describe (Walk Autumn 2) -- => "a walk of 2 hours"
```

## Types like this in other languages

These are known as [*algebraic data types*][wiki-adt], or sum types.
An `enum` in Java or C# is like a type whose constructors have no arguments.
In Rust, an `enum` can hold values as well, and TypeScript has discriminated unions.

## A new type starts with nothing

Idris does not know how to compare or show the values of a new type:

```idris
isSummer : Season -> Bool
isSummer season = season == Summer -- Error: Can't find an implementation for Eq Season.
```

The same goes for `show`.
Use pattern matching for the comparison:

```idris
isSummer : Season -> Bool
isSummer Summer = True
isSummer _ = False
```

The [Interfaces concept][concept-interfaces] shows how to provide `==` and `show`.

Your editor can write one equation for each constructor, as the [Interactive Editing concept][concept-interactive-editing] shows.

## The long form

There is a second way to write a type, which gives the full type of each constructor:

```idris
data Transport : Type where
  Bicycle : Transport
  Train : Integer -> Transport
```

It means the same as `data Transport = Bicycle | Train Integer`.
The [Indexed Types concept][concept-indexed-types] needs this form.

## Types you already know

`Bool` is an ordinary type like these, defined in the library as `data Bool = False | True`.

A type can also refer to itself, as in the [Recursive Types concept][concept-recursive-types], or have a parameter, as in the [Generics concept][concept-generics].
For a type with a single constructor and several named parts, use a [record][concept-records].

[concept-generics]: https://exercism.org/tracks/idris/concepts/generics
[concept-indexed-types]: https://exercism.org/tracks/idris/concepts/indexed-types
[concept-interactive-editing]: https://exercism.org/tracks/idris/concepts/interactive-editing
[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[concept-pattern-matching]: https://exercism.org/tracks/idris/concepts/pattern-matching
[concept-records]: https://exercism.org/tracks/idris/concepts/records
[concept-recursive-types]: https://exercism.org/tracks/idris/concepts/recursive-types
[ref-docs-data]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#data-types
[wiki-adt]: https://en.wikipedia.org/wiki/Algebraic_data_type
