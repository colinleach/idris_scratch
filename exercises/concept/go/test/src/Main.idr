module Main

import System
import Tester
import Tester.Runner

import Go

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The tests compare the parts of a game, since the exercise's types have no
-- `==` or `show`.
playerName : Player -> String
playerName Black = "Black"
playerName White = "White"

parts : Game -> (Nat, Nat, String, String)
parts game = (game.capturedByBlack, game.capturedByWhite, playerName game.player, game.error)

testRules : String -> Lazy (Either String Game) -> Either String (Nat, Nat, String, String) -> Test
testRules description actual expected =
  testEq description (map parts actual) expected

start : Game
start = MkGame 0 0 Black ""

later : Game
later = MkGame 3 5 White ""

allowed : Game -> Either String Game
allowed = Right

forbidden : String -> Game -> Either String Game
forbidden message _ = Left message

captureTwo : Game -> Game
captureTwo game = { capturedByBlack $= (+ 2) } game

-- This rule can only be passed after a capture.
needsCapture : Game -> Either String Game
needsCapture game = if game.capturedByBlack == 0 then Left "no liberty" else Right game

-- These rules change the game, to show whether its changes are passed on.
addOne : Game -> Either String Game
addOne game = Right ({ capturedByWhite $= (+ 1) } game)

double : Game -> Either String Game
double game = Right ({ capturedByWhite $= (* 2) } game)

turn : Game -> Either String Game
turn game = applyRules allowed captureTwo allowed allowed game

tests : List Test
tests =
  [ testRules "1. there are stones left"           (bowlRule 12 later) (Right (3, 5, "White", ""))
  , testRules "1. the last stone"                  (bowlRule 1 start) (Right (0, 0, "Black", ""))
  , testRules "1. no stones left"                  (bowlRule 0 later) (Left "no stones left")
  , testRules "2. both rules allow it"             (bothRules allowed allowed start) (Right (0, 0, "Black", ""))
  , testRules "2. the first rule is broken"        (bothRules (forbidden "first") allowed start) (Left "first")
  , testRules "2. the second rule is broken"       (bothRules allowed (forbidden "second") start) (Left "second")
  , testRules "2. both rules are broken"           (bothRules (forbidden "first") (forbidden "second") start) (Left "first")
  , testRules "2. both rules change the game"      (bothRules addOne double later) (Right (3, 12, "White", ""))
  , testRules "3. all rules allow it"              (applyRules allowed captureTwo allowed allowed start) (Right (2, 0, "White", ""))
  , testRules "3. the turn passes to Black"        (applyRules allowed captureTwo allowed allowed later) (Right (5, 5, "Black", ""))
  , testRules "3. the point is taken"              (applyRules (forbidden "point") captureTwo allowed allowed start) (Left "point")
  , testRules "3. no liberty"                      (applyRules allowed captureTwo (forbidden "liberty") (forbidden "ko") start) (Left "liberty")
  , testRules "3. ko"                              (applyRules allowed captureTwo allowed (forbidden "ko") start) (Left "ko")
  , testRules "3. the point rule comes before the capture" (applyRules needsCapture captureTwo allowed allowed start) (Left "no liberty")
  , testRules "3. the capture comes before the liberty rule" (applyRules allowed captureTwo needsCapture allowed start) (Right (2, 0, "White", ""))
  , testRules "3. every rule can change the game"  (applyRules addOne captureTwo double addOne later) (Right (5, 13, "Black", ""))
  , testEq "4. a turn without an error"            (parts (playTurn turn start)) (2, 0, "White", "")
  , testEq "4. a turn with an error"               (parts (playTurn (forbidden "ko") later)) (3, 5, "White", "ko")
  , testRules "5. three turns"                     (playAll [turn, addOne, double] start) (Right (2, 2, "White", ""))
  , testRules "5. a broken rule in the middle"     (playAll [turn, forbidden "ko", forbidden "point"] start) (Left "ko")
  , testRules "5. no turns"                        (playAll [] later) (Right (3, 5, "White", ""))
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
