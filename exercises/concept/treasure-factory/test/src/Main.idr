module Main

import System
import Tester
import Tester.Runner

import TreasureFactory

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The compiler checks that nobody can skip a stage.
failing "Mismatch between"
  sellTooEarly : String
  sellTooEarly = sell (LockedChest "open sesame" "a ruby")

failing "Mismatch between"
  lockTwice : Chest Locked
  lockTwice = lock "abc" (LockedChest "open sesame" "a ruby")

openParts : Maybe (Chest Open) -> Maybe String
openParts (Just (OpenChest treasure)) = Just treasure
openParts Nothing = Nothing

lockedParts : Chest Locked -> (String, String)
lockedParts (LockedChest password treasure) = (password, treasure)

checkedParts : Maybe (Chest Checked) -> Maybe (String, String)
checkedParts (Just (CheckedChest inspector treasure)) = Just (inspector, treasure)
checkedParts Nothing = Nothing

ruby : Chest Locked
ruby = LockedChest "open sesame" "a ruby"

tests : List Test
tests =
  [ testEq "1. lock a chest"                   (lockedParts (lock "open sesame" (OpenChest "a ruby"))) ("open sesame", "a ruby")
  , testEq "1. lock a chest with a bad password" (lockedParts (lock "abc" (OpenChest "a sword"))) ("abc", "a sword")
  , testEq "2. the right password"             (openParts (unlock "open sesame" ruby)) (Just "a ruby")
  , testEq "2. the wrong password"             (openParts (unlock "open sesami" ruby)) Nothing
  , testEq "3. a good password"                (checkedParts (check "Grim" ruby)) (Just ("Grim", "a ruby"))
  , testEq "3. a password of eight characters" (checkedParts (check "Vex" (LockedChest "12345678" "a sword"))) (Just ("Vex", "a sword"))
  , testEq "3. a password of seven characters" (checkedParts (check "Vex" (LockedChest "1234567" "a sword"))) Nothing
  , testEq "4. sell a chest"                   (sell (CheckedChest "Grim" "a ruby")) "Sold: a ruby, checked by Grim"
  , testEq "4. sell another chest"             (sell (CheckedChest "Vex" "a sword")) "Sold: a sword, checked by Vex"
  , testEq "5. describe an open chest"         (describe (OpenChest "a sword")) "an open chest with a sword"
  , testEq "5. describe a locked chest"        (describe ruby) "a locked chest"
  , testEq "5. describe a checked chest"       (describe (CheckedChest "Vex" "a sword")) "a chest checked by Vex"
  , testEq "6. a chest that is sold"           (makeAndSell "Grim" "open sesame" "a ruby") (Just "Sold: a ruby, checked by Grim")
  , testEq "6. a chest that is not sold"       (makeAndSell "Grim" "abc" "a ruby") Nothing
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
