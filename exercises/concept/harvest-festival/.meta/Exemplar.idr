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
  MkTally apples1 pears1 plums1 <+> MkTally apples2 pears2 plums2 =
    MkTally (apples1 + apples2) (pears1 + pears2) (plums1 + plums2)

export
Monoid Tally where
  neutral = MkTally 0 0 0

export
totalHarvest : List Tally -> Tally
totalHarvest tallies = concat tallies

export
Semigroup Champion where
  Nobody <+> champion = champion
  champion <+> Nobody = champion
  Grower name1 weight1 <+> Grower name2 weight2 =
    if weight2 > weight1 then Grower name2 weight2 else Grower name1 weight1

export
Monoid Champion where
  neutral = Nobody

export
findChampion : List (String, Nat) -> Champion
findChampion pumpkins = concatMap entry pumpkins
  where
    entry : (String, Nat) -> Champion
    entry (name, weight) = Grower name weight

export
combineTables : Monoid a => List (List a) -> a
combineTables tables = concatMap concat tables
