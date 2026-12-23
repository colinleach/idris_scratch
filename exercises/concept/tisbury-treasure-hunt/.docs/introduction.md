# Introduction

## Tuples

A *tuple* holds a fixed number of values, which can have different types.
Parentheses and commas make both the value and its type:

```idris
player : (String, Integer)
player = ("Ada", 42)
```

A tuple of two values is also called a *pair*.

### Taking a tuple apart

Pattern matching gives names to the parts:

```idris
scoreLine : (String, Integer) -> String
scoreLine (name, score) = "\{name}: \{show score}"
```

```idris
scoreLine player -- => "Ada: 42"
```

`scoreLine` has one parameter, which is a pair.

For a pair, `fst` and `snd` return the first and the second part:

```idris
fst player -- => "Ada"
snd player -- => 42
```

### Returning several values

A function has a single result, but it can be a tuple:

```idris
hoursAndMinutes : Integer -> (Integer, Integer)
hoursAndMinutes minutes = (div minutes 60, mod minutes 60)
```

```idris
hoursAndMinutes 135 -- => (2, 15)
```

### Longer tuples

A tuple can have more than two parts, and tuples can be nested.
Patterns follow the same shape:

```idris
summary : (String, (Integer, Integer), Bool) -> String
summary (name, (wins, _), True) = "\{name} won \{show wins} games"
summary (name, _, False) = "\{name} did not play"
```

```idris
summary ("Ada", (3, 1), True) -- => "Ada won 3 games"
```

### Matching on two values at once

To choose by two values in a `case`, put them in a tuple:

```idris
fizzBuzz : Integer -> String
fizzBuzz n =
  case (mod n 3, mod n 5) of
    (0, 0) => "FizzBuzz"
    (0, _) => "Fizz"
    (_, 0) => "Buzz"
    _ => show n
```

```idris
fizzBuzz 10 -- => "Buzz"
```

`==` compares two tuples part by part:

```idris
player == ("Ada", 42) -- => True
player == ("Ada", 41) -- => False
```
