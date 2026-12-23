module Main

import System
import Tester
import Tester.Runner

import Data.SortedSet
import GottaSnatchEmAll

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

mine : SortedSet String
mine = fromList ["Newthree", "Phiery", "Scientuna"]

theirs : SortedSet String
theirs = fromList ["Garilord", "Scientuna"]

hers : SortedSet String
hers = fromList ["Bitterfree", "Newthree", "Scientuna"]

testCards : String -> Lazy (SortedSet String) -> List String -> Test
testCards description actual expected =
  testEq description (Prelude.toList actual) expected

tests : List Test
tests =
  [ testCards "1. a collection without duplicates"  (newCollection ["Scientuna", "Newthree"]) ["Newthree", "Scientuna"]
  , testCards "1. a collection with duplicates"     (newCollection ["Scientuna", "Newthree", "Newthree"]) ["Newthree", "Scientuna"]
  , testCards "1. an empty collection"              (newCollection []) []
  , testEq "2. a new card is new"                   (fst (addCard "Garilord" mine)) True
  , testCards "2. a new card is added"              (snd (addCard "Garilord" mine)) ["Garilord", "Newthree", "Phiery", "Scientuna"]
  , testEq "2. an old card is not new"              (fst (addCard "Phiery" mine)) False
  , testCards "2. an old card changes nothing"      (snd (addCard "Phiery" mine)) ["Newthree", "Phiery", "Scientuna"]
  , testEq "3. a good trade"                        (map Prelude.toList (tradeCard "Phiery" "Garilord" mine)) (Just ["Garilord", "Newthree", "Scientuna"])
  , testEq "3. a card that you do not have"         (map Prelude.toList (tradeCard "Bitterfree" "Garilord" mine)) Nothing
  , testEq "3. a card that you have already"        (map Prelude.toList (tradeCard "Phiery" "Scientuna" mine)) Nothing
  , testEq "3. a card for itself"                   (map Prelude.toList (tradeCard "Phiery" "Phiery" mine)) Nothing
  , testEq "4. two extra cards"                     (extraCards mine theirs) 2
  , testEq "4. one extra card"                      (extraCards theirs mine) 1
  , testEq "4. no extra cards"                      (extraCards mine mine) 0
  , testEq "5. cards of two collections"            (boringCards mine [hers]) ["Newthree", "Scientuna"]
  , testEq "5. cards of three collections"          (boringCards mine [hers, theirs]) ["Scientuna"]
  , testEq "5. no friends"                          (boringCards mine []) ["Newthree", "Phiery", "Scientuna"]
  , testEq "5. no boring cards"                     (boringCards mine [fromList ["Garilord"]]) []
  , testEq "6. total of two collections"            (totalCards [mine, theirs]) 4
  , testEq "6. total of three collections"          (totalCards [mine, theirs, hers]) 5
  , testEq "6. total of no collections"             (totalCards []) 0
  , testEq "7. split shiny cards"                   (splitShinyCards (fromList ["Shiny Phiery", "Scientuna", "Shiny Garilord", "Newthree"])) (["Shiny Garilord", "Shiny Phiery"], ["Newthree", "Scientuna"])
  , testEq "7. shiny elsewhere in the name"         (splitShinyCards (fromList ["Shinyduck", "Not Shiny Newthree"])) ([], ["Not Shiny Newthree", "Shinyduck"])
  , testEq "7. split an empty collection"           (splitShinyCards (fromList (the (List String) []))) ([], [])
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
