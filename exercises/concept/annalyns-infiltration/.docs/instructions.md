# Instructions

In this exercise you are going to write the quest logic for a video game that a friend is developing.

The main character of the game is Annalyn, a brave girl with a fierce and loyal pet dog.
Her best friend was kidnapped while searching for berries in the forest.
Annalyn wants to find and free her friend, and she may take her dog with her.

Annalyn finds the camp where her friend is held.
There are two kidnappers: a mighty knight and a cunning archer.

The player can choose between several actions, and each one is only possible in some situations.
For each of the four actions, you will write a function that returns `True` if the game should offer it, and `False` if not.
Each parameter of these functions is a `Bool`.

## 1. Check if a fast attack can be made

Annalyn can make a quick attack if the knight is sleeping, because he would have no time to put his armor on.

Define the function `canFastAttack`, of type `Bool -> Bool`.
It takes whether the knight is awake.

```idris
canFastAttack True -- => False
```

## 2. Check if the group can be spied upon

The group is the knight, the archer and the prisoner.
Spying on them is only worth it if at least one of the three is awake.

Define the function `canSpy`, of type `Bool -> Bool -> Bool -> Bool`.
It takes whether the knight, the archer and the prisoner are awake, in that order.

```idris
canSpy False True False -- => True
```

## 3. Check if the prisoner can be signaled

Annalyn can signal to the prisoner with bird sounds if the prisoner is awake and the archer is sleeping.
The archer also knows bird signals, so it is not safe to signal while the archer is awake.

Define the function `canSignalPrisoner`, of type `Bool -> Bool -> Bool`.
It takes whether the archer and the prisoner are awake, in that order.

```idris
canSignalPrisoner False True -- => True
```

## 4. Check if the prisoner can be freed

Annalyn can try to sneak into the camp to free her friend.
What she needs depends on whether she has her dog with her:

- With the dog, she can free the prisoner if the archer is sleeping.
  The knight is scared of the dog, so it does not matter whether he is awake.
  It does not matter whether the prisoner is awake either.
- Without the dog, she can free the prisoner only if the prisoner is awake, and both the knight and the archer are sleeping.
  A sleeping prisoner would be startled, and would wake the kidnappers.

Define the function `canFreePrisoner`, of type `Bool -> Bool -> Bool -> Bool -> Bool`.
It takes whether the knight, the archer and the prisoner are awake, and then whether the pet dog is present.

```idris
canFreePrisoner False True False False -- => False
canFreePrisoner True False False True -- => True
```
