module Main

import System
import Tester
import Tester.Runner

import BoutiqueSuggestions

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. five sizes"                      (sizes 36 44) [36, 38, 40, 42, 44]
  , testEq "1. two sizes"                       (sizes 50 52) [50, 52]
  , testEq "1. a single size"                   (sizes 40 40) [40]
  , testEq "2. two tops and two bottoms"
      (allOutfits ["shirt", "sweater"] ["jeans", "skirt"])
      ["shirt and jeans", "shirt and skirt", "sweater and jeans", "sweater and skirt"]
  , testEq "2. one top and three bottoms"
      (allOutfits ["blouse"] ["jeans", "skirt", "shorts"])
      ["blouse and jeans", "blouse and skirt", "blouse and shorts"]
  , testEq "2. no bottoms"                      (allOutfits ["shirt", "sweater"] []) []
  , testEq "3. some outfits clash"
      (matchingOutfits [("shirt", "blue"), ("sweater", "black")] [("jeans", "blue"), ("skirt", "black")])
      ["shirt and skirt", "sweater and jeans"]
  , testEq "3. no outfit clashes"
      (matchingOutfits [("shirt", "white")] [("jeans", "blue"), ("skirt", "black")])
      ["shirt and jeans", "shirt and skirt"]
  , testEq "3. every outfit clashes"
      (matchingOutfits [("shirt", "red"), ("sweater", "red")] [("skirt", "red")])
      []
  , testEq "4. some outfits are too expensive"
      (affordableOutfits 60 [("shirt", 35), ("sweater", 20)] [("jeans", 30), ("skirt", 75), ("shorts", 25)])
      ["shirt and shorts for 60", "sweater and jeans for 50", "sweater and shorts for 45"]
  , testEq "4. every outfit is too expensive"
      (affordableOutfits 40 [("shirt", 35)] [("jeans", 30), ("skirt", 75)])
      []
  , testEq "4. no tops"                         (affordableOutfits 100 [] [("jeans", 30)]) []
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
