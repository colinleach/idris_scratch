module Main

import System
import Tester
import Tester.Runner

import SecureTreasureChest

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- Task 1 is checked by the compiler. A `failing` block is an error itself
-- if the code in it compiles, or fails for another reason.
failing "MkChest is private"
  -- Task 1: other modules must not be able to look into a chest.
  steal : Chest a -> a
  steal (MkChest _ treasure) = treasure

failing "isLongEnough is private"
  -- Task 1: `isLongEnough` is nobody else's business.
  check : Bool
  check = isLongEnough "open sesame"

failing "between: Nothing and createChest"
  -- Task 1: the definition of `createChest` must not be visible.
  peek : SecureTreasureChest.createChest "" (the Nat 1) = Nothing
  peek = Refl

-- Task 1: this compiles only if other modules see the value of `minimumLength`.
rule : SecureTreasureChest.minimumLength = 8
rule = Refl

-- Opens a chest that may not be there.
open' : String -> Maybe (Chest a) -> Maybe a
open' attempt (Just chest) = getTreasure attempt chest
open' _ Nothing = Nothing

ruby : Lazy (Maybe (Chest String))
ruby = createChest "open sesame" "ruby"

replace' : String -> b -> Maybe (Chest a) -> Maybe (Chest b)
replace' attempt treasure (Just chest) = replaceTreasure attempt treasure chest
replace' _ _ Nothing = Nothing

change' : String -> String -> Maybe (Chest a) -> Maybe (Chest a)
change' attempt password (Just chest) = changePassword attempt password chest
change' _ _ Nothing = Nothing

exists : Maybe (Chest a) -> Bool
exists (Just _) = True
exists Nothing = False

tests : List Test
tests =
  [ testEq "2. a long password"                    (exists (createChest "open sesame" "ruby")) True
  , testEq "2. a password of eight characters"     (exists (createChest "12345678" 100)) True
  , testEq "2. a password of seven characters"     (exists (createChest "1234567" 100)) False
  , testEq "3. the right password"                 (open' "open sesame" ruby) (Just "ruby")
  , testEq "3. the wrong password"                 (open' "open sesami" ruby) Nothing
  , testEq "3. another kind of treasure"           (open' "correct horse" (createChest "correct horse" [1, 2, 3])) (Just [1, 2, 3])
  , testEq "4. replace the treasure"               (open' "open sesame" (replace' "open sesame" "opal" ruby)) (Just "opal")
  , testEq "4. replace it with another type"       (open' "open sesame" (replace' "open sesame" 100 ruby)) (Just 100)
  , testEq "4. replace it with the wrong password" (exists (replace' "open sesami" "opal" ruby)) False
  , testEq "5. the new password opens the chest"   (open' "correct horse" (change' "open sesame" "correct horse" ruby)) (Just "ruby")
  , testEq "5. the old password does not"          (open' "open sesame" (change' "open sesame" "correct horse" ruby)) Nothing
  , testEq "5. the wrong old password"             (exists (change' "open sesami" "correct horse" ruby)) False
  , testEq "5. a new password that is too short"   (exists (change' "open sesame" "horse" ruby)) False
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
