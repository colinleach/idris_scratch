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
enter : (seen : Shape) -> (known : Shape) -> {auto 0 ok : seen = known} -> String
enter _ _ = "Welcome!"
```

Leave them as they are.

- A `Shape` is the shape of a face, and `Eyes` is the color of the eyes.
- `enter` opens the door.
  It takes the shape that the camera has seen, the one that the system knows, and a proof that the two are equal.

## 1. Compare eyes

Complete the implementation of `DecEq` for `Eyes`.
`decEq` takes two values.
If they are equal, it returns `Yes` with a proof, and otherwise `No` with a proof that they cannot be equal.

```idris
decEq Green Green -- => Yes Refl
```

## 2. Compare shapes

Complete the implementation of `DecEq` for `Shape` in the same way.

```idris
decEq Square Square -- => Yes Refl
```

## 3. Compare faces

Define the function `areSameFace`, of type `(Shape, Eyes) -> (Shape, Eyes) -> Bool`.
It takes two faces, each a pair of a shape and a color.
It returns whether both parts are equal.

```idris
areSameFace (Oval, Green) (Oval, Green) -- => True
areSameFace (Oval, Green) (Oval, Blue) -- => False
```

## 4. Open the door

Define the function `tryToEnter`, of type `Shape -> Shape -> String`.
It takes the shape that the camera has seen, and the one that the system knows.
If they are equal, it returns the result of `enter`, and otherwise `"Go away!"`.

```idris
tryToEnter Square Square -- => "Welcome!"
tryToEnter Square Oval -- => "Go away!"
```

## 5. Accept a code

When the camera is broken, people can type a code instead, which has exactly 4 digits.

Define the function `toCode`, of type `{n : Nat} -> Vect n Nat -> Maybe (Vect 4 Nat)`.
It takes a vector with the digits that somebody has typed.
If there are 4 of them, it returns the vector, whose type now says so, and otherwise `Nothing`.

```idris
toCode [3, 1, 4, 1] -- => Just [3, 1, 4, 1]
toCode [3, 1, 4] -- => Nothing
```
