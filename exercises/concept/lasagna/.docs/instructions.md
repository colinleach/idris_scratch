# Instructions

In this exercise you are going to write some code to help you cook a brilliant lasagna from your favorite cooking book.

You have four tasks, all related to the time spent cooking the lasagna.

## 1. Define the expected oven time in minutes

Define `expectedMinutesInOven`, an `Integer`: how many minutes the lasagna should be in the oven.
It is a plain value, not a function.

According to the cooking book, that is 40 minutes.

```idris
expectedMinutesInOven -- => 40
```

## 2. Calculate the remaining oven time in minutes

Define the function `remainingMinutesInOven`, of type `Integer -> Integer`.
It takes the number of minutes the lasagna has already been in the oven, and returns how many more minutes it needs.

```idris
remainingMinutesInOven 30 -- => 10
```

## 3. Calculate the preparation time in minutes

Define the function `preparationTime`, of type `Integer -> Integer`.
It takes the number of layers in the lasagna, and returns how many minutes it takes to prepare them.
Each layer takes 2 minutes.

```idris
preparationTime 2 -- => 4
```

## 4. Calculate the total working time in minutes

Define the function `totalTime`, of type `Integer -> Integer -> Integer`.
It takes two arguments:

- the number of layers in the lasagna;
- the number of minutes the lasagna has been in the oven.

It returns the total number of minutes you have spent cooking: the preparation time plus the time in the oven so far.

```idris
totalTime 3 20 -- => 26
```
