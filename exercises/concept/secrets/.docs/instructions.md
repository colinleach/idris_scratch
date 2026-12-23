# Instructions

A friend has sent you a message with an important secret.
To keep others from reading it, the friend has scrambled it by changing its bits.
You are to write the functions that help to decrypt it.

All the values and masks are numbers of 8 bits, of type `Bits8`.
Idris shows them in decimal, so the binary form of each result is given below its example.

## 1. Shift back the bits

The first step is to undo a shift, by moving the bits back to the right.

Define the function `shiftBack`, of type `Bits8 -> Fin 8 -> Bits8`.
It takes a value and a number of places.
It returns the value moved that many places to the right, with zeros coming in on the left.

`Fin 8` is the type of the numbers from 0 to 7, which are the only amounts that make sense for 8 bits.
You can write such a number like any other.

```idris
shiftBack 0b1001 2 -- => 2
```

In binary, the result is `0b0010`.

## 2. Set some bits

Define the function `setBits`, of type `Bits8 -> Bits8 -> Bits8`.
It takes a value and a mask.
It returns the value with a 1 in every position where the mask has a 1, and the other bits unchanged.

```idris
setBits 0b0110 0b0101 -- => 7
```

In binary, the result is `0b0111`.

## 3. Flip specific bits

Define the function `flipBits`, of type `Bits8 -> Bits8 -> Bits8`.
It takes a value and a mask.
It returns the value with every bit turned over where the mask has a 1, and the other bits unchanged.

```idris
flipBits 0b1100 0b0101 -- => 9
```

In binary, the result is `0b1001`.

## 4. Clear specific bits

Define the function `clearBits`, of type `Bits8 -> Bits8 -> Bits8`.
It takes a value and a mask.
It returns the value with a 0 in every position where the mask has a 1, and the other bits unchanged.

```idris
clearBits 0b0110 0b0101 -- => 2
```

In binary, the result is `0b0010`.

## 5. Check a single bit

Define the function `isBitSet`, of type `Bits8 -> Fin 8 -> Bool`.
It takes a value and a position, where 0 is the rightmost bit, and 7 the leftmost.
It returns `True` if the bit at that position is 1, and `False` if it is 0.

```idris
isBitSet 0b0101 2 -- => True
isBitSet 0b0101 1 -- => False
```
