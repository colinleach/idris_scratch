# Instructions

Lilly the alien has cooked a lot of lasagna with the help of your functions.
Now Lilly has some wishes, to make them easier to use for different recipes, and there are leftovers to share.

The functions in this exercise have default arguments, so that most calls can stay short.
The type signatures are already written, in the stub.

This type is already defined for you too:

```idris
public export
data Style = VeryShort | Shorter | Normal | Longer | VeryLong
```

## 1. Calculate the preparation time

For most lasagnas, it takes 19 minutes to prepare a layer, but some cooks are faster or slower.

Define the function `preparationTime`.
It takes a list with the names of the layers, and returns how many minutes it takes to prepare them.
The default argument `minutesPerLayer` is the time for one layer, which is 19 if the caller does not give another one.

```idris
preparationTime ["sauce", "cheese", "macaroni"] -- => 57
preparationTime {minutesPerLayer = 5} ["sauce", "cheese"] -- => 10
```

## 2. Choose a cooking style

The usual time in the oven is 337 minutes, but some aliens like it longer or shorter:

| Style       | Minutes |
| ----------- | ------- |
| `VeryShort` | 137     |
| `Shorter`   | 237     |
| `Normal`    | 337     |
| `Longer`    | 437     |
| `VeryLong`  | 537     |

Define the function `expectedMinutesInOven`.
It returns the number of minutes for the default argument `style`, which is `Normal` if the caller does not choose another one.
It has no other arguments.

```idris
expectedMinutesInOven -- => 337
expectedMinutesInOven {style = Shorter} -- => 237
```

## 3. Calculate the remaining time in the oven

Define the function `remainingMinutesInOven`.
It takes the number of minutes that the lasagna has been in the oven, and returns how many minutes are left.
It has the same default argument `style` as the function in task 2.

```idris
remainingMinutesInOven 100 -- => 237
remainingMinutesInOven {style = Longer} 100 -- => 337
```

## 4. Split the leftovers

Lilly wants to share the leftovers with you.
Both of you look for containers at home, and each container holds a weight of 1.

Define the function `splitLeftovers`.
It takes the weight of the leftovers, and returns how much is left when all the containers are full.
The default arguments `human` and `alien` are the numbers of your containers and of Lilly's.
Each of them is 10 if the caller does not give another number.
There is always enough lasagna to fill all the containers.

```idris
splitLeftovers {human = 10, alien = 5} 20 -- => 5
splitLeftovers {human = 4} 20 -- => 6
splitLeftovers 20 -- => 0
```

## 5. Describe the leftovers

Sometimes nobody has weighed the leftovers yet.

Define the function `describeLeftovers`.
It takes the weight of the leftovers, as a `Maybe Integer`.
The default arguments `human` and `alien` mean the same as in task 4, and are 10 as well.
It returns one of these strings:

- `"Just split it"`, if there is no weight;
- `"Someone was hungry"`, if the weight is 0;
- otherwise, how much is left when all the containers are full, as in `"5 left over"`.

```idris
describeLeftovers {human = 5} Nothing -- => "Just split it"
describeLeftovers (Just 0) -- => "Someone was hungry"
describeLeftovers (Just 25) -- => "5 left over"
```
