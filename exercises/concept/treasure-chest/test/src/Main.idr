module Main

import System
import Tester
import Tester.Runner

import TreasureChest

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The tests compare the parts of a chest, since the exercise's type has no
-- `==` or `show`.
parts : Chest a -> (String, a)
parts (MkChest password treasure) = (password, treasure)

bothParts : (Chest a, Chest b) -> ((String, a), (String, b))
bothParts (chest1, chest2) = (parts chest1, parts chest2)

maybeParts : Maybe (Chest a) -> Maybe (String, a)
maybeParts (Just chest) = Just (parts chest)
maybeParts Nothing = Nothing

ruby : Chest String
ruby = MkChest "abc" "ruby"

coins : Chest Integer
coins = MkChest "abc" 100

numbers : Chest (List Integer)
numbers = MkChest "123" [1, 2, 3]

tests : List Test
tests =
  [ testEq "1. right password for a string"         (getTreasure "abc" ruby) (Just "ruby")
  , testEq "1. right password for a list"           (getTreasure "123" numbers) (Just [1, 2, 3])
  , testEq "1. wrong password"                      (getTreasure "123" coins) Nothing
  , testEq "2. double the coins"                    (parts (changeTreasure (* 2) coins)) ("abc", 200)
  , testEq "2. change the type of the treasure"     (parts (changeTreasure length numbers)) ("123", 3)
  , testEq "3. swap a string and a list"            (bothParts (swapTreasures (ruby, numbers))) (("abc", [1, 2, 3]), ("123", "ruby"))
  , testEq "3. swap two treasures of the same type" (bothParts (swapTreasures (ruby, MkChest "xyz" "opal"))) (("abc", "opal"), ("xyz", "ruby"))
  , testEq "4. combine chests with the same password" (maybeParts (combineChests ruby coins)) (Just ("abc", ("ruby", 100)))
  , testEq "4. combine chests with different passwords" (maybeParts (combineChests ruby numbers)) Nothing
  , testEq "5. open some of the chests"             (openAll "abc" [ruby, MkChest "xyz" "opal", MkChest "abc" "pearl"]) ["ruby", "pearl"]
  , testEq "5. open none of the chests"             (openAll "123" [coins, MkChest "xyz" 5]) []
  , testEq "5. no chests to open"                   (openAll "abc" (the (List (Chest Integer)) [])) []
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
