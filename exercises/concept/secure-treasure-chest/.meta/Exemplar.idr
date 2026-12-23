module SecureTreasureChest

export
data Chest a = MkChest String a

public export
minimumLength : Nat
minimumLength = 8

isLongEnough : String -> Bool
isLongEnough password = length password >= minimumLength

export
createChest : String -> a -> Maybe (Chest a)
createChest password treasure =
  if isLongEnough password then Just (MkChest password treasure) else Nothing

export
getTreasure : String -> Chest a -> Maybe a
getTreasure attempt (MkChest password treasure) =
  if attempt == password then Just treasure else Nothing

export
replaceTreasure : String -> b -> Chest a -> Maybe (Chest b)
replaceTreasure attempt newTreasure (MkChest password _) =
  if attempt == password then Just (MkChest password newTreasure) else Nothing

export
changePassword : String -> String -> Chest a -> Maybe (Chest a)
changePassword attempt newPassword chest =
  case getTreasure attempt chest of
    Just treasure => createChest newPassword treasure
    Nothing => Nothing
