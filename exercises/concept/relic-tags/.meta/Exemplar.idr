module RelicTags

import Control.Monad.State

export
nextTag : State Nat Nat
nextTag = do
  tag <- get
  put (tag + 1)
  pure tag

export
skipTags : Nat -> State Nat ()
skipTags count = modify (+ count)

export
labelFind : String -> State Nat String
labelFind name = do
  tag <- nextTag
  pure "\{name}: \{show tag}"

export
labelFinds : List String -> State Nat (List String)
labelFinds names = traverse labelFind names

export
runDay : Nat -> List String -> (Nat, List String)
runDay firstTag names = runState firstTag (labelFinds names)

export
runWeek : Nat -> List (List String) -> List (List String)
runWeek firstTag days = evalState firstTag (traverse labelFinds days)
