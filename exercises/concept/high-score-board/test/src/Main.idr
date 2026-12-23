module Main

import System
import Tester
import Tester.Runner

import Data.SortedMap
import HighScoreBoard

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

board : SortedMap String Integer
board = fromList [("Dave", 300), ("Amil", 500), ("Rose", 0)]

testBoard : String -> Lazy (SortedMap String Integer) -> List (String, Integer) -> Test
testBoard description actual expected =
  testEq description (kvList actual) expected

tests : List Test
tests =
  [ testBoard "1. a new board"                     createScoreBoard [("The Best Ever", 1000000)]
  , testBoard "2. add a player to an empty board"  (addPlayer "Kay" 120 empty) [("Kay", 120)]
  , testBoard "2. add a player to a board"         (addPlayer "Kay" 120 board) [("Amil", 500), ("Dave", 300), ("Kay", 120), ("Rose", 0)]
  , testBoard "3. remove a player"                 (removePlayer "Dave" board) [("Amil", 500), ("Rose", 0)]
  , testBoard "3. remove a player who is not there" (removePlayer "Kay" board) [("Amil", 500), ("Dave", 300), ("Rose", 0)]
  , testBoard "4. increase a score"                (updateScore "Dave" 50 board) [("Amil", 500), ("Dave", 350), ("Rose", 0)]
  , testBoard "4. increase a score of zero"        (updateScore "Rose" 10 board) [("Amil", 500), ("Dave", 300), ("Rose", 10)]
  , testBoard "4. a player who is not there"       (updateScore "Kay" 50 board) [("Amil", 500), ("Dave", 300), ("Rose", 0)]
  , testBoard "5. bonus for every player"          (applyMondayBonus board) [("Amil", 600), ("Dave", 400), ("Rose", 100)]
  , testBoard "5. bonus on an empty board"         (applyMondayBonus empty) []
  , testEq "6. score of a player"                  (getScore "Amil" board) 500
  , testEq "6. score of a player who is not there" (getScore "Kay" board) 0
  , testBoard "7. one game for each player"        (countGames [("Rose", 40), ("Amil", 25)]) [("Amil", 25), ("Rose", 40)]
  , testBoard "7. several games for a player"      (countGames [("Rose", 40), ("Amil", 25), ("Rose", 5), ("Rose", 100)]) [("Amil", 25), ("Rose", 145)]
  , testBoard "7. no games"                        (countGames []) []
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
