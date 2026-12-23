# About

A computer stores a whole number as a row of [bits][wiki-binary], each `0` or `1`.
Sometimes the bits themselves matter, for example in file formats, network protocols and encryption, or when many yes-or-no settings are packed into one number.

## Types with a fixed size

`Integer` has no fixed number of bits.
These types do:

| Type | Bits | Values |
| ---- | ---- | ------ |
| `Bits8` | 8 | 0 to 255 |
| `Bits16`, `Bits32`, `Bits64` | 16, 32, 64 | from 0 up |
| `Int8`, `Int16`, `Int32`, `Int64` | 8, 16, 32, 64 | half of them negative |
| `Int` | 64 | as `Int64` |

Literals can be written in binary, octal and hexadecimal too:

```idris
mask : Bits8
mask = 0b00001111

color : Bits32
color = 0xFF8800
```

```idris
mask -- => 15
color -- => 16746496
```

A result that does not fit wraps around, without any error:

```idris
mask * 17 + 1 -- => 0
the Bits8 (cast 300) -- => 44
the Int8 200 -- => -56
```

The first line is `255 + 1`.
`cast` converts between these types, and to and from `Integer`.

## Operations

They need the module [`Data.Bits`][ref-api-bits]:

```idris
import Data.Bits

a : Bits8
a = 0b1100

b : Bits8
b = 0b1010
```

| Operation | A bit of the result is `1` if |
| --------- | ----------------------------- |
| `a .&. b` (and) | it is `1` in both |
| `a .\|. b` (or) | it is `1` in at least one |
| `xor a b` (exclusive or) | it is `1` in exactly one |
| `complement a` (not) | it is `0` in `a` |

```idris
a .&. b -- => 8
a .|. b -- => 14
xor a b -- => 6
complement a -- => 243
```

These are `0b1000`, `0b1110`, `0b0110` and `0b11110011`.
The dots tell the operators from `&&` and `||`, which work on [`Bool`][concept-booleans].

`.&.` binds more tightly than `==`, but `.|.` binds less tightly, so `a .|. b == 14` does not compile.
Write `(a .|. b) == 14`.
In Java and JavaScript, `&` binds less tightly than `==` as well.

The REPL always shows numbers in decimal.

### Common uses

One number, the *mask*, says which bits to work on:

```idris
flags : Bits8
flags = 0b0101
```

```idris
flags .|. 0b0010 -- => 7
flags .&. 0b0100 -- => 4
flags .&. complement 0b0001 -- => 4
xor flags 0b1111 -- => 10
```

- `.|.` *sets* the bits of the mask to `1`.
- `.&.` *keeps* the bits of the mask, and sets the others to `0`.
- `.&.` with the complement *clears* the bits of the mask.
- `xor` *flips* the bits of the mask.

Applying the same `xor` twice gives the original number, which is why it is used in encryption.

## Shifts

`shiftL` moves all bits to the left, and `shiftR` to the right:

```idris
shiftL a 1 -- => 24
shiftR a 2 -- => 3
shiftL a 6 -- => 0
```

Zeros come in on one side, and bits that fall off the other are lost.
Shifting to the left by `n` multiplies by 2 to the power `n`, as long as nothing is lost, and shifting to the right divides.

On a negative number, `shiftR` keeps the sign.

The amount has to be smaller than the number of bits, and Idris checks this when it compiles:

```idris
tooFar : Bits8
tooFar = shiftL b 9 -- Error: Can't find an implementation for So
```

For an amount that is known only when the program runs, Idris needs a proof that it is small enough.
The [Proof Arguments concept][concept-proof-arguments] shows what that means.
A simple way around it is to shift by `1` repeatedly, with [recursion][concept-recursion] on a [natural number][concept-natural-numbers]:

```idris
shiftLeftBy : Nat -> Bits8 -> Bits8
shiftLeftBy Z x = x
shiftLeftBy (S k) x = shiftLeftBy k (shiftL x 1)
```

```idris
shiftLeftBy 2 a -- => 48
```

## Single bits

Bits are numbered from the right, starting at `0`:

```idris
testBit a 2 -- => True
setBit a 0 -- => 13
clearBit a 2 -- => 8
popCount a -- => 2
```

`testBit` tells whether a bit is `1`, and `popCount` counts how many are.

[concept-booleans]: https://exercism.org/tracks/idris/concepts/booleans
[concept-natural-numbers]: https://exercism.org/tracks/idris/concepts/natural-numbers
[concept-proof-arguments]: https://exercism.org/tracks/idris/concepts/proof-arguments
[concept-recursion]: https://exercism.org/tracks/idris/concepts/recursion
[ref-api-bits]: https://idris-lang.github.io/Idris2/base/docs/Data.Bits.html
[wiki-binary]: https://en.wikipedia.org/wiki/Binary_number
