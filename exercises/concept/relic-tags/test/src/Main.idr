module Main

import System
import Tester
import Tester.Runner

import Control.Monad.State
import RelicTags

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. the next tag"                    (runState 5 nextTag) (6, 5)
  , testEq "1. another tag"                     (runState 99 nextTag) (100, 99)
  , testEq "1. two tags in a row"               (runState 5 (nextTag >>= \_ => nextTag)) (7, 6)
  , testEq "2. skip three tags"                 (runState 5 (skipTags 3)) (8, ())
  , testEq "2. skip no tags"                    (runState 5 (skipTags 0)) (5, ())
  , testEq "2. the tag after a skip"            (runState 10 (skipTags 2 >> nextTag)) (13, 12)
  , testEq "3. label a find"                    (runState 1 (labelFind "dial")) (2, "dial: 1")
  , testEq "3. label another find"              (runState 40 (labelFind "key")) (41, "key: 40")
  , testEq "4. label two finds"                 (runState 1 (labelFinds ["dial", "prism"])) (3, ["dial: 1", "prism: 2"])
  , testEq "4. label two finds of the same name" (runState 7 (labelFinds ["key", "key"])) (9, ["key: 7", "key: 8"])
  , testEq "4. label no finds"                  (runState 8 (labelFinds [])) (8, [])
  , testEq "5. a day with three finds"          (runDay 1 ["dial", "prism", "gear"]) (4, ["dial: 1", "prism: 2", "gear: 3"])
  , testEq "5. a day without finds"             (runDay 40 []) (40, [])
  , testEq "6. three days"                      (runWeek 1 [["dial", "prism"], [], ["gear"]]) [["dial: 1", "prism: 2"], [], ["gear: 3"]]
  , testEq "6. a week that starts with another tag" (runWeek 100 [["key"], ["lens", "key"]]) [["key: 100"], ["lens: 101", "key: 102"]]
  , testEq "6. no days"                         (runWeek 1 []) []
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
