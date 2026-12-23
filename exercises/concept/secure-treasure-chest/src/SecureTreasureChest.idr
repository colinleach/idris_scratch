module SecureTreasureChest

public export
data Chest a = MkChest String a

minimumLength : Nat
minimumLength = 8

isLongEnough : String -> Bool
isLongEnough password = length password >= minimumLength

createChest : String -> a -> Maybe (Chest a)
createChest password treasure = ?createChest_rhs

getTreasure : String -> Chest a -> Maybe a
getTreasure attempt chest = ?getTreasure_rhs

replaceTreasure : String -> b -> Chest a -> Maybe (Chest b)
replaceTreasure attempt newTreasure chest = ?replaceTreasure_rhs

changePassword : String -> String -> Chest a -> Maybe (Chest a)
changePassword attempt newPassword chest = ?changePassword_rhs
