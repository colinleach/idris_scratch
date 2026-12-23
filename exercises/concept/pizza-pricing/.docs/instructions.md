# Instructions

You work at a pizza place that delivers to customers, and you are writing the functions that calculate the prices.

There are three kinds of pizza:

- Margherita, for 7 dollars;
- Caprese, for 9 dollars;
- Formaggio, for 10 dollars.

Customers can have extras on any pizza, as often as they like:

- extra sauce, for 1 dollar;
- extra toppings, for 2 dollars.

This type is already defined for you, at the top of the file:

```idris
public export
data Pizza
  = Margherita
  | Caprese
  | Formaggio
  | ExtraSauce Pizza
  | ExtraToppings Pizza
```

`public export` lets the tests use the constructors, as well as the type.
Leave this definition as it is.

A Caprese with extra sauce, and extra toppings twice, is `ExtraToppings (ExtraToppings (ExtraSauce Caprese))`.

## 1. Calculate the price of a pizza

Define the function `pizzaPrice`, of type `Pizza -> Integer`.
It takes a pizza, and returns its price with all the extras:

```idris
pizzaPrice Caprese -- => 9
pizzaPrice (ExtraToppings (ExtraSauce Caprese)) -- => 12
```

## 2. Calculate the price of an order

The delivery of a small order costs extra:

- for an order of one pizza, there is a fee of 3 dollars;
- for an order of two pizzas, there is a fee of 2 dollars.

Define the function `orderPrice`, of type `List Pizza -> Integer`.
It takes the pizzas in an order, and returns the price of all of them, with the fee.
An empty order costs nothing.

```idris
orderPrice [Margherita] -- => 10
orderPrice [Margherita, Formaggio] -- => 19
orderPrice [Margherita, Formaggio, Caprese] -- => 26
```

## 3. Count the extra toppings

The kitchen wants to know how many portions of extra toppings to prepare.

Define the function `countToppings`, of type `Pizza -> Nat`.
It takes a pizza, and returns how many times extra toppings were added:

```idris
countToppings (ExtraToppings (ExtraSauce (ExtraToppings Caprese))) -- => 2
countToppings (ExtraSauce Margherita) -- => 0
```

## 4. Leave out the extra sauce

The kitchen has run out of sauce, so nobody can have any extra.

Define the function `removeSauce`, of type `Pizza -> Pizza`.
It takes a pizza, and returns the same pizza without any extra sauce.
The extra toppings stay.

```idris
removeSauce (ExtraToppings (ExtraSauce Caprese)) -- => ExtraToppings Caprese
```
