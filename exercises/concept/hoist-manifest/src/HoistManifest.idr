module HoistManifest

public export
data Checked a = Ok a | Faults (List String)

public export
record Manifest where
  constructor MkManifest
  rider : String
  load : Nat
  lamps : Nat

export
checkRider : String -> Checked String
checkRider rider = if rider == "" then Faults ["no rider"] else Ok rider

export
checkLoad : Nat -> Checked Nat
checkLoad load =
  if load > 300 then Faults ["\{show load} kg is too heavy"] else Ok load

export
checkLamps : Nat -> Checked Nat
checkLamps lamps = if lamps == 0 then Faults ["no lamp"] else Ok lamps

export
Functor Checked where
  map f (Ok value) = Ok (f value)
  map _ (Faults list) = Faults list

export
sharedLoad : Maybe Nat -> Maybe Nat -> Maybe Nat
sharedLoad load1 load2 = ?sharedLoad_rhs

export
Applicative Checked where
  pure value = ?pureChecked_rhs
  checkedFunction <*> checkedValue = ?applyChecked_rhs

export
checkManifest : String -> Nat -> Nat -> Checked Manifest
checkManifest rider load lamps = ?checkManifest_rhs

export
checkCrew : List (String, Nat, Nat) -> Checked (List Manifest)
checkCrew entries = ?checkCrew_rhs
