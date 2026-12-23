module BlorkemonCards

import Data.List

public export
data Condition = Worn | Good | Mint

export
Eq Condition where
  Worn == Worn = True
  Good == Good = True
  Mint == Mint = True
  _ == _ = False

public export
record Card where
  constructor MkCard
  monster : String
  power : Integer
  shiny : Bool
  condition : Condition

rank : Condition -> Nat
rank Worn = 0
rank Good = 1
rank Mint = 2

export
Ord Condition where
  compare condition1 condition2 = compare (rank condition1) (rank condition2)

export
comparePower : Card -> Card -> Ordering
comparePower card1 card2 = compare card1.power card2.power

compareShiny : Card -> Card -> Ordering
compareShiny card1 card2 = compare card1.shiny card2.shiny

export
sortByMonster : List Card -> List Card
sortByMonster cards = sortBy (comparing (\card => card.monster)) cards

export
sortByCoolness : List Card -> List Card
sortByCoolness cards = sortBy coolestFirst cards
  where
    coolestFirst : Card -> Card -> Ordering
    coolestFirst card1 card2 =
      compareShiny card2 card1
        <+> compare card2.condition card1.condition
        <+> comparePower card2 card1

export
compareShinyPower : Card -> Card -> Ordering
compareShinyPower card1 card2 =
  comparePower card1 card2 <+> compareShiny card1 card2

export
expectedWinner : Card -> Card -> String
expectedWinner card1 card2 =
  case compareShinyPower card1 card2 of
    LT => card2.monster
    EQ => "too close to call"
    GT => card1.monster
