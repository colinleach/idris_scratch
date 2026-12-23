module Main

import System
import Tester
import Tester.Runner

import Control.Monad.Trans
import Data.IORef
import RiddleGuardian

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

testIO : (Eq a, Show a) => String -> Lazy (IO a) -> a -> Test
testIO description action expected = test description $ do
  pure ()
  actual <- lift action
  assertEq actual expected

-- Gives a function that needs to say something a `say` that collects the
-- lines in a list, and returns them.
linesOf : ((String -> IO ()) -> IO a) -> IO (List String)
linesOf action = do
  lines <- newIORef []
  _ <- action (\line => modifyIORef lines (++ [line]))
  readIORef lines

-- An action that gives the next answer each time it is carried out.
answers : List String -> IO (IO String)
answers list = do
  rest <- newIORef list
  pure $ do
    (answer :: others) <- readIORef rest
      | [] => pure ""
    writeIORef rest others
    pure answer

-- Carries out a function that needs to say and hear something.
talk : List String -> ((String -> IO ()) -> IO String -> IO a) -> IO (List String)
talk list action = do
  listen <- answers list
  linesOf (\say => action say listen)

result : List String -> ((String -> IO ()) -> IO String -> IO a) -> IO a
result list action = do
  listen <- answers list
  action (\_ => pure ()) listen

riddles : List (String, String)
riddles =
  [ ("What is 2 + 2?", "4")
  , ("What has hands, but cannot clap?", "Clock")
  , ("What gets wetter the more it dries?", "A towel")
  ]

tests : List Test
tests =
  [ testIO "1. welcome one traveler"             (linesOf (\say => welcome say ["Sefa"])) ["Halt, Sefa!", "Answer my riddles."]
  , testIO "1. welcome several travelers"        (linesOf (\say => welcome say ["Sefa", "Tobin", "Ilva"])) ["Halt, Sefa!", "Halt, Tobin!", "Halt, Ilva!", "Answer my riddles."]
  , testIO "1. welcome nobody"                   (linesOf (\say => welcome say [])) ["Answer my riddles."]
  , testIO "2. a simple answer"                  (readAnswer (pure "4")) "4"
  , testIO "2. spaces and an uppercase letter"   (readAnswer (pure "  Clock ")) "clock"
  , testIO "2. a space inside the answer"        (readAnswer (pure " A TOWEL")) "a towel"
  , testIO "2. no answer"                        (readAnswer (pure "")) ""
  , testEq "3. the right answer"                 (checkAnswer "Clock" "clock") True
  , testEq "3. the wrong answer"                 (checkAnswer "Clock" "glove") False
  , testIO "4. what is said after a right answer" (talk [" clock"] (\say, listen => askRiddle say listen ("What has hands, but cannot clap?", "Clock"))) ["What has hands, but cannot clap?", "Correct!"]
  , testIO "4. what is said after a wrong answer" (talk ["Glove"] (\say, listen => askRiddle say listen ("What has hands, but cannot clap?", "Clock"))) ["What has hands, but cannot clap?", "Wrong, the answer was Clock."]
  , testIO "4. result of a right answer"         (result ["4"] (\say, listen => askRiddle say listen ("What is 2 + 2?", "4"))) True
  , testIO "4. result of a wrong answer"         (result ["5"] (\say, listen => askRiddle say listen ("What is 2 + 2?", "4"))) False
  , testIO "5. what is said in a trial"          (talk ["4", "Glove", "a towel"] (\say, listen => runTrial say listen riddles))
      [ "What is 2 + 2?"
      , "Correct!"
      , "What has hands, but cannot clap?"
      , "Wrong, the answer was Clock."
      , "What gets wetter the more it dries?"
      , "Correct!"
      , "You scored 2 out of 3."
      ]
  , testIO "5. score of a trial"                 (result ["4", "Glove", "a towel"] (\say, listen => runTrial say listen riddles)) 2
  , testIO "5. score with no right answers"      (result ["5"] (\say, listen => runTrial say listen riddles)) 0
  , testIO "5. a trial without riddles"          (talk [] (\say, listen => runTrial say listen [])) ["You scored 0 out of 0."]
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
