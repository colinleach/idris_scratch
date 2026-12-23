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
showing workedOut scroll = ?showing_rhs

export
lineAfter : Nat -> Scroll -> Maybe Nat
lineAfter turns scroll = ?lineAfter_rhs

export
pegged : List Nat -> Scroll
pegged pegs = ?pegged_rhs

export
summed : Scroll -> Scroll -> Scroll
summed scroll1 scroll2 = ?summed_rhs

export
turnsUntil : Nat -> Scroll -> Maybe Nat
turnsUntil limit scroll = ?turnsUntil_rhs
