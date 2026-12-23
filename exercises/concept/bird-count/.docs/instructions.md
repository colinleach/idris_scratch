# Instructions

You are an avid bird watcher who keeps track of how many birds have visited your garden each day.
Now you want to write some functions to work with the data.

You store the data as a list of integers.
The first number is the number of birds that visited your garden today, the second is the number yesterday, and so on.

Tasks 1 and 2 need only the front of the list.
Tasks 3 to 6 need to look further along the list, so write them with recursion.

## 1. Check how many birds visited today

Define the function `today`, of type `List Integer -> Maybe Integer`.
It takes a list of daily bird counts, and returns today's count.
If the list is empty, it returns `Nothing`.

```idris
today [2, 5, 1] -- => Just 2
```

## 2. Increment today's count

Another bird has just arrived.

Define the function `incrementDayCount`, of type `List Integer -> List Integer`.
It takes a list of daily bird counts, and returns the list with today's count increased by 1.
If the list is empty, this is the first bird, so it returns `[1]`.

```idris
incrementDayCount [4, 0, 2] -- => [5, 0, 2]
```

## 3. Check if there was a day with no birds

Define the function `hasDayWithoutBirds`, of type `List Integer -> Bool`.
It takes a list of daily bird counts.
It returns `True` if there was at least one day when no birds visited your garden, and `False` otherwise.

```idris
hasDayWithoutBirds [2, 0, 4] -- => True
hasDayWithoutBirds [3, 8, 1, 5] -- => False
```

## 4. Calculate the total number of birds

Define the function `totalBirds`, of type `List Integer -> Integer`.
It takes a list of daily bird counts, and returns the number of birds on all the days together.

```idris
totalBirds [4, 0, 9, 0, 5] -- => 18
```

## 5. Count the busy days

Some days are busier than others.
A busy day is one when five or more birds visited your garden.

Define the function `busyDays`, of type `List Integer -> Integer`.
It takes a list of daily bird counts, and returns the number of busy days.

```idris
busyDays [4, 5, 0, 0, 6] -- => 2
```

## 6. Fix the counts

You find out that one bird was hiding in the bushes every day, and you never counted it.

Define the function `fixCounts`, of type `List Integer -> List Integer`.
It takes a list of daily bird counts, and returns a new list with every count increased by 1.

```idris
fixCounts [4, 0, 9] -- => [5, 1, 10]
```
