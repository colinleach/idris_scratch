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
sharedLoad load1 load2 = (+) <$> load1 <*> load2

export
Applicative Checked where
  pure value = Ok value
  Ok f <*> Ok value = Ok (f value)
  Ok _ <*> Faults list = Faults list
  Faults list <*> Ok _ = Faults list
  Faults list1 <*> Faults list2 = Faults (list1 ++ list2)

export
checkManifest : String -> Nat -> Nat -> Checked Manifest
checkManifest rider load lamps =
  MkManifest <$> checkRider rider <*> checkLoad load <*> checkLamps lamps

export
checkCrew : List (String, Nat, Nat) -> Checked (List Manifest)
checkCrew entries = traverse checkEntry entries
  where
    checkEntry : (String, Nat, Nat) -> Checked Manifest
    checkEntry (rider, load, lamps) = checkManifest rider load lamps
