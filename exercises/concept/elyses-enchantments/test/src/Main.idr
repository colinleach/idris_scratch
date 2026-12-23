module Main

import System
import Tester
import Tester.Runner

import Data.Vect
import ElysesEnchantments

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The compiler checks that some decks are not accepted.
failing "Mismatch between"
  noCard : Integer
  noCard = topCard []

failing "Mismatch between"
  oneCard : Vect 1 Integer
  oneCard = swapTopTwo [5]

tests : List Test
tests =
  [ testEq "1. top of four cards"               (topCard [5, 9, 7, 1]) 5
  , testEq "1. top of one card"                 (topCard [8]) 8
  , testEq "2. add to a deck"                   (addToTop 8 [5, 9, 7, 1]) [8, 5, 9, 7, 1]
  , testEq "2. add to an empty deck"            (addToTop 8 []) [8]
  , testEq "3. remove from five cards"          (removeTop [3, 2, 6, 4, 8]) [2, 6, 4, 8]
  , testEq "3. remove the only card"            (removeTop [3]) []
  , testEq "4. swap in a deck of four"          (swapTopTwo [5, 9, 7, 1]) [9, 5, 7, 1]
  , testEq "4. swap in a deck of two"           (swapTopTwo [2, 3]) [3, 2]
  , testEq "5. add under a deck"                (addToBottom 8 [5, 9, 7, 1]) [5, 9, 7, 1, 8]
  , testEq "5. add under an empty deck"         (addToBottom 8 []) [8]
  , testEq "6. remove the last of five cards"   (removeBottom [8, 5, 9, 7, 1]) [8, 5, 9, 7]
  , testEq "6. remove the last of two cards"    (removeBottom [8, 5]) [8]
  , testEq "6. remove the last card of all"     (removeBottom [8]) []
  , testEq "7. compare two decks"               (sameCards [1, 2, 3, 4] [1, 5, 3, 2]) [True, False, True, False]
  , testEq "7. compare two empty decks"         (sameCards [] []) []
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
