module Main

import System
import Tester
import Tester.Runner

import Data.Fin
import Secrets

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The message from the friend, and the key to it.
message : List Bits8
message =
  [ 168, 133, 159, 64, 131, 202, 242, 21, 135
  , 230, 64, 191, 220, 157, 159, 228, 21, 232
  , 208, 159, 64, 143, 151, 232, 9
  ]

sharedKey : Bits8
sharedKey = 0b01010100

readMessage : List Bits8 -> String
readMessage values = pack (map (\value => chr (cast (decrypt value sharedKey))) values)

tests : List Test
tests =
  [ testEq "1. shift by two places"           (shiftBack 0b1001 2) 0b0010
  , testEq "1. shift by no places"            (shiftBack 0b1001 0) 0b1001
  , testEq "1. shift the leftmost bit"        (shiftBack 0b10000000 7) 0b00000001
  , testEq "1. zeros come in on the left"     (shiftBack 0b11110000 3) 0b00011110
  , testEq "2. set two bits"                  (setBits 0b0110 0b0101) 0b0111
  , testEq "2. set bits in the left half"     (setBits 0b01010000 0b11000001) 0b11010001
  , testEq "2. set no bits"                   (setBits 0b10011001 0) 0b10011001
  , testEq "3. flip two bits"                 (flipBits 0b1100 0b0101) 0b1001
  , testEq "3. flip all bits"                 (flipBits 0b11001010 0xFF) 0b00110101
  , testEq "3. flip no bits"                  (flipBits 0b11001010 0) 0b11001010
  , testEq "4. clear two bits"                (clearBits 0b0110 0b0101) 0b0010
  , testEq "4. clear bits in the left half"   (clearBits 0b11110000 0b10010000) 0b01100000
  , testEq "4. clear all bits"                (clearBits 0b10110110 0xFF) 0
  , testEq "4. clear no bits"                 (clearBits 0b10110110 0) 0b10110110
  , testEq "5. a bit that is 1"               (isBitSet 0b0101 2) True
  , testEq "5. a bit that is 0"               (isBitSet 0b0101 1) False
  , testEq "5. a bit with others on its left"  (isBitSet 0b11111111 3) True
  , testEq "5. the rightmost bit"             (isBitSet 0b11111110 0) False
  , testEq "5. the leftmost bit"              (isBitSet 0b10000000 7) True
  , testEq "6. a value whose marker is 0"     (decrypt 0b10010000 0b01010100) 0b01001000
  , testEq "6. a value whose marker is 1"     (decrypt 0b10000111 0b01010100) 0b01101001
  , testEq "6. another key"                   (decrypt 0b10000111 0b11110000) 0b00111011
  , testEq "6. a key that flips nothing"      (decrypt 0b10000111 0) 0b01000011
  , testEq "6. the message from your friend"  (readMessage message) "The key is under the mat."
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
