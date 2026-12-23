module ElectionDay

import Data.IORef

export
newVoteCounter : Nat -> IO (IORef Nat)
newVoteCounter votes = ?newVoteCounter_rhs

export
addVotes : IORef Nat -> Nat -> IO ()
addVotes counter votes = ?addVotes_rhs

export
countBallots : String -> IORef Nat -> List String -> IO ()
countBallots candidate counter ballots = ?countBallots_rhs

export
announce : String -> IORef Nat -> IO String
announce candidate counter = ?announce_rhs

export
moveVote : IORef Nat -> IORef Nat -> IO ()
moveVote from to = ?moveVote_rhs
