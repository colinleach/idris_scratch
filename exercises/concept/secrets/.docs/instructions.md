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

## 6. Decrypt a value

Now you can put the steps together.
Each value of the message hides one character, and you and your friend share a key, which is a mask.

Your friend started with the code of the character, and moved its bits one place to the left.
That left the rightmost bit free, as a marker:

- if the marker is 0, nothing else was done;
- if the marker is 1, the bits were flipped as well, with the key as the mask.

Define the function `decrypt`, of type `Bits8 -> Bits8 -> Bits8`.
It takes a value and the key.
If the marker of the value is 1, it first flips the bits of the value with the key.
In both cases, it then moves the bits one place back to the right, so that the marker disappears.
Use your functions from tasks 1, 3 and 5.

```idris
decrypt 0b10010000 0b01010100 -- => 72
decrypt 0b10000111 0b01010100 -- => 105
```

In binary, the results are `0b01001000` and `0b01101001`.
They are the codes of the letters `H` and `i`.

The last test decrypts the whole message from your friend.
