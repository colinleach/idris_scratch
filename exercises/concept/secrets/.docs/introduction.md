# Introduction

## Bitwise Operations

A computer stores a whole number as a row of bits, each `0` or `1`.
Sometimes the bits themselves matter.

### Types with a fixed size

`Bits8` is the type of numbers with exactly 8 bits, from 0 to 255.
There are also `Bits16`, `Bits32` and `Bits64`.

A literal can be written in binary, after `0b`, or in hexadecimal, after `0x`:

```idris
import Data.Bits

a : Bits8
a = 0b1100

b : Bits8
b = 0b1010
```

```idris
a -- => 12
```

The REPL always shows numbers in decimal.

### Operations

They need `import Data.Bits`, as above.

```idris
a .&. b -- => 8
a .|. b -- => 14
xor a b -- => 6
complement a -- => 243
```

In binary, these are `0b1000`, `0b1110`, `0b0110` and `0b11110011`.

- `.&.` (and) gives `1` where both numbers have a `1`.
- `.|.` (or) gives `1` where at least one of them has.
- `xor` (exclusive or) gives `1` where exactly one of them has.
- `complement` (not) exchanges `0` and `1`.

With a second number that has a `1` in just the interesting places, called a *mask*:

- `.|.` sets those bits to `1`;
- `.&.` keeps those bits, and sets all the others to `0`;
- `xor` flips those bits;
- `.&.` with the `complement` of the mask sets those bits to `0`.

Put parentheses around `a .|. b` before you compare it, since `==` binds more tightly than `.|.`:

```idris
(a .|. b) == 14 -- => True
```

### Shifts

`shiftL` moves all bits to the left, and `shiftR` to the right.
Zeros come in on one side, and bits that fall off the other are lost:

```idris
shiftL a 1 -- => 24
shiftR a 2 -- => 3
```

In binary, `0b1100` has become `0b11000` and `0b11`.

The amount has to be smaller than the number of bits, and Idris checks this when it compiles.
For `Bits8`, it has the type `Fin 8`, which is the type of the numbers from 0 to 7.
