# Hints

## General

- The library documentation describes the functions in [`Data.Bits`][ref-api-bits].
- The [Bitwise Operations concept][concept-bitwise-operations] shows what each operation does with a mask.
- It helps to write down the value, the mask and the result in binary, one below the other.

## 1. Shift back the bits

- There is one function for shifting to the left, and one for shifting to the right.

## 2. Set some bits

- Which operation gives a 1 if at least one of two bits is 1?

## 3. Flip specific bits

- Which operation gives a 1 if exactly one of two bits is 1?

## 4. Clear specific bits

- Keeping some bits is easier than clearing the others.
- Turn the mask into one that has a 1 for every bit that you want to keep.

## 5. Check a single bit

- After a shift, the interesting bit is the rightmost one.
- A mask with a single 1 then keeps only that bit, and the result is a number that you can compare.

## 6. Decrypt a value

- The marker is the bit at position 0, and it decides between two results, as in the [Conditionals concept][concept-conditionals].
- The order matters: the key fits the value as it is before the shift.
- An argument that is itself a function call needs parentheses.

[concept-bitwise-operations]: https://exercism.org/tracks/idris/concepts/bitwise-operations
[concept-conditionals]: https://exercism.org/tracks/idris/concepts/conditionals
[ref-api-bits]: https://idris-lang.github.io/Idris2/base/docs/Data.Bits.html
