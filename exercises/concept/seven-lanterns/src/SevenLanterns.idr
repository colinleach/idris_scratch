module SevenLanterns

import Data.Fin
import Data.Vect

export
lanternName : Fin 7 -> String
lanternName lantern = ?lanternName_rhs

export
nextLantern : Fin 7 -> Fin 7
nextLantern lantern = ?nextLantern_rhs

export
addOffering : Fin 7 -> String -> Vect 7 (List String) -> Vect 7 (List String)
addOffering lantern offering ring = ?addOffering_rhs

export
swapOfferings : Fin 7 -> Fin 7 -> Vect 7 (List String) -> Vect 7 (List String)
swapOfferings lantern1 lantern2 ring = ?swapOfferings_rhs

export
toLantern : Nat -> Maybe (Fin 7)
toLantern number = ?toLantern_rhs

export
offeringsAt : Nat -> Vect 7 (List String) -> List String
offeringsAt number ring = ?offeringsAt_rhs
