module Main

import System
import Tester
import Tester.Runner

import FadedInscriptions

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The tests compare the parts of a value, since the exercise's types have no
-- `==` or `show`.
shelfParts : Shelf a -> (String, List a)
shelfParts shelf = (shelf.label, shelf.items)

readingParts : Reading a -> Maybe (a, Maybe String)
readingParts (Clear value) = Just (value, Nothing)
readingParts (Faded value doubt) = Just (value, Just doubt)
readingParts Lost = Nothing

supplies : Shelf String
supplies = MkShelf "III" ["oil", "wick"]

lenses : Shelf (Reading String)
lenses = MkShelf "IV" [Clear "burning glass", Faded "moon lens" "or noon lens", Lost]

countParts : Shelf (Reading Nat) -> (String, List (Maybe (Nat, Maybe String)))
countParts shelf = (shelf.label, map readingParts shelf.items)

tests : List Test
tests =
  [ testEq "1. add one to each item"              (shelfParts (map (+ 1) (MkShelf "II" [1, 2, 3]))) ("II", [2, 3, 4])
  , testEq "1. change the type of the items"      (shelfParts (map length supplies)) ("III", [3, 4])
  , testEq "1. an empty shelf"                    (shelfParts (map (+ 1) (MkShelf "V" []))) ("V", [])
  , testEq "2. a clear reading"                   (readingParts (map (* 2) (Clear 21))) (Just (42, Nothing))
  , testEq "2. a faded reading"                   (readingParts (map (* 2) (Faded 21 "or 27"))) (Just (42, Just "or 27"))
  , testEq "2. a lost reading"                    (readingParts (map (* 2) Lost)) Nothing
  , testEq "3. a fair copy of a list"             (fairCopy ["burning glass", "moon lens"]) ["Burning glass.", "Moon lens."]
  , testEq "3. a fair copy of a reading"          (readingParts (fairCopy (Faded "moon lens" "or noon lens"))) (Just ("Moon lens.", Just "or noon lens"))
  , testEq "3. a fair copy of a shelf"            (shelfParts (fairCopy (MkShelf "I" ["oil"]))) ("I", ["Oil."])
  , testEq "3. a fair copy of nothing"            (fairCopy (the (Maybe String) Nothing)) Nothing
  , testEq "4. mark two items"                    (shelfParts (withShelfMark (MkShelf "II" [7, 9]))) ("II", [("II", 7), ("II", 9)])
  , testEq "4. mark items of another type"        (shelfParts (withShelfMark (MkShelf "III" ["oil"]))) ("III", [("III", "oil")])
  , testEq "4. mark no items"                     (shelfParts (withShelfMark (MkShelf "V" (the (List Integer) [])))) ("V", [])
  , testEq "5. count the runes"                   (countParts (runeCounts lenses)) ("IV", [Just (13, Nothing), Just (9, Just "or noon lens"), Nothing])
  , testEq "5. count the runes on an empty shelf" (countParts (runeCounts (MkShelf "V" []))) ("V", [])
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
