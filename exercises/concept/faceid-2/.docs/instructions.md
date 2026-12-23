# Instructions

You are working on the login system of a company.
A camera looks at the face of whoever stands in front of the door, and the system compares it with the face that it knows.
The first version compared faces with `==`, and somebody made a mistake in its definition, so for a week the door let everybody in.
The new version accepts only a *proof*.

These definitions are already in the stub:

```idris
public export
data Shape = Oval | Round | Square

public export
data Eyes = Green | Blue

export
DecEq Eyes where
  decEq Green Green = Yes Refl
  decEq Blue Blue = Yes Refl
  decEq Green Blue = No (\case Refl impossible)
  decEq Blue Green = No (\case Refl impossible)

export
enter :
  (seen : (Shape, Eyes)) ->
  (known : (Shape, Eyes)) ->
  {auto 0 sameShape : fst seen = fst known} ->
  {auto 0 sameEyes : snd seen = snd known} ->
  String
enter _ _ = "Welcome!"
```

Leave them as they are.

- A face is a pair of its shape and the color of its eyes.
- `enter` opens the door.
  It takes the face that the camera has seen, and the one that the system knows.
  It also asks for two proofs: one that the shapes are equal, and one that the eyes are.

## 1. Compare shapes

Colors can already be compared, with the implementation of `DecEq` for `Eyes`.

Complete the implementation of `DecEq` for `Shape`.
`decEq` takes two values.
If they are equal, it returns `Yes` with a proof, and otherwise `No` with a proof that they cannot be equal.

```idris
decEq Square Square -- => Yes Refl
```

## 2. Compare faces

Define the function `areSameFace`, of type `(Shape, Eyes) -> (Shape, Eyes) -> Bool`.
It takes two faces, and returns whether both parts are equal.

```idris
areSameFace (Oval, Green) (Oval, Green) -- => True
areSameFace (Oval, Green) (Oval, Blue) -- => False
```

## 3. Open the door

Define the function `tryToEnter`, of type `(Shape, Eyes) -> (Shape, Eyes) -> String`.
It takes the face that the camera has seen, and the one that the system knows.

- If the shapes are different, it returns `"The shape is wrong."`
- If only the eyes are different, it returns `"The eyes are wrong."`
- If both parts are equal, it returns the result of `enter`.

```idris
tryToEnter (Square, Blue) (Square, Blue) -- => "Welcome!"
tryToEnter (Square, Blue) (Oval, Green) -- => "The shape is wrong."
tryToEnter (Square, Blue) (Square, Green) -- => "The eyes are wrong."
```

## 4. Check a code

When the camera is broken, people can type a code instead, which has exactly 4 digits.

Define the function `checkCode`, of type `{n : Nat} -> Vect 4 Nat -> Vect n Nat -> String`.
It takes the secret code, and a vector with the digits that somebody has typed.

- If there are not exactly 4 digits, it returns `"A code has 4 digits."`
- If the digits are those of the secret code, it returns `"Welcome!"`, and otherwise `"The code is wrong."`

```idris
checkCode [3, 1, 4, 1] [3, 1, 4, 1] -- => "Welcome!"
checkCode [3, 1, 4, 1] [3, 1, 4, 2] -- => "The code is wrong."
checkCode [3, 1, 4, 1] [3, 1, 4] -- => "A code has 4 digits."
```
