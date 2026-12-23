module Main

import System
import Tester
import Tester.Runner

import PartyRobot

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. welcome Christiane"                      (welcome "Christiane") "Welcome to my party, Christiane!"
  , testEq "1. welcome a guest with two names"          (welcome "Xuan Jing") "Welcome to my party, Xuan Jing!"
  , testEq "2. birthday of a grown-up"                  (happyBirthday "Frank" 58) "Happy birthday Frank! You are now 58 years old!"
  , testEq "2. birthday of a child"                     (happyBirthday "Qwerty" 9) "Happy birthday Qwerty! You are now 9 years old!"
  , testEq "3. short name and small table number"        (guestLine "Frank" 27) "Frank       |  27"
  , testEq "3. table number of one digit"               (guestLine "Christiane" 4) "Christiane  |   4"
  , testEq "3. name and number that fill their columns" (guestLine "Maximilianus" 1234) "Maximilianus|1234"
  , testEq "4. directions to a table with two digits"
      (assignTable "Christiane" 27 "Frank" "on the left" 23)
      ("Welcome to my party, Christiane!\n"
        ++ "You have been assigned to table 027. Your table is on the left, exactly 23 meters from here.\n"
        ++ "You will be sitting next to Frank.")
  , testEq "4. directions to a table with one digit"
      (assignTable "Xuan Jing" 4 "Renata" "by the window" 9)
      ("Welcome to my party, Xuan Jing!\n"
        ++ "You have been assigned to table 004. Your table is by the window, exactly 9 meters from here.\n"
        ++ "You will be sitting next to Renata.")
  , testEq "4. directions to a table with three digits"
      (assignTable "Paula" 101 "Chioma" "straight ahead" 100)
      ("Welcome to my party, Paula!\n"
        ++ "You have been assigned to table 101. Your table is straight ahead, exactly 100 meters from here.\n"
        ++ "You will be sitting next to Chioma.")
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
