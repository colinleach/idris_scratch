module RiddleGuardian

import Data.String

export
welcome : (String -> IO ()) -> List String -> IO ()
welcome say travelers = ?welcome_rhs

export
readAnswer : IO String -> IO String
readAnswer listen = ?readAnswer_rhs

export
checkAnswer : String -> String -> Bool
checkAnswer expected answer = ?checkAnswer_rhs

export
askRiddle : (String -> IO ()) -> IO String -> (String, String) -> IO Bool
askRiddle say listen riddle = ?askRiddle_rhs

export
runTrial : (String -> IO ()) -> IO String -> List (String, String) -> IO Nat
runTrial say listen riddles = ?runTrial_rhs
