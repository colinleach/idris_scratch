# Instructions

There are many pizza shops in your town, and each cuts its pizzas in its own way.
You want to write a website that compares two pizzas, so that visitors can see which one has the bigger slices.

## 1. Show a whole number

The web page shows the size of each slice as a whole number.
The size of some slices is not known.

Define the function `wholeSize`, of type `Maybe Double -> Maybe Integer`.
It takes the size of a slice, which is never negative, and returns it without the part after the decimal point.
If there is no size, there is no result either.

```idris
wholeSize (Just 16.755) -- => Just 16
wholeSize Nothing -- => Nothing
```

## 2. Calculate the size of a slice

Define the function `sliceSize`, of type `Maybe Double -> Maybe Integer -> Maybe Double`.
It takes the diameter of a pizza and the number of slices it is cut into.
Either of them may be missing.

It returns the area of one slice.
The area of a whole pizza is π times the square of its radius, and the radius is half the diameter.
`pi` is the value of π, and needs no import.

The function returns `Nothing` in these cases:

- either argument is `Nothing`;
- the diameter is negative;
- the number of slices is less than 1.

```idris
sliceSize (Just 2) (Just 1) -- => Just 3.141592653589793
sliceSize Nothing (Just 8) -- => Nothing
sliceSize (Just 16) (Just 0) -- => Nothing
```

## 3. Read what a visitor typed

Visitors type the diameter and the number of slices into boxes on the web page, so they arrive as strings.
A visitor can type anything, not only numbers.

Define the function `sliceSizeFromText`, of type `String -> String -> Maybe Double`.
It takes the diameter and the number of slices, as strings, and returns the area of one slice.
If the diameter is not a number, or the number of slices is not a whole number, the result is `Nothing`.

```idris
sliceSizeFromText "2" "1" -- => Just 3.141592653589793
sliceSizeFromText "Pepperoni" "6" -- => Nothing
```

## 4. Find the bigger slice

Define the function `biggerSlice`, of type `Maybe Double -> Maybe Double -> String`.
It takes the sizes of two slices, A and B, and returns one of these strings:

- `"Slice A is bigger"`;
- `"Slice B is bigger"`;
- `"Neither slice is bigger"`, if the sizes are equal, or if both are missing.

A slice with a size is always bigger than one without, even if its size is 0.

```idris
biggerSlice (Just 25.1) (Just 18.8) -- => "Slice A is bigger"
biggerSlice Nothing (Just 18.8) -- => "Slice B is bigger"
biggerSlice Nothing Nothing -- => "Neither slice is bigger"
```
