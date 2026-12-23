# Instructions

You are starting a cheese club, which will choose new cheeses to offer its members, based on their tastes.

New members fill out a survey, and rate each of several cheeses from 1 to 5 stars.
It turns out that some customers are *emphatic*: they rate every cheese either 1 or 5, with nothing in between.
Their ratings would mislead the club's main program, so they are handled separately.
You are going to write some functions to prepare their data.

Every task can be solved by passing a function to `map`, `filter`, `mapMaybe`, `find`, `any` or `all`, without recursion of your own.

## 1. Read the ratings

The answers in a survey arrive as strings.
Some customers write something else in place of a rating, and those answers have to be left out.

Define the function `readRatings`, of type `List String -> List Integer`.
It takes the answers of a customer, and returns those that are whole numbers, in the same order:

```idris
readRatings ["4", "yum", "", "2"] -- => [4, 2]
```

There is no need to check that a rating is between 1 and 5.

## 2. Recognize an emphatic customer

Define the function `isEmphatic`, of type `List Integer -> Bool`.
It takes the ratings of a customer, and returns `True` if every rating is either 1 or 5, and `False` otherwise:

```idris
isEmphatic [2, 3, 4, 4, 1] -- => False
isEmphatic [1, 5, 5, 1, 5] -- => True
```

## 3. Pick out the emphatic customers

Define the function `emphatics`, of type `List (List Integer) -> List (List Integer)`.
It takes a list with the ratings of several customers, one list for each customer.
It returns the lists of the customers who are emphatic, in the same order:

```idris
emphatics [[2, 3, 5], [1, 1, 5], [4, 5, 5], [5, 5, 1]] -- => [[1, 1, 5], [5, 5, 1]]
```

## 4. Change ratings to binary

Emphatic customers use only ratings of 1 and 5, so it is simpler to change these to 0 and 1.

Define the function `toBinary`, of type `List Integer -> List Integer`.
It takes the ratings of an emphatic customer, and returns them with each 1 changed to 0, and each 5 changed to 1:

```idris
toBinary [1, 1, 5, 5, 1] -- => [0, 0, 1, 1, 0]
```

## 5. Make a matrix

The club's program works with a *matrix*: a list of rows, with one row of binary ratings for each customer.
In a row, a 1 means that the customer liked a cheese.

Define the function `toBinaryMatrix`, of type `List (List Integer) -> List (List Integer)`.
It takes a list with the ratings of several emphatic customers, and returns the matrix:

```idris
toBinaryMatrix [[1, 1, 5], [5, 5, 1]] -- => [[0, 0, 1], [1, 1, 0]]
```

## 6. Find a customer who is hard to please

The club wants to talk to somebody who did not like any of the cheeses.

Define the function `hardToPlease`, of type `List (List Integer) -> Maybe (List Integer)`.
It takes a matrix, and returns the first row that has no 1 in it.
If there is no such row, it returns `Nothing`.

```idris
hardToPlease [[1, 0], [0, 0], [0, 1]] -- => Just [0, 0]
hardToPlease [[1, 0], [0, 1]] -- => Nothing
```

## 7. Find the cheese lovers

The club also wants to invite the customers who like many cheeses to a tasting.

Define the function `cheeseLovers`, of type `Nat -> List (List Integer) -> List (List Integer)`.
It takes a number and a matrix, and returns the rows with at least that many 1s, in the same order.

```idris
cheeseLovers 2 [[1, 0, 0], [1, 1, 0], [1, 1, 1]] -- => [[1, 1, 0], [1, 1, 1]]
```
