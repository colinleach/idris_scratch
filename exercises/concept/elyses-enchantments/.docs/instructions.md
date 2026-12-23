# Instructions

Elyse wants to become a magician, and practices with a deck of cards.

Every card has a number.
A deck is a vector, with the top card first, so `[5, 9, 7, 1]` is a deck with a 5 at the top and a 1 at the bottom.

A good trick never loses a card by accident, so the types say how many cards there are before and after each trick.
They are already written, in the stub.

## 1. Look at the top card

Define the function `topCard`, of type `Vect (S n) Integer -> Integer`.
It takes a deck with at least one card, and returns the card at the top.

```idris
topCard [5, 9, 7, 1] -- => 5
```

## 2. Add a card to the top

Define the function `addToTop`, of type `Integer -> Vect n Integer -> Vect (S n) Integer`.
It takes a card and a deck, and returns the deck with the card at the top.

```idris
addToTop 8 [5, 9, 7, 1] -- => [8, 5, 9, 7, 1]
```

## 3. Remove the top card

Define the function `removeTop`, of type `Vect (S n) Integer -> Vect n Integer`.
It takes a deck with at least one card, and returns it without the card at the top.

```idris
removeTop [3, 2, 6] -- => [2, 6]
```

## 4. Swap the two top cards

Define the function `swapTopTwo`, of type `Vect (S (S n)) Integer -> Vect (S (S n)) Integer`.
It takes a deck with at least two cards, and returns it after the two cards at the top have changed places.

```idris
swapTopTwo [5, 9, 7, 1] -- => [9, 5, 7, 1]
```

## 5. Add a card to the bottom

Define the function `addToBottom`, of type `Integer -> Vect n Integer -> Vect (S n) Integer`.
It takes a card and a deck, and returns the deck with the card at the bottom.

```idris
addToBottom 8 [5, 9, 7, 1] -- => [5, 9, 7, 1, 8]
```

## 6. Remove the bottom card

Define the function `removeBottom`, of type `Vect (S n) Integer -> Vect n Integer`.
It takes a deck with at least one card, and returns it without the card at the bottom.

```idris
removeBottom [8, 5, 9] -- => [8, 5]
```

## 7. Compare two decks

For the last trick, two decks of the same size lie next to each other, and Elyse turns over one card of each at the same time.

Define the function `sameCards`, of type `Vect n Integer -> Vect n Integer -> Vect n Bool`.
It takes two decks, and returns a vector that says for each position whether both decks have the same card there.

```idris
sameCards [1, 2, 3, 4] [1, 5, 3, 2] -- => [True, False, True, False]
```
