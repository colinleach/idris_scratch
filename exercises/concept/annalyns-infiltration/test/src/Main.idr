module Main

import System
import Tester
import Tester.Runner

import AnnalynsInfiltration

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. no fast attack while the knight is awake"                (canFastAttack True) False
  , testEq "1. fast attack while the knight is sleeping"                (canFastAttack False) True
  , testEq "2. spy with nobody awake"                                   (canSpy False False False) False
  , testEq "2. spy with prisoner awake"                                 (canSpy False False True) True
  , testEq "2. spy with archer awake"                                   (canSpy False True False) True
  , testEq "2. spy with archer and prisoner awake"                      (canSpy False True True) True
  , testEq "2. spy with knight awake"                                   (canSpy True False False) True
  , testEq "2. spy with knight and prisoner awake"                      (canSpy True False True) True
  , testEq "2. spy with knight and archer awake"                        (canSpy True True False) True
  , testEq "2. spy with knight, archer and prisoner awake"              (canSpy True True True) True
  , testEq "3. signal with nobody awake"                                (canSignalPrisoner False False) False
  , testEq "3. signal with prisoner awake"                              (canSignalPrisoner False True) True
  , testEq "3. signal with archer awake"                                (canSignalPrisoner True False) False
  , testEq "3. signal with archer and prisoner awake"                   (canSignalPrisoner True True) False
  , testEq "4. free without the dog, nobody awake"                      (canFreePrisoner False False False False) False
  , testEq "4. free without the dog, prisoner awake"                    (canFreePrisoner False False True False) True
  , testEq "4. free without the dog, archer awake"                      (canFreePrisoner False True False False) False
  , testEq "4. free without the dog, archer and prisoner awake"         (canFreePrisoner False True True False) False
  , testEq "4. free without the dog, knight awake"                      (canFreePrisoner True False False False) False
  , testEq "4. free without the dog, knight and prisoner awake"         (canFreePrisoner True False True False) False
  , testEq "4. free without the dog, knight and archer awake"           (canFreePrisoner True True False False) False
  , testEq "4. free without the dog, knight, archer and prisoner awake" (canFreePrisoner True True True False) False
  , testEq "4. free with the dog, nobody awake"                         (canFreePrisoner False False False True) True
  , testEq "4. free with the dog, prisoner awake"                       (canFreePrisoner False False True True) True
  , testEq "4. free with the dog, archer awake"                         (canFreePrisoner False True False True) False
  , testEq "4. free with the dog, archer and prisoner awake"            (canFreePrisoner False True True True) False
  , testEq "4. free with the dog, knight awake"                         (canFreePrisoner True False False True) True
  , testEq "4. free with the dog, knight and prisoner awake"            (canFreePrisoner True False True True) True
  , testEq "4. free with the dog, knight and archer awake"              (canFreePrisoner True True False True) False
  , testEq "4. free with the dog, knight, archer and prisoner awake"    (canFreePrisoner True True True True) False
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
