# Instructions

It is the day of the harvest festival, and the whole valley has come.
Growers bring their fruit and their largest pumpkins to long tables, where helpers write everything down.
In the evening, all these results have to be combined into one.

These types are already defined for you, at the top of the file:

```idris
public export
record Tally where
  constructor MkTally
  apples : Nat
  pears : Nat
  plums : Nat

public export
data Champion = Nobody | Grower String Nat
```

`public export` lets the tests use the constructors, as well as the types.
Leave these definitions as they are.

- A `Tally` says how many apples, pears and plums there are.
- A `Champion` is the grower of the heaviest pumpkin so far, with its weight in kilograms, or `Nobody`.

## 1. Combine two tallies

Complete the implementation of `Semigroup` for `Tally`.
Combining two tallies adds up each kind of fruit.

```idris
MkTally 12 0 30 <+> MkTally 5 8 0 -- => MkTally 17 8 30
```

## 2. Count the whole harvest

Complete the implementation of `Monoid` for `Tally`.
`neutral` is the tally that changes nothing when it is combined with another.

Then define the function `totalHarvest`, of type `List Tally -> Tally`.
It takes the tallies of all the growers, and returns one tally for all their fruit.

```idris
MkTally 12 0 30 <+> neutral -- => MkTally 12 0 30
totalHarvest [MkTally 12 0 30, MkTally 5 8 0, MkTally 3 3 3] -- => MkTally 20 11 33
```

## 3. Compare two pumpkins

Complete the implementation of `Semigroup` for `Champion`.
The result is the one with the heavier pumpkin.

- If both pumpkins have the same weight, the result is the first of the two.
- Any grower wins against `Nobody`.

```idris
Grower "Ines" 41 <+> Grower "Tom" 57 -- => Grower "Tom" 57
Grower "Ines" 41 <+> Nobody -- => Grower "Ines" 41
```

## 4. Find the champion

Complete the implementation of `Monoid` for `Champion`.

Then define the function `findChampion`, of type `List (String, Nat) -> Champion`.
It takes a list with the name of each grower and the weight of the pumpkin, in kilograms.
It returns the champion of them all, or `Nobody` if the list is empty.

```idris
findChampion [("Ines", 41), ("Tom", 57), ("Yuki", 52)] -- => Grower "Tom" 57
findChampion [] -- => Nobody
```

## 5. Combine the tables

Every table has a list of results, and there are many tables.
Some have tallies, others have champions, and next year there may be something new.

Define the function `combineTables`, of type `Monoid a => List (List a) -> a`.
It takes a list with the results of each table, and returns one result for all of them.
It works for every type that is a monoid.

```idris
combineTables [[MkTally 1 0 0, MkTally 0 2 0], [MkTally 5 5 5]] -- => MkTally 6 7 5
combineTables [[Grower "Ines" 41], [], [Grower "Tom" 57, Nobody]] -- => Grower "Tom" 57
```
