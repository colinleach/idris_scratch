module HarvestFestival

public export
record Tally where
  constructor MkTally
  apples : Nat
  pears : Nat
  plums : Nat

public export
data Champion = Nobody | Grower String Nat

export
Semigroup Tally where
  tally1 <+> tally2 = ?combineTallies_rhs

export
Monoid Tally where
  neutral = ?neutralTally_rhs

export
totalHarvest : List Tally -> Tally
totalHarvest tallies = ?totalHarvest_rhs

export
Semigroup Champion where
  champion1 <+> champion2 = ?combineChampions_rhs

export
Monoid Champion where
  neutral = ?neutralChampion_rhs

export
findChampion : List (String, Nat) -> Champion
findChampion pumpkins = ?findChampion_rhs

export
combineTables : Monoid a => List (List a) -> a
combineTables tables = ?combineTables_rhs
