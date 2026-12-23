module Main

import System
import Tester
import Tester.Runner

import TracksOnTracksOnTracks

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. new list"                              newList []
  , testEq "2. existing list"                         existingList ["Idris", "Clojure", "Haskell"]
  , testEq "3. add a language to an empty list"       (addLanguage "Perl" []) ["Perl"]
  , testEq "3. add a language to a list"              (addLanguage "TypeScript" ["JavaScript", "CoffeeScript"]) ["TypeScript", "JavaScript", "CoffeeScript"]
  , testEq "4. count the languages in an empty list"  (countLanguages []) 0
  , testEq "4. count one language"                    (countLanguages ["Elm"]) 1
  , testEq "4. count several languages"               (countLanguages ["C#", "Racket", "Rust", "Ruby"]) 4
  , testEq "5. reverse an empty list"                 (reverseList []) []
  , testEq "5. reverse several languages"             (reverseList ["Prolog", "C", "Idris", "Assembly"]) ["Assembly", "Idris", "C", "Prolog"]
  , testEq "6. next language on a list"               (nextLanguage ["Gleam", "Elm"]) (Just "Gleam")
  , testEq "6. next language on an empty list"        (nextLanguage []) Nothing
  , testEq "7. empty list is not exciting"            (excitingList []) False
  , testEq "7. only Idris"                            (excitingList ["Idris"]) True
  , testEq "7. Idris first on a long list"            (excitingList ["Idris", "Lua", "Zig", "Go", "Nim"]) True
  , testEq "7. only another language"                 (excitingList ["C"]) False
  , testEq "7. Idris second of two"                   (excitingList ["Nim", "Idris"]) True
  , testEq "7. Idris second of three"                 (excitingList ["Nim", "Idris", "C"]) True
  , testEq "7. Idris second of four"                  (excitingList ["Nim", "Idris", "C", "Ada"]) False
  , testEq "7. Idris third of three"                  (excitingList ["Nim", "C", "Idris"]) False
  , testEq "7. no Idris"                              (excitingList ["Nim", "C", "Ada"]) False
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
