module FadedInscriptions

public export
record Shelf a where
  constructor MkShelf
  label : String
  items : List a

public export
data Reading a = Clear a | Faded a String | Lost

export
Functor Shelf where
  map f shelf = ?mapShelf_rhs

export
Functor Reading where
  map f reading = ?mapReading_rhs

export
fairCopy : Functor f => f String -> f String
fairCopy texts = ?fairCopy_rhs

export
withShelfMark : Shelf a -> Shelf (String, a)
withShelfMark shelf = ?withShelfMark_rhs

export
runeCounts : Shelf (Reading String) -> Shelf (Reading Nat)
runeCounts shelf = ?runeCounts_rhs
