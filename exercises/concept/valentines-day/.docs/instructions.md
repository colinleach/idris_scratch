# Instructions

It is Valentine's Day, and you and your partner want to do something nice together.
Your partner has many ideas, and is waiting to hear what you think of them.

These types are already defined for you, at the top of the file:

```idris
public export
data Rating = Good | Unsure | Bad

public export
data Cuisine = Korean | Turkish

public export
data Genre = Crime | Horror | Romance | Thriller

public export
data Activity
  = BoardGame
  | Chill
  | Movie Genre
  | Restaurant Cuisine
  | Walk Integer
```

`public export` lets the tests use the constructors, as well as the type.
Leave these definitions as they are.

An `Activity` is one of your partner's ideas.
The number that belongs to a `Walk` is its distance in kilometers.

## 1. Answer your partner

Define the function `answer`, of type `Rating -> String`.
It takes what you think of an idea, and returns what you say:

| Rating   | Answer                     |
| -------- | -------------------------- |
| `Good`   | `"Yes, please!"`           |
| `Unsure` | `"Let me think about it."` |
| `Bad`    | `"No, thank you."`         |

```idris
answer Unsure -- => "Let me think about it."
```

## 2. Rate an activity

Define the function `rateActivity`, of type `Activity -> Rating`.
It takes one of your partner's ideas, and returns what you think of it:

- playing a board game: bad;
- chilling out: bad;
- watching a movie: good if it is a romance, otherwise bad;
- going to a restaurant: good if the food is Korean, and you are unsure if it is Turkish;
- taking a walk: good if it is less than 3 kilometers, you are unsure if it is less than 5 kilometers, and otherwise it is bad.

```idris
rateActivity (Restaurant Turkish) -- => Unsure
rateActivity (Walk 2) -- => Good
```

## 3. Describe an activity

To remember all the ideas, you want to write them down.

Define the function `describeActivity`, of type `Activity -> String`.
It takes an activity, and returns a description like one of these:

| Activity            | Description              |
| ------------------- | ------------------------ |
| `BoardGame`         | `"Play a board game"`    |
| `Chill`             | `"Chill out"`            |
| `Movie Horror`      | `"Watch a horror movie"` |
| `Restaurant Korean` | `"Eat Korean food"`      |
| `Walk 4`            | `"Walk 4 km"`            |

The genre is in lower case, and the cuisine starts with a capital letter.

```idris
describeActivity (Movie Crime) -- => "Watch a crime movie"
describeActivity (Restaurant Turkish) -- => "Eat Turkish food"
```

## 4. Suggest something else

When you do not like an idea, you can suggest something similar that you like better:

- instead of a board game or chilling out, a walk of 2 kilometers;
- instead of any movie, a romance;
- instead of any restaurant, one with Korean food;
- instead of a walk, a walk of half the distance, in whole kilometers, rounded down.

Define the function `suggestInstead`, of type `Activity -> Activity`.
It takes an activity, and returns the one to suggest instead.

```idris
suggestInstead (Movie Horror) -- => Movie Romance
suggestInstead (Walk 7) -- => Walk 3
```
