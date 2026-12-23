module Main

import System
import Tester
import Tester.Runner

import BlorkemonCards

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

newthree : Card
newthree = MkCard "Newthree" 120 False Good

scientuna : Card
scientuna = MkCard "Scientuna" 6 True Worn

bitterfree : Card
bitterfree = MkCard "Bitterfree" 6 False Mint

forgetfoot : Card
forgetfoot = MkCard "Forgetfoot" 80 True Worn

-- The tests compare the names on sorted cards, since the exercise's type has
-- no `==` or `show`.
testCards : String -> Lazy (List Card) -> List String -> Test
testCards description actual expected =
  testEq description (map (\card => card.monster) actual) expected

tests : List Test
tests =
  [ testEq "1. a worn card before a good one"        (compare Worn Good) LT
  , testEq "1. a mint card after a good one"         (compare Mint Good) GT
  , testEq "1. a mint card after a worn one"         (compare Mint Worn) GT
  , testEq "1. the same condition"                   (compare Good Good) EQ
  , testEq "1. an operator that uses compare"        (Worn < Mint) True
  , testEq "1. the best of three conditions"         (max Good (max Mint Worn) == Mint) True
  , testEq "2. more power"                           (comparePower newthree scientuna) GT
  , testEq "2. less power"                           (comparePower scientuna newthree) LT
  , testEq "2. the same power"                       (comparePower scientuna bitterfree) EQ
  , testCards "3. sort three cards"                  (sortByMonster [scientuna, newthree, bitterfree]) ["Bitterfree", "Newthree", "Scientuna"]
  , testCards "3. sort cards that are in order"      (sortByMonster [forgetfoot, newthree]) ["Forgetfoot", "Newthree"]
  , testCards "3. sort no cards"                     (sortByMonster []) []
  , testCards "4. shiny cards first"                 (sortByCoolness [newthree, scientuna]) ["Scientuna", "Newthree"]
  , testCards "4. better condition first"            (sortByCoolness [newthree, bitterfree]) ["Bitterfree", "Newthree"]
  , testCards "4. more power first"                  (sortByCoolness [scientuna, forgetfoot]) ["Forgetfoot", "Scientuna"]
  , testCards "4. sort four cards"                   (sortByCoolness [bitterfree, scientuna, newthree, forgetfoot]) ["Forgetfoot", "Scientuna", "Bitterfree", "Newthree"]
  , testEq "5. more power, but not shiny"            (compareShinyPower newthree scientuna) GT
  , testEq "5. the same power, and the second is shiny" (compareShinyPower bitterfree scientuna) LT
  , testEq "5. the same power, and the first is shiny" (compareShinyPower scientuna bitterfree) GT
  , testEq "5. the same power, and both are shiny"   (compareShinyPower scientuna (MkCard "Fishfry" 6 True Mint)) EQ
  , testEq "6. the first card wins"                  (expectedWinner newthree scientuna) "Newthree"
  , testEq "6. the second card wins"                 (expectedWinner bitterfree scientuna) "Scientuna"
  , testEq "6. too close to call"                    (expectedWinner bitterfree (MkCard "Fishfry" 6 False Worn)) "too close to call"
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
