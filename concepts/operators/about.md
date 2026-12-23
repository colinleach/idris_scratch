# About

An operator is a function whose name is made of symbols, and which is written between its arguments.
Idris lets you define new ones, and give the usual ones a meaning for your own types.

## Defining an operator

```idris
private infixl 6 +%

||| Add a percentage to an amount.
(+%) : Double -> Double -> Double
amount +% percentage = amount + amount * percentage / 100
```

```idris
200 +% 10 -- => 220.0
200 +% 10 +% 50 -- => 330.0
```

An operator's name may contain the symbols `:+-*\/=.?|&><!@$%^~#`.
In its signature, and wherever it is used like an ordinary function, it goes in parentheses.

### Fixity

The first line is a [*fixity declaration*][ref-docs-operators], and is compulsory.
It says how to read an expression without parentheses:

- `infixl` groups to the left: `a +% b +% c` means `(a +% b) +% c`;
- `infixr` groups to the right, like `::` and `&&`;
- `infix` does not group at all, like `==`, so `a == b == c` is an error;
- `prefix` is for an operator with one argument, written before it.

The number is the *precedence*, where a higher number binds more tightly.
These are the most important ones:

| Precedence | Operators |
| ---------- | --------- |
| 9 | `.` (right), `*` and `/` (left) |
| 8 | `+` and `-` (left) |
| 7 | `::` and `++` (right) |
| 6 | `==`, `/=`, `<`, `>`, `<=`, `>=` (none) |
| 5 | `&&` (right) |
| 4 | `\|\|` (right) |
| 0 | `$` (right), `\|>` (left) |

`private` means that only this module can use the fixity.
Write `export infixl` if other modules need the operator, as they do in an exercise.
Without either word there is a warning.

A function name in backticks can have a fixity as well, as in ``private infixl 8 `plus` ``.

## Arithmetic for your own type

`+`, `-` and `*` are methods of [interfaces][concept-interfaces] in [`Prelude.Num`][ref-api-num], so your own types can implement them:

| Interface | Methods |
| --------- | ------- |
| `Num` | `+`, `*`, `fromInteger` |
| `Neg` | `negate`, `-` |
| `Abs` | `abs` |
| `Fractional` | `/`, `recip` |
| `Integral` | `div`, `mod` |

```idris
record Vector where
  constructor MkVector
  x : Integer
  y : Integer

Num Vector where
  MkVector a b + MkVector c d = MkVector (a + c) (b + d)
  MkVector a b * MkVector c d = MkVector (a * c) (b * d)
  fromInteger n = MkVector n n

Neg Vector where
  negate (MkVector a b) = MkVector (negate a) (negate b)
  MkVector a b - MkVector c d = MkVector (a - c) (b - d)

Abs Vector where
  abs (MkVector a b) = MkVector (abs a) (abs b)
```

```idris
MkVector 1 2 + MkVector 10 20 -- => MkVector 11 22
MkVector 1 2 - MkVector 10 20 -- => MkVector -9 -18
abs (MkVector (-9) 18) -- => MkVector 9 18
sum [MkVector 1 2, MkVector 3 4] -- => MkVector 4 6
```

`sum` works as well, since it demands only `Num`.

Leaving out `*` or `fromInteger` is an error, even if one of them makes little sense for the type.
If so, it may be better not to implement `Num`, and to define an operator of your own.

### Literals

A literal such as `5` means `fromInteger 5`.
So with `Num` implemented, a whole number can stand for a value of your type:

```idris
MkVector 1 2 + 5 -- => MkVector 6 7
```

This explains the message `Can't find an implementation for Num String`, for a number where a string is expected.
In the same way, `2.5` needs `FromDouble`, and `"text"` needs [`FromString`][ref-docs-literals].

### A unary minus

`-v` means `negate v`:

```idris
negated : Vector
negated = -(MkVector 1 2)
```

```idris
negated.y -- => -2
```

## Scaling

Both sides of `*` have the same type, so `*` cannot multiply a vector by a number.
Define another operator for this:

```idris
private infixl 9 *.

(*.) : Integer -> Vector -> Vector
k *. MkVector a b = MkVector (k * a) (k * b)
```

```idris
3 *. MkVector 1 2 + MkVector 1 1 -- => MkVector 4 7
```

The precedence, the same as that of `*`, makes it bind more tightly than `+`.

## Use new operators sparingly

A new symbol tells the reader nothing, and is hard to search for.
A function with a good name is usually better.
Operators are worth it where they are used often, and where the notation is already familiar, as for vectors.

[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[ref-api-num]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Num.html
[ref-docs-literals]: https://idris2.readthedocs.io/en/latest/reference/overloadedlit.html
[ref-docs-operators]: https://idris2.readthedocs.io/en/latest/reference/operators.html
