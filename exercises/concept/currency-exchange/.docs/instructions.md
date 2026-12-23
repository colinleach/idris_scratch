# Instructions

Your friend Chandler plans to visit exotic countries all around the world.
Sadly, Chandler is not good at math, and is worried about being cheated when exchanging money on the trip.
Your job is to write a currency calculator for Chandler.

## 1. Estimate the value after exchange

Define the function `exchangeMoney`, of type `Double -> Double -> Double`.
It takes two arguments:

- the budget: the amount of money that you plan to exchange;
- the exchange rate: the amount of your own currency that is worth one unit of the foreign currency.

It returns the amount of foreign currency that you get.
For example, with a rate of 1.25, you pay 1.25 units of your own money for each unit of foreign money.

```idris
exchangeMoney 127.5 1.25 -- => 102.0
```

## 2. Calculate the money left after an exchange

Define the function `getChange`, of type `Double -> Double -> Double`.
It takes two arguments:

- the budget: the amount of money that you had before the exchange;
- the amount of money that is taken from the budget to be exchanged.

It returns the amount of money that is left.

```idris
getChange 127.5 120 -- => 7.5
```

## 3. Calculate the value of the bills

The exchange booth only pays out in bills (also called banknotes), which all have the same value, the *denomination*.

Define the function `valueOfBills`, of type `Integer -> Integer -> Integer`.
It takes two arguments:

- the denomination: the value of a single bill;
- the number of bills that you receive.

It returns the total value of the bills.

```idris
valueOfBills 5 128 -- => 640
```

## 4. Calculate the number of bills

You can only receive whole bills.

Define the function `numberOfBills`, of type `Double -> Integer -> Integer`.
It takes two arguments:

- the amount of money to be paid out, which is never negative;
- the denomination.

It returns the number of whole bills that fit into the amount.

```idris
numberOfBills 127.5 5 -- => 25
```

## 5. Calculate the leftover amount

Back at home, Chandler takes some coins to the bank, which changes them for bills, and gives back the coins that do not make up a whole bill.

Define the function `leftoverOfBills`, of type `Integer -> Integer -> Integer`.
It takes two arguments:

- the total value of the coins, which is never negative;
- the denomination of the bills.

It returns the value of the coins that Chandler gets back.

```idris
leftoverOfBills 127 20 -- => 7
```

## 6. Calculate the value of the bills after the fee

The exchange booth charges a fee, called the *spread*, by making the exchange rate higher.
The spread is a whole number of percent of the exchange rate.
For example, with a rate of 1.20 and a spread of 10, the fee is 10 percent of 1.20, which is 0.12, so the rate that you pay is 1.32.

Define the function `exchangeableValue`, of type `Double -> Double -> Integer -> Integer -> Integer`.
It takes four arguments:

- the budget: the amount of money that you plan to exchange;
- the exchange rate before the fee;
- the spread: the fee as a percentage;
- the denomination.

The booth still pays out only whole bills, and keeps the rest.
The function returns the total value of the bills that you receive.

```idris
exchangeableValue 127.25 1.20 10 20 -- => 80
exchangeableValue 127.25 1.20 10 5 -- => 95
```
