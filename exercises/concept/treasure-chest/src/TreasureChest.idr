module TreasureChest

import Data.List

public export
data Chest a = MkChest String a

export
getTreasure : String -> Chest a -> Maybe a
getTreasure password chest = ?getTreasure_rhs

export
changeTreasure : (a -> b) -> Chest a -> Chest b
changeTreasure spell chest = ?changeTreasure_rhs

export
swapTreasures : (Chest a, Chest b) -> (Chest b, Chest a)
swapTreasures chests = ?swapTreasures_rhs

export
combineChests : Chest a -> Chest b -> Maybe (Chest (a, b))
combineChests chest1 chest2 = ?combineChests_rhs

export
openAll : String -> List (Chest a) -> List a
openAll password chests = ?openAll_rhs
