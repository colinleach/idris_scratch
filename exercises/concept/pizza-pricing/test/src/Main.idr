module Main

import System
import Tester
import Tester.Runner

import PizzaPricing

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The tests compare pizzas as strings, since the exercise's type has no
-- `==` or `show`.
pizzaText : Pizza -> String
pizzaText Margherita = "Margherita"
pizzaText Caprese = "Caprese"
pizzaText Formaggio = "Formaggio"
pizzaText (ExtraSauce pizza) = "ExtraSauce (\{pizzaText pizza})"
pizzaText (ExtraToppings pizza) = "ExtraToppings (\{pizzaText pizza})"

testPizza : String -> Lazy Pizza -> Pizza -> Test
testPizza description actual expected =
  testEq description (pizzaText actual) (pizzaText expected)

tests : List Test
tests =
  [ testEq "1. price of a Margherita"             (pizzaPrice Margherita) 7
  , testEq "1. price of a Caprese"                (pizzaPrice Caprese) 9
  , testEq "1. price of a Formaggio"              (pizzaPrice Formaggio) 10
  , testEq "1. price with extra sauce"            (pizzaPrice (ExtraSauce Caprese)) 10
  , testEq "1. price with extra toppings"         (pizzaPrice (ExtraToppings Margherita)) 9
  , testEq "1. price with several extras"         (pizzaPrice (ExtraToppings (ExtraSauce (ExtraToppings Formaggio)))) 15
  , testEq "2. price of an empty order"           (orderPrice []) 0
  , testEq "2. price of an order of one pizza"    (orderPrice [ExtraToppings Margherita]) 12
  , testEq "2. price of an order of two pizzas"   (orderPrice [Margherita, Formaggio]) 19
  , testEq "2. price of an order of three pizzas" (orderPrice [Margherita, ExtraSauce Formaggio, Caprese]) 27
  , testEq "2. price of a large order"
      (orderPrice
        [ Margherita, Caprese, ExtraToppings Caprese, Formaggio, ExtraSauce Caprese
        , Formaggio, Caprese, Margherita, ExtraSauce Margherita
        ])
      81
  , testEq "3. toppings on a plain pizza"             (countToppings Caprese) 0
  , testEq "3. toppings on a pizza with extra sauce"  (countToppings (ExtraSauce Margherita)) 0
  , testEq "3. extra toppings once"                   (countToppings (ExtraToppings Formaggio)) 1
  , testEq "3. extra toppings three times, with sauce between them"
      (countToppings (ExtraToppings (ExtraSauce (ExtraToppings (ExtraToppings Margherita)))))
      3
  , testPizza "4. remove sauce from a plain pizza"    (removeSauce Formaggio) Formaggio
  , testPizza "4. remove sauce once"                  (removeSauce (ExtraSauce Caprese)) Caprese
  , testPizza "4. remove sauce twice"                 (removeSauce (ExtraSauce (ExtraSauce Caprese))) Caprese
  , testPizza "4. remove sauce under extra toppings"
      (removeSauce (ExtraToppings (ExtraSauce (ExtraToppings Margherita))))
      (ExtraToppings (ExtraToppings Margherita))
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
