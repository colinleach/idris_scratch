module GuardiansScale

import Data.List
import Data.Nat
import Data.So

export
cross : (load : Nat) -> {auto 0 ok : LTE load 20} -> String
cross load = ?cross_rhs

export
tryToCross : Nat -> String
tryToCross load = ?tryToCross_rhs

export
crossTogether : (load1 : Nat) -> (load2 : Nat) -> {auto 0 ok : LTE (load1 + load2) 20} -> String
crossTogether load1 load2 = ?crossTogether_rhs

export
callFirst : (names : List String) -> {auto 0 ok : NonEmpty names} -> String
callFirst names = ?callFirst_rhs

export
callNext : List String -> String
callNext names = ?callNext_rhs

export
answer : (word : String) -> {auto 0 ok : So (length word >= 5)} -> String
answer word = ?answer_rhs

export
tryWords : List String -> Maybe String
tryWords words = ?tryWords_rhs
