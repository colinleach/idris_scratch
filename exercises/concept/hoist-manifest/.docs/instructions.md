# Instructions

The old hoist in the mine moves for nobody who has not handed in a manifest: who rides, with a load of how many kilograms, and with how many lamps.
The last clerk sent people away at the first mistake, and one mistake at a time.
You do better: you read the whole manifest, and name every fault in it at once.

The stub already has these definitions:

```idris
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
```

Leave them as they are.

- A `Checked a` is the result of a check: a value that passed, or the list of the faults that were found.
- The three checks each find one kind of fault.

## 1. Share the cage

Two riders may share the cage, but each of them is weighed first.
A load that has not been weighed yet is `Nothing`.

Define the function `sharedLoad`, of type `Maybe Nat -> Maybe Nat -> Maybe Nat`.
It takes the loads of two riders, and returns the load of both together.
If one of them is not known, it returns `Nothing`.

```idris
sharedLoad (Just 80) (Just 95) -- => Just 175
sharedLoad (Just 80) Nothing -- => Nothing
```

## 2. Collect the faults

Complete the implementation of `Applicative` for `Checked`.

- `pure` returns its value as one that passed.
- `<*>` applies a checked function to a checked value.
  When both passed, the result is the function applied to the value, and it passed too.
  Otherwise, the result holds every fault of both, with those of the function first.

```idris
(+) <$> checkLoad 100 <*> checkLamps 2 -- => Ok 102
(+) <$> checkLoad 400 <*> checkLamps 0 -- => Faults ["400 kg is too heavy", "no lamp"]
```

## 3. Check a manifest

Define the function `checkManifest`, of type `String -> Nat -> Nat -> Checked Manifest`.
It takes the name of the rider, the load, and the number of lamps.
It returns the manifest if all three pass their checks, and otherwise every fault, in the order of the arguments.

```idris
checkManifest "Sefa" 110 2 -- => Ok (MkManifest "Sefa" 110 2)
checkManifest "" 450 0 -- => Faults ["no rider", "450 kg is too heavy", "no lamp"]
```

## 4. Check the crew

Define the function `checkCrew`, of type `List (String, Nat, Nat) -> Checked (List Manifest)`.
It takes a list of entries, each with a rider's name, a load and a number of lamps.
It returns the manifests of all the entries if every one passes, and otherwise every fault of every entry, in order.

```idris
checkCrew [("Sefa", 110, 2), ("Tobin", 140, 1)] -- => Ok [MkManifest "Sefa" 110 2, MkManifest "Tobin" 140 1]
checkCrew [("Sefa", 110, 0), ("", 140, 1)] -- => Faults ["no lamp", "no rider"]
```
