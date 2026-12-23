module Main

import System
import Tester
import Tester.Runner

import Control.Monad.Trans
import Data.IORef
import ElectionDay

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

-- The content of a new counter after an action.
after : Nat -> (IORef Nat -> IO ()) -> IO Nat
after votes action = do
  counter <- newIORef votes
  action counter
  readIORef counter

afterBoth : (Nat, Nat) -> (IORef Nat -> IORef Nat -> IO ()) -> IO (Nat, Nat)
afterBoth (votes1, votes2) action = do
  counter1 <- newIORef votes1
  counter2 <- newIORef votes2
  action counter1 counter2
  result1 <- readIORef counter1
  result2 <- readIORef counter2
  pure (result1, result2)

ballots : List String
ballots = ["Mary", "John", "Mary", "Peter", "Mary"]

tests : List Test
tests =
  [ testIO "1. a counter with some votes"          (newVoteCounter 3 >>= readIORef) 3
  , testIO "1. a counter without votes"            (newVoteCounter 0 >>= readIORef) 0
  , testIO "1. two counters are independent"
      (do counter1 <- newVoteCounter 3
          counter2 <- newVoteCounter 3
          writeIORef counter1 10
          readIORef counter2)
      3
  , testIO "2. add votes once"                     (after 3 (\counter => addVotes counter 2)) 5
  , testIO "2. add votes twice"                    (after 3 (\counter => addVotes counter 2 >> addVotes counter 5)) 10
  , testIO "2. add no votes"                       (after 3 (\counter => addVotes counter 0)) 3
  , testIO "3. count the ballots for Mary"         (after 0 (\counter => countBallots "Mary" counter ballots)) 3
  , testIO "3. keep the earlier votes"             (after 10 (\counter => countBallots "John" counter ballots)) 11
  , testIO "3. nobody votes for Rose"              (after 0 (\counter => countBallots "Rose" counter ballots)) 0
  , testIO "3. no ballots"                         (after 7 (\counter => countBallots "Mary" counter [])) 7
  , testIO "4. announce a result"                  (newIORef 51 >>= announce "Peter") "Peter (51)"
  , testIO "4. announce another result"            (newIORef 0 >>= announce "Rose") "Rose (0)"
  , testIO "4. announcing does not change the counter" (after 32 (\counter => ignore (announce "John" counter))) 32
  , testIO "5. move a vote"                        (afterBoth (10, 51) moveVote) (9, 52)
  , testIO "5. move the last vote"                 (afterBoth (1, 0) moveVote) (0, 1)
  , testIO "5. move a vote twice"                  (afterBoth (10, 51) (\from, to => moveVote from to >> moveVote from to)) (8, 53)
  , testIO "5. from a counter to itself"           (after 10 (\counter => moveVote counter counter)) 10
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
