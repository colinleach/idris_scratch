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

export
Ord Condition where
  compare condition1 condition2 = ?compareCondition_rhs

export
comparePower : Card -> Card -> Ordering
comparePower card1 card2 = ?comparePower_rhs

export
sortByMonster : List Card -> List Card
sortByMonster cards = ?sortByMonster_rhs

export
sortByCoolness : List Card -> List Card
sortByCoolness cards = ?sortByCoolness_rhs

export
compareShinyPower : Card -> Card -> Ordering
compareShinyPower card1 card2 = ?compareShinyPower_rhs

export
expectedWinner : Card -> Card -> String
expectedWinner card1 card2 = ?expectedWinner_rhs
