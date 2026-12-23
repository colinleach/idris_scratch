module Main

import System
import Tester
import Tester.Runner

import Data.Vect
import ElysesTransformativeEnchantments

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The size of a deck, and its cards as a list.
parts : (n ** Vect n Integer) -> (Nat, List Integer)
parts (n ** cards) = (n, toList cards)

three : (n ** Vect n Integer)
three = (3 ** [4, 5, 6])

tests : List Test
tests =
  [ testEq "1. double five cards"           (seeingDouble [1, 2, 3, 4, 10]) [2, 4, 6, 8, 20]
  , testEq "1. double no cards"             (seeingDouble []) []
  , testEq "2. keep two cards"              (parts (twoIsSpecial [1, 2, 3, 4, 10, 2])) (2, [2, 2])
  , testEq "2. keep every card"             (parts (twoIsSpecial [2, 2, 2])) (3, [2, 2, 2])
  , testEq "2. keep no card"                (parts (twoIsSpecial [1, 3, 4])) (0, [])
  , testEq "3. two threes"                  (parts (threeOfEachThree [1, 3, 9, 3, 7])) (9, [1, 3, 3, 3, 9, 3, 3, 3, 7])
  , testEq "3. only a three"                (parts (threeOfEachThree [3])) (3, [3, 3, 3])
  , testEq "3. no threes"                   (parts (threeOfEachThree [2, 4])) (2, [2, 4])
  , testEq "3. no cards"                    (parts (threeOfEachThree [])) (0, [])
  , testEq "4. a deck of four cards"        (parts (makeDeck [5, 9, 7, 1])) (4, [5, 9, 7, 1])
  , testEq "4. an empty deck"               (parts (makeDeck [])) (0, [])
  , testEq "5. describe three cards"        (describe three) "3 cards, worth 15 points"
  , testEq "5. describe an empty deck"      (describe (0 ** [])) "0 cards, worth 0 points"
  , testEq "6. join two decks"              (parts (joinDecks three (2 ** [1, 2]))) (5, [4, 5, 6, 1, 2])
  , testEq "6. join a deck and an empty one" (parts (joinDecks three (0 ** []))) (3, [4, 5, 6])
  , testEq "6. join two empty decks"        (parts (joinDecks (0 ** []) (0 ** []))) (0, [])
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
