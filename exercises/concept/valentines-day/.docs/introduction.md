# Introduction

## Data Types

You can define types of your own, and list exactly the values that they have.

### A choice between values

```idris
data Season = Spring | Summer | Autumn | Winter
```

`Season` is the type, and `Spring`, `Summer`, `Autumn` and `Winter` are its *constructors*.
All of them start with a capital letter.
A value of type `Season` is one of these four, and there are no others.

Constructors are used as values, and as patterns:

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

### Constructors with arguments

A constructor can hold other values.
The types of its arguments follow its name:

```idris
data Shape
  = Circle Double
  | Rectangle Double Double
  | Dot
```

To make a value, use the constructor like a function, as in `Rectangle 3 4`.

In a pattern, names in place of the arguments give access to what the constructor holds.
Such a pattern needs parentheses:

```idris
area : Shape -> Double
area (Circle radius) = 3.14 * radius * radius
area (Rectangle width height) = width * height
area Dot = 0
```

```idris
area (Rectangle 3 4) -- => 12.0
```

A constructor can hold values of your own types too:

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

Idris does not know how to compare the values of a new type with `==`, or how to `show` them.
Use pattern matching instead.
The REPL can still display such a value, as it does in the examples of the exercise, but your program cannot turn it into a string.
