# Introduction

## Totality

A function is *total* if it gives an answer for every possible argument.
It has to cover every case, which Idris always checks, and it has to finish, which Idris checks if you ask.

### `total`

Write `total` before the signature:

```idris
total
sumTo : Nat -> Nat
sumTo Z = 0
sumTo (S k) = S k + sumTo k
```

Now the program compiles only if Idris can see that the function always finishes.

In every recursive call, some argument must be a smaller *part* of what was matched.
`k` is a part of `S k`, and `xs` is a part of `x :: xs`.
The result of a calculation, such as `n - 1`, is not:

```idris
total
countDown : Integer -> List Integer
countDown 0 = [0] -- Error: countDown is not total
countDown n = n :: countDown (n - 1)
```

And Idris is right to complain: `countDown (-1)` never reaches `0`.

### Fuel

Sometimes the next argument has to be calculated.
Then a second one can limit the number of steps.
It is known as *fuel*: each step burns one, so the function has to stop when none is left.

`div` and `mod` on `Nat` need `import Data.Nat`:

```idris
import Data.Nat

total
halvings : (fuel : Nat) -> Nat -> Nat
halvings Z _ = 0
halvings _ 0 = 0
halvings (S fuel) n = 1 + halvings fuel (div n 2)
```

```idris
halvings 20 20 -- => 5
```

`(fuel : Nat)` means the same as `Nat`, with a name for the reader.

Here, the number itself is always enough fuel, since each step makes it smaller.
A second function can hide this detail:

```idris
total
countHalvings : Nat -> Nat
countHalvings n = halvings n n
```

If the fuel may run out, return a `Maybe`, with `Nothing` for that case.

### `partial`

`partial` before a signature tells Idris not to check a function at all.
A total function cannot call one that misses a case, or that may not finish.
