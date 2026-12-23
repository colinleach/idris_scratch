# Instructions

A group of travelers is about to set out through the mountains, where there are no shops and no farms.
You are in charge of the food.
At the market, rations are sold in crates of 8.
You know how many travelers there are, and how many rations each of them needs for the journey.

Every function in this exercise takes the same two arguments, both of type `Integer`:

- the number of travelers, which is at least 1;
- the number of rations that each traveler needs, which is never negative.

Give names to the steps of a calculation, with `let` or `where`, wherever they make it easier to read.

## 1. Buy enough crates

Define the function `cratesToBuy`, of type `Integer -> Integer -> Integer`.
It returns the smallest number of whole crates that has enough rations for everyone.

For example, 10 travelers who need 3 rations each need 30 rations.
Three crates have only 24, so they buy four.

```idris
cratesToBuy 4 2 -- => 1
cratesToBuy 10 3 -- => 4
```

## 2. Count the spare rations

Define the function `spareRations`, of type `Integer -> Integer -> Integer`.
It returns how many of the rations in the crates nobody needs.

```idris
spareRations 4 2 -- => 0
spareRations 10 3 -- => 2
```

## 3. Calculate the cost

A crate costs 12 silver coins.
If you buy at least 5 crates, each of the crates costs only 10 silver coins.

Define the function `supplyCost`, of type `Integer -> Integer -> Integer`.
It returns the price of all the crates for the journey, in silver coins.

```idris
supplyCost 10 3 -- => 48
supplyCost 15 3 -- => 60
```

## 4. Share the cost

The travelers share the cost of the crates.
Each of them pays the same whole number of silver coins, and together they must pay at least the full cost.

Define the function `costPerTraveler`, of type `Integer -> Integer -> Integer`.
It returns the smallest number of silver coins that each traveler has to pay.

```idris
costPerTraveler 15 3 -- => 4
costPerTraveler 10 3 -- => 5
```
