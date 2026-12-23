module Main

import System
import Tester
import Tester.Runner

import Data.Fin
import Data.Vect
import SevenLanterns

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

ring : Vect 7 (List String)
ring = [[], ["coin"], [], ["oil", "bread"], [], [], ["feather"]]

-- The compiler checks that there is no eighth lantern.
failing "Can't find an implementation"
  eighth : String
  eighth = lanternName 7

tests : List Test
tests =
  [ testEq "1. all the names"                    (the (Vect 7 String) (map lanternName [0, 1, 2, 3, 4, 5, 6])) ["Dawn", "Tide", "Ember", "Stone", "Wind", "Dusk", "Star"]
  , testEq "2. the lantern after Ember"          (nextLantern 2) 3
  , testEq "2. the lantern after Dawn"           (nextLantern 0) 1
  , testEq "2. the lantern after Star"           (nextLantern 6) 0
  , testEq "3. add to an offering"               (addOffering 1 "salt" ring) [[], ["coin", "salt"], [], ["oil", "bread"], [], [], ["feather"]]
  , testEq "3. the first offering of a lantern"  (addOffering 5 "salt" ring) [[], ["coin"], [], ["oil", "bread"], [], ["salt"], ["feather"]]
  , testEq "4. swap two offerings"               (swapOfferings 1 3 ring) [[], ["oil", "bread"], [], ["coin"], [], [], ["feather"]]
  , testEq "4. swap with a lantern without offerings" (swapOfferings 6 0 ring) [["feather"], ["coin"], [], ["oil", "bread"], [], [], []]
  , testEq "4. swap a lantern with itself"       (swapOfferings 3 3 ring) ring
  , testEq "5. the number of a lantern"          (toLantern 1) (Just 1)
  , testEq "5. the largest number"               (toLantern 6) (Just 6)
  , testEq "5. a number that is just too large"  (toLantern 7) Nothing
  , testEq "5. a number that is far too large"   (toLantern 90) Nothing
  , testEq "6. offerings at a lantern"           (offeringsAt 3 ring) ["oil", "bread"]
  , testEq "6. a lantern without offerings"      (offeringsAt 0 ring) []
  , testEq "6. offerings at no lantern"          (offeringsAt 7 ring) []
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
