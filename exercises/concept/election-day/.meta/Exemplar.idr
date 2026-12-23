module ElectionDay

import Data.IORef

export
newVoteCounter : Nat -> IO (IORef Nat)
newVoteCounter votes = newIORef votes

export
addVotes : IORef Nat -> Nat -> IO ()
addVotes counter votes = modifyIORef counter (+ votes)

export
countBallots : String -> IORef Nat -> List String -> IO ()
countBallots candidate counter ballots =
  for_ ballots (\ballot => when (ballot == candidate) (addVotes counter 1))

export
announce : String -> IORef Nat -> IO String
announce candidate counter = do
  votes <- readIORef counter
  pure "\{candidate} (\{show votes})"

export
moveVote : IORef Nat -> IORef Nat -> IO ()
moveVote from to = do
  modifyIORef from (\votes => minus votes 1)
  addVotes to 1
