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
  map f shelf = MkShelf shelf.label (map f shelf.items)

export
Functor Reading where
  map f (Clear value) = Clear (f value)
  map f (Faded value doubt) = Faded (f value) doubt
  map _ Lost = Lost

fairText : String -> String
fairText text =
  case unpack text of
    [] => ""
    (first :: rest) => pack (toUpper first :: rest) ++ "."

export
fairCopy : Functor f => f String -> f String
fairCopy texts = map fairText texts

export
withShelfMark : Shelf a -> Shelf (String, a)
withShelfMark shelf = map (\item => (shelf.label, item)) shelf

export
runeCounts : Shelf (Reading String) -> Shelf (Reading Nat)
runeCounts shelf = map (map length) shelf
