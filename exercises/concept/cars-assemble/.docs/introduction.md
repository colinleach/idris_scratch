# Introduction

## Conditionals

### Comparing values

`==` (equal), `/=` (not equal), `<`, `<=`, `>` and `>=` compare two values of the same type, and give a `Bool`:

```idris
3 < 5 -- => True
3 == 5 -- => False
3 /= 5 -- => True
```

They bind less tightly than arithmetic, and more tightly than `&&` and `||`:

```idris
2 + 2 == 4 && 3 < 5 -- => True
```

Comparisons cannot be chained: write `0 <= n && n < 10`, and not `0 <= n < 10`.

### `if`

`if` chooses between two results:

```idris
ticketPrice : Integer -> Integer
ticketPrice age = if age < 12 then 5 else 9
```

```idris
ticketPrice 10 -- => 5
ticketPrice 30 -- => 9
```

This is an expression, with a value, and not a statement.
So `else` is compulsory, and both branches must have the same type.

For more than two results, put another `if` after `else`:

```idris
groupPrice : Integer -> Integer
groupPrice people =
  if people < 5 then people * 9
  else if people < 20 then people * 8
  else 150
```

```idris
groupPrice 10 -- => 80
```

The conditions are tried from the top, and the first one that is `True` decides.
So the second condition does not need to check that there are at least `5` people.

If an `if` takes several lines, indent all of them further than the start of the definition.
An `else` in the first column gives the message `Expected 'else'.`

If the result is a `Bool`, there is no need for an `if`, because the condition is already the answer:

```idris
isAdult : Integer -> Bool
isAdult age = age >= 18
```
