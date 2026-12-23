# Introduction

## Booleans

A value of type `Bool` is either `True` or `False`, both with a capital letter.

```idris
isRaining : Bool
isRaining = True

haveUmbrella : Bool
haveUmbrella = False
```

Three operations combine them:

- `a && b` is `True` when both are `True`.
- `a || b` is `True` when at least one is `True`.
- `not a` is `True` when `a` is `False`.

```idris
isRaining && haveUmbrella -- => False
isRaining || haveUmbrella -- => True
not haveUmbrella -- => True
```

`&&` binds more tightly than `||`, and parentheses change the order:

```idris
True || True && False -- => True
(True || True) && False -- => False
```

`not` is an ordinary function, so an argument that is more than a name needs parentheses:

```idris
not (isRaining && haveUmbrella) -- => True
not isRaining && haveUmbrella -- => False
```

The second line means `(not isRaining) && haveUmbrella`.

A function can return the result directly:

```idris
staysDry : Bool -> Bool -> Bool
staysDry raining umbrella = not raining || umbrella
```

```idris
staysDry True False -- => False
```
