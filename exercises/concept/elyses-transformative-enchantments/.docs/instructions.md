# Instructions

Elyse, magician-to-be, continues her training.
She takes a deck of cards, and makes cards appear, disappear, or change their values.

A deck is a vector of numbers.
After some tricks, nobody can say in advance how many cards are left.
The result of such a trick is a pair of the new size and the new deck, of type `(m ** Vect m Integer)`.

## 1. Double every card

Define the function `seeingDouble`, of type `Vect n Integer -> Vect n Integer`.
It takes a deck, and returns it with the number on every card doubled.
This trick does not change the size of the deck, so its result is an ordinary vector.

```idris
seeingDouble [1, 2, 3, 4, 10] -- => [2, 4, 6, 8, 20]
```

## 2. Keep only the twos

Elyse's favorite number today is 2.

Define the function `twoIsSpecial`, of type `Vect n Integer -> (m ** Vect m Integer)`.
It takes a deck, and returns the deck with every card that is not a 2 taken out, together with its size.

```idris
twoIsSpecial [1, 2, 3, 4, 10, 2] -- => (2 ** [2, 2])
```

## 3. Copy every three

Define the function `threeOfEachThree`, of type `Vect n Integer -> (m ** Vect m Integer)`.
It takes a deck, and returns it with three cards with a 3 in the place of each 3, together with its size.

```idris
threeOfEachThree [1, 3, 9, 3, 7] -- => (9 ** [1, 3, 3, 3, 9, 3, 3, 3, 7])
```

## 4. Make a deck

Sometimes the audience calls out the cards, so they come in a list.

Define the function `makeDeck`, of type `List Integer -> (n ** Vect n Integer)`.
It takes a list of cards, and returns a deck with these cards in the same order, together with its size.

```idris
makeDeck [5, 9, 7, 1] -- => (4 ** [5, 9, 7, 1])
```

## 5. Describe a deck

Define the function `describe`, of type `(n ** Vect n Integer) -> String`.
It takes a deck with its size.
It returns a text with the size, and with the sum of all the cards as the points.

```idris
describe (4 ** [5, 9, 7, 1]) -- => "4 cards, worth 22 points"
describe (twoIsSpecial [1, 2, 3, 2]) -- => "2 cards, worth 4 points"
```

## 6. Join two decks

Define the function `joinDecks`, of type `(n ** Vect n Integer) -> (m ** Vect m Integer) -> (k ** Vect k Integer)`.
It takes two decks with their sizes, and returns a deck with the cards of the first above those of the second, together with its size.

```idris
joinDecks (2 ** [4, 5]) (3 ** [1, 2, 3]) -- => (5 ** [4, 5, 1, 2, 3])
```
