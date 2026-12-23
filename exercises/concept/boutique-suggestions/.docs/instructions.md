# Instructions

You work at an online fashion boutique.
You have an idea for the website: it should suggest outfits to the customers.
An outfit is a top together with a bottom, such as a shirt with a pair of jeans.

Each of your functions can be a single list comprehension or range.

## 1. List the sizes

Clothes come in sizes that go up in steps of 2, such as 36, 38 and 40.

Define the function `sizes`, of type `Integer -> Integer -> List Integer`.
It takes the smallest and the largest size of a piece of clothing, and returns all its sizes, starting with the smallest.
Both ends are even numbers, and the largest size is never smaller than the smallest.

```idris
sizes 36 44 -- => [36, 38, 40, 42, 44]
```

## 2. Suggest every outfit

Define the function `allOutfits`, of type `List String -> List String -> List String`.
It takes the names of the tops and the names of the bottoms.
It returns a description of every possible outfit, such as `"shirt and jeans"`.
The outfits with the first top come first, then those with the second top, and so on.

```idris
allOutfits ["shirt", "sweater"] ["jeans", "skirt"] -- => ["shirt and jeans", "shirt and skirt", "sweater and jeans", "sweater and skirt"]
```

## 3. Leave out the outfits that clash

The suggestions should look good.
An outfit clashes if the top and the bottom have the same color.

Define the function `matchingOutfits`, of type `List (String, String) -> List (String, String) -> List String`.
It takes the tops and the bottoms, where each piece of clothing is a pair of its name and its color.
It returns the descriptions of the outfits that do not clash, in the same order as in task 2.

```idris
matchingOutfits [("shirt", "blue"), ("sweater", "black")] [("jeans", "blue")] -- => ["sweater and jeans"]
```

## 4. Suggest what a customer can afford

Define the function `affordableOutfits`, of type `Integer -> List (String, Integer) -> List (String, Integer) -> List String`.
It takes the budget of a customer, the tops and the bottoms, where each piece of clothing is a pair of its name and its price.
It returns the outfits that cost no more than the budget, in the same order as before.
This time, the description ends with the price of the whole outfit.

```idris
affordableOutfits 60 [("shirt", 35), ("sweater", 20)] [("jeans", 30)] -- => ["sweater and jeans for 50"]
```
