module GuardiansScale

import Data.List
import Data.Nat
import Data.So

export
cross : (load : Nat) -> {auto 0 ok : LTE load 20} -> String
cross load = "You may cross with \{show load} kg."

export
answer : (word : String) -> {auto 0 ok : So (length word >= 5)} -> String
answer word = "The guardian hears: \{word}"

export
crossTogether : (load1 : Nat) -> (load2 : Nat) -> {auto 0 ok : LTE (load1 + load2) 20} -> String
crossTogether load1 load2 = cross (load1 + load2)

export
tryTogether : Nat -> Nat -> String
tryTogether load1 load2 =
  case isLTE (load1 + load2) 20 of
    Yes ok => crossTogether load1 load2
    No _ => "The bridge does not bear \{show (load1 + load2)} kg."

export
callFirst : (names : List String) -> {auto 0 ok : NonEmpty names} -> String
callFirst (name :: _) = "Step on the scale, \{name}."

export
callNext : List String -> String
callNext [] = "Nobody is waiting."
callNext (name :: rest) = callFirst (name :: rest)

export
tryWords : List String -> Maybe String
tryWords [] = Nothing
tryWords (word :: rest) =
  case choose (length word >= 5) of
    Left ok => Just (answer word)
    Right _ => tryWords rest
