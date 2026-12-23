module SevenLanterns

import Data.Fin
import Data.Vect

lanternNames : Vect 7 String
lanternNames = ["Dawn", "Tide", "Ember", "Stone", "Wind", "Dusk", "Star"]

export
lanternName : Fin 7 -> String
lanternName lantern = index lantern lanternNames

export
nextLantern : Fin 7 -> Fin 7
nextLantern lantern = finS lantern

export
addOffering : Fin 7 -> String -> Vect 7 (List String) -> Vect 7 (List String)
addOffering lantern offering ring = updateAt lantern (++ [offering]) ring

export
swapOfferings : Fin 7 -> Fin 7 -> Vect 7 (List String) -> Vect 7 (List String)
swapOfferings lantern1 lantern2 ring =
  replaceAt lantern1 (index lantern2 ring) (replaceAt lantern2 (index lantern1 ring) ring)

export
toLantern : Nat -> Maybe (Fin 7)
toLantern number = natToFin number 7

export
offeringsAt : Nat -> Vect 7 (List String) -> List String
offeringsAt number ring =
  case toLantern number of
    Just lantern => index lantern ring
    Nothing => []
