module RiddleGuardian

import Data.String

export
welcome : (String -> IO ()) -> List String -> IO ()
welcome say travelers = do
  for_ travelers (\traveler => say "Halt, \{traveler}!")
  say "Answer my riddles."

export
readAnswer : IO String -> IO String
readAnswer listen = do
  line <- listen
  pure (toLower (trim line))

export
checkAnswer : String -> String -> Bool
checkAnswer expected answer = toLower expected == answer

export
askRiddle : (String -> IO ()) -> IO String -> (String, String) -> IO Bool
askRiddle say listen (riddle, expected) = do
  say riddle
  answer <- readAnswer listen
  let isRight = checkAnswer expected answer
  say (if isRight then "Correct!" else "Wrong, the answer was \{expected}.")
  pure isRight

export
runTrial : (String -> IO ()) -> IO String -> List (String, String) -> IO Nat
runTrial say listen riddles = do
  results <- traverse (askRiddle say listen) riddles
  let score = length (filter (== True) results)
  say "You scored \{show score} out of \{show (length riddles)}."
  pure score
