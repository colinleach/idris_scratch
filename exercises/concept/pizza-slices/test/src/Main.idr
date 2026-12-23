module Main

import System
import Tester
import Tester.Runner

import PizzaSlices

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The same for a Maybe Double, which may have a small rounding error.
testSize : String -> Lazy (Maybe Double) -> Maybe Double -> Test
testSize description actual expected = test description $ do
  pure ()
  if close actual expected then pure () else assertEq actual expected
  where
    close : Maybe Double -> Maybe Double -> Bool
    close (Just x) (Just y) = abs (x - y) < 1.0e-9
    close Nothing Nothing = True
    close _ _ = False

tests : List Test
tests =
  [ testEq "1. whole size of a slice"                  (wholeSize (Just 16.755)) (Just 16)
  , testEq "1. size that is whole already"             (wholeSize (Just 14)) (Just 14)
  , testEq "1. size below one"                         (wholeSize (Just 0.4)) (Just 0)
  , testEq "1. no size"                                (wholeSize Nothing) Nothing
  , testSize "2. slice of a large pizza"               (sliceSize (Just 16) (Just 12)) (Just 16.755160819145562)
  , testSize "2. whole pizza as one slice"             (sliceSize (Just 2) (Just 1)) (Just 3.141592653589793)
  , testSize "2. pizza with no size"                   (sliceSize (Just 0) (Just 8)) (Just 0)
  , testSize "2. missing diameter"                     (sliceSize Nothing (Just 8)) Nothing
  , testSize "2. missing number of slices"             (sliceSize (Just 16) Nothing) Nothing
  , testSize "2. both missing"                         (sliceSize Nothing Nothing) Nothing
  , testSize "2. negative diameter"                    (sliceSize (Just (-16)) (Just 8)) Nothing
  , testSize "2. no slices"                            (sliceSize (Just 16) (Just 0)) Nothing
  , testSize "2. negative number of slices"            (sliceSize (Just 16) (Just (-8))) Nothing
  , testSize "3. text with two numbers"                (sliceSizeFromText "16" "12") (Just 16.755160819145562)
  , testSize "3. text for a diameter with a fraction"  (sliceSizeFromText "12.5" "25") (Just 4.908738521234052)
  , testSize "3. text that is not a diameter"          (sliceSizeFromText "Pepperoni" "6") Nothing
  , testSize "3. text that is not a number of slices"  (sliceSizeFromText "16" "six") Nothing
  , testSize "3. empty text"                           (sliceSizeFromText "" "") Nothing
  , testSize "3. text for half a slice"                (sliceSizeFromText "16" "7.5") Nothing
  , testSize "3. text for a negative diameter"         (sliceSizeFromText "-16" "8") Nothing
  , testEq "4. slice A is bigger"                      (biggerSlice (Just 25.1) (Just 18.8)) "Slice A is bigger"
  , testEq "4. slice B is bigger"                      (biggerSlice (Just 20.1) (Just 21.2)) "Slice B is bigger"
  , testEq "4. slices of the same size"                (biggerSlice (Just 20.1) (Just 20.1)) "Neither slice is bigger"
  , testEq "4. only slice A has a size"                (biggerSlice (Just 25.1) Nothing) "Slice A is bigger"
  , testEq "4. only slice B has a size"                (biggerSlice Nothing (Just 25.1)) "Slice B is bigger"
  , testEq "4. neither slice has a size"               (biggerSlice Nothing Nothing) "Neither slice is bigger"
  , testEq "4. a size of zero is bigger than no size"  (biggerSlice (Just 0) Nothing) "Slice A is bigger"
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
