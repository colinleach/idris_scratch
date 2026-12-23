# About

## Comparing values

| Operator | Meaning |
| -------- | ------- |
| `==` | equal |
| `/=` | not equal |
| `<` | less than |
| `<=` | less than or equal |
| `>` | greater than |
| `>=` | greater than or equal |

Each gives a `Bool`:

```idris
3 < 5 -- => True
3 == 5 -- => False
3 /= 5 -- => True
```

Note that "not equal" is `/=`, and not `!=`.

Both sides must have the same type, so [convert][concept-numbers] one of them first if they differ.

A single `=` is for definitions, and is not a comparison.
It also has a meaning inside types, in the [Equality Proofs concept][concept-equality-proofs], so an `=` in the wrong place can give a confusing message.

Comparisons bind less tightly than arithmetic, and more tightly than `&&` and `||`, so these need no parentheses:

```idris
2 + 2 == 4 && 3 < 5 -- => True
```

They cannot be chained as in Python.
Write `0 <= n && n < 10`, and not `0 <= n < 10`:

```idris
isDigit' : Integer -> Bool
isDigit' n = 0 <= n && n < 10
```

### Comparing `Double` values

Because of rounding errors, two calculations that should give the same `Double` may differ slightly:

```idris
the Double (0.1 + 0.2) == 0.3 -- => False
```

Compare the size of the difference instead:

```idris
closeTo : Double -> Double -> Bool
closeTo x y = abs (x - y) < 0.000001
```

```idris
closeTo (0.1 + 0.2) 0.3 -- => True
```

## `if`

`if` chooses between two results:

```idris
ticketPrice : Integer -> Integer
ticketPrice age = if age < 12 then 5 else 9
```

```idris
ticketPrice 10 -- => 5
ticketPrice 30 -- => 9
```

In Python and JavaScript, `if` is a statement, which runs some code or not.
In Idris it is an *expression*, with a value, like the conditional operator `? :` in JavaScript and Java.
Several things follow:

- There is no `return`: the value of the chosen branch is the value of the whole.
- `else` is compulsory, since the expression needs a value in every case.
- Both branches must have the same type.
- An `if` can be used wherever a value can, such as inside a calculation.

```idris
fare : Integer -> Bool -> Integer
fare zones isChild = 2 + zones * (if isChild then 1 else 3)
```

```idris
fare 4 True -- => 6
fare 4 False -- => 14
```

The condition must be a `Bool`: a number or a string does not count as true or false.

## Several conditions

There is no special keyword for `else if`.
An `if` in the `else` branch does the job:

```idris
waterState : Double -> String
waterState celsius =
  if celsius <= 0 then "ice"
  else if celsius < 100 then "water"
  else "steam"
```

```idris
waterState 20 -- => "water"
```

The values in quotes are strings, which the [Strings concept][concept-strings] covers.

The conditions are tried from the top, and the first one that is `True` decides.
So the second condition does not need to check that `celsius` is above `0`.

The branches can go on lines of their own, if they are indented further than the start of the definition.

## Leaving out an `if`

An `if` that gives `True` or `False` is not needed, since the condition is already the answer:

```idris
-- Longer than necessary:
isAdult' : Integer -> Bool
isAdult' age = if age >= 18 then True else False

-- Better:
isAdult : Integer -> Bool
isAdult age = age >= 18
```

`min` and `max` replace another common pattern:

```idris
min 3 8 -- => 3
max 3 8 -- => 8
```

To keep a number inside a range, use both:

```idris
clampPercentage : Integer -> Integer
clampPercentage n = max 0 (min 100 n)
```

```idris
clampPercentage 130 -- => 100
```

## Other ways to choose

To choose by comparing one value with several fixed ones, [pattern matching][concept-pattern-matching] is usually clearer than a chain of `if`s.
The compiler can then check that no case has been forgotten.

[concept-equality-proofs]: https://exercism.org/tracks/idris/concepts/equality-proofs
[concept-numbers]: https://exercism.org/tracks/idris/concepts/numbers
[concept-pattern-matching]: https://exercism.org/tracks/idris/concepts/pattern-matching
[concept-strings]: https://exercism.org/tracks/idris/concepts/strings
