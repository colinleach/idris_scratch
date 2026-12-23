module RelicTags

import Control.Monad.State

export
nextTag : State Nat Nat
nextTag = ?nextTag_rhs

export
skipTags : Nat -> State Nat ()
skipTags count = ?skipTags_rhs

export
labelFind : String -> State Nat String
labelFind name = ?labelFind_rhs

export
labelFinds : List String -> State Nat (List String)
labelFinds names = ?labelFinds_rhs

export
runDay : Nat -> List String -> (Nat, List String)
runDay firstTag names = ?runDay_rhs

export
runWeek : Nat -> List (List String) -> List (List String)
runWeek firstTag days = ?runWeek_rhs
