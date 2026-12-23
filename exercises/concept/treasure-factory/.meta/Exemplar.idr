module TreasureFactory

public export
data Stage = Open | Locked | Checked

public export
data Chest : Stage -> Type where
  OpenChest : (treasure : String) -> Chest Open
  LockedChest : (password : String) -> (treasure : String) -> Chest Locked
  CheckedChest : (inspector : String) -> (treasure : String) -> Chest Checked

export
lock : String -> Chest Open -> Chest Locked
lock password (OpenChest treasure) = LockedChest password treasure

export
unlock : String -> Chest Locked -> Maybe (Chest Open)
unlock attempt (LockedChest password treasure) =
  if attempt == password then Just (OpenChest treasure) else Nothing

export
check : String -> Chest Locked -> Maybe (Chest Checked)
check inspector (LockedChest password treasure) =
  if length password >= 8 then Just (CheckedChest inspector treasure) else Nothing

export
sell : Chest Checked -> String
sell (CheckedChest inspector treasure) =
  "Sold: \{treasure}, checked by \{inspector}"

export
describe : Chest stage -> String
describe (OpenChest treasure) = "an open chest with \{treasure}"
describe (LockedChest _ _) = "a locked chest"
describe (CheckedChest inspector _) = "a chest checked by \{inspector}"

export
makeAndSell : String -> String -> String -> Maybe String
makeAndSell inspector password treasure =
  case check inspector (lock password (OpenChest treasure)) of
    Just chest => Just (sell chest)
    Nothing => Nothing
