module EndlessScroll

public export
data Scroll = Blank | Line Nat (Lazy Scroll)

export
firstNumbers : Nat -> Scroll -> List Nat
firstNumbers 0 _ = []
firstNumbers _ Blank = []
firstNumbers (S count) (Line number rest) = number :: firstNumbers count rest

export
showing : Lazy Nat -> Scroll -> Nat
showing workedOut Blank = workedOut
showing _ (Line number _) = number

export
lineAfter : Nat -> Scroll -> Maybe Nat
lineAfter _ Blank = Nothing
lineAfter 0 (Line number _) = Just number
lineAfter (S turns) (Line _ rest) = lineAfter turns rest

export
pegged : List Nat -> Scroll
pegged [] = Blank
pegged pegs = go pegs
  where
    go : List Nat -> Scroll
    go [] = go pegs
    go (number :: rest) = Line number (go rest)

export
summed : Scroll -> Scroll -> Scroll
summed (Line number1 rest1) (Line number2 rest2) =
  Line (number1 + number2) (summed rest1 rest2)
summed _ _ = Blank

export
turnsUntil : Nat -> Scroll -> Maybe Nat
turnsUntil limit scroll = go 0 scroll
  where
    go : Nat -> Scroll -> Maybe Nat
    go _ Blank = Nothing
    go turns (Line number rest) =
      if number > limit then Just turns else go (turns + 1) rest
