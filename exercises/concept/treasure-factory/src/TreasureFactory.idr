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
lock password chest = ?lock_rhs

export
unlock : String -> Chest Locked -> Maybe (Chest Open)
unlock attempt chest = ?unlock_rhs

export
check : String -> Chest Locked -> Maybe (Chest Checked)
check inspector chest = ?check_rhs

export
sell : Chest Checked -> String
sell chest = ?sell_rhs

export
describe : Chest stage -> String
describe chest = ?describe_rhs

export
makeAndSell : String -> String -> String -> Maybe String
makeAndSell inspector password treasure = ?makeAndSell_rhs
