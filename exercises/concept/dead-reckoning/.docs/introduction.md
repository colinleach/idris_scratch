# Introduction

## Operators

An operator is a function whose name is made of symbols, and which is written between its arguments.

### Defining an operator

```idris
export infixl 6 +%

(+%) : Double -> Double -> Double
amount +% percentage = amount + amount * percentage / 100
```

```idris
200 +% 10 +% 50 -- => 330.0
```

In its signature, the operator goes in parentheses.

The first line is compulsory, and says how to read an expression without parentheses:

- `infixl` groups to the left, so `a +% b +% c` means `(a +% b) +% c`, and `infixr` to the right;
- `infix` does not group at all, so `a == b == c` is an error;
- the number is the *precedence*, where a higher number binds more tightly: `*` has 9, `+` has 8, and `==` has 6;
- `export` lets other modules use the operator in this way.
  The function needs an `export` of its own, if other modules should call it.

### Arithmetic for your own type

`+`, `-` and `*` are methods of interfaces, so your own types can implement them.
`Num` has `+`, `*` and `fromInteger`, and `Neg` has `negate` and `-`.
A type needs `Num` before it can have `Neg`:

```idris
record Money where
  constructor MkMoney
  euros : Integer
  cents : Integer

inCents : Money -> Integer
inCents money = 100 * money.euros + money.cents

fromCents : Integer -> Money
fromCents n = MkMoney (div n 100) (mod n 100)

Num Money where
  a + b = fromCents (inCents a + inCents b)
  a * b = fromCents (div (inCents a * inCents b) 100)
  fromInteger n = MkMoney n 0

Neg Money where
  negate a = fromCents (negate (inCents a))
  a - b = fromCents (inCents a - inCents b)
```

```idris
MkMoney 1 80 + MkMoney 2 50 -- => MkMoney 4 30
MkMoney 2 50 - MkMoney 1 80 -- => MkMoney 0 70
```

All the methods of an interface have to be defined, unless they have a default.

`fromInteger` gives a meaning to literals: where a `Money` is expected, `5` stands for `fromInteger 5`.

```idris
MkMoney 1 80 + 5 -- => MkMoney 6 80
```

Both sides of `*` have the same type.
To multiply by a plain number, define an operator of your own.
