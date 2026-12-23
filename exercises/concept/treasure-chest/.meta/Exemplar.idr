module TreasureChest

import Data.List

public export
data Chest a = MkChest String a

export
getTreasure : String -> Chest a -> Maybe a
getTreasure password (MkChest secret treasure) =
  if password == secret then Just treasure else Nothing

export
changeTreasure : (a -> b) -> Chest a -> Chest b
changeTreasure spell (MkChest password treasure) =
  MkChest password (spell treasure)

export
swapTreasures : (Chest a, Chest b) -> (Chest b, Chest a)
swapTreasures (MkChest password1 treasure1, MkChest password2 treasure2) =
  (MkChest password1 treasure2, MkChest password2 treasure1)

export
combineChests : Chest a -> Chest b -> Maybe (Chest (a, b))
combineChests (MkChest password1 treasure1) (MkChest password2 treasure2) =
  if password1 == password2
    then Just (MkChest password1 (treasure1, treasure2))
    else Nothing

export
openAll : String -> List (Chest a) -> List a
openAll password chests = mapMaybe (\chest => getTreasure password chest) chests
