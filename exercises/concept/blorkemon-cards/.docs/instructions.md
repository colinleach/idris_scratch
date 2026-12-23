# Instructions

You suddenly feel a strong urge to dust off your old Blorkemon cards.
Each card shows a monster and its power, and if you are lucky, the card is also shiny.
Some of the cards look like new, and others have been in too many pockets.

These types are already defined for you, at the top of the file:

```idris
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
```

`public export` lets the tests use the constructors, as well as the types.
Leave these definitions as they are.

The examples below use these cards:

```idris
newthree : Card
newthree = MkCard "Newthree" 120 False Good

scientuna : Card
scientuna = MkCard "Scientuna" 6 True Worn

bitterfree : Card
bitterfree = MkCard "Bitterfree" 6 False Mint
```

## 1. Compare the condition of two cards

A `Worn` card is worth less than a `Good` one, and that is worth less than one in `Mint` condition.

Complete the implementation of `Ord` for `Condition`, so that the better condition is the greater one.

```idris
compare Worn Good -- => LT
compare Mint Good -- => GT
max Good Mint -- => Mint
```

## 2. Compare the power of two cards

Define the function `comparePower`, of type `Card -> Card -> Ordering`.
It takes two cards.
It returns `GT` if the first card has more power, `LT` if the second card has more, and `EQ` if both have the same.

```idris
comparePower newthree scientuna -- => GT
comparePower scientuna bitterfree -- => EQ
```

## 3. Sort the cards by monster

To compare your collection with the official list, you need it in alphabetical order.

Define the function `sortByMonster`, of type `List Card -> List Card`.
It takes a list of cards, and returns it sorted by the names of the monsters.
All the monsters in the list are different.

```idris
sortByMonster [scientuna, bitterfree] -- => [MkCard "Bitterfree" 6 False Mint, MkCard "Scientuna" 6 True Worn]
```

## 4. Put the coolest cards first

Every shiny card is cooler than any card that is not shiny.
Between two shiny cards, or two that are not shiny, the one in better condition is cooler.
If their condition is the same as well, the one with more power is cooler.

Define the function `sortByCoolness`, of type `List Card -> List Card`.
It takes a list of cards, and returns it with the coolest card first and the least cool last.
No two cards in the list are equally cool.

```idris
sortByCoolness [newthree, scientuna] -- => [MkCard "Scientuna" 6 True Worn, MkCard "Newthree" 120 False Good]
sortByCoolness [newthree, bitterfree] -- => [MkCard "Bitterfree" 6 False Mint, MkCard "Newthree" 120 False Good]
```

## 5. Compare the shiny power

Being shiny is not just for show.
In a battle between two monsters with the same power, a shiny one will always win over one that is not.

Define the function `compareShinyPower`, of type `Card -> Card -> Ordering`.
It compares two cards by their power first.
If that is the same, a shiny card is greater than one that is not shiny.

```idris
compareShinyPower newthree scientuna -- => GT
compareShinyPower bitterfree scientuna -- => LT
```

## 6. Predict the winner

Define the function `expectedWinner`, of type `Card -> Card -> String`.
It takes two cards, and returns the name of the monster on the card with more shiny power.
If both have the same, it returns `"too close to call"`.

```idris
expectedWinner newthree scientuna -- => "Newthree"
expectedWinner scientuna scientuna -- => "too close to call"
```
