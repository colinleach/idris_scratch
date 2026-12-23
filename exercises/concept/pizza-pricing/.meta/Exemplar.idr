module PizzaPricing

public export
data Pizza
  = Margherita
  | Caprese
  | Formaggio
  | ExtraSauce Pizza
  | ExtraToppings Pizza

export
pizzaPrice : Pizza -> Integer
pizzaPrice Margherita = 7
pizzaPrice Caprese = 9
pizzaPrice Formaggio = 10
pizzaPrice (ExtraSauce pizza) = 1 + pizzaPrice pizza
pizzaPrice (ExtraToppings pizza) = 2 + pizzaPrice pizza

priceOfAll : List Pizza -> Integer
priceOfAll [] = 0
priceOfAll (pizza :: rest) = pizzaPrice pizza + priceOfAll rest

deliveryFee : List Pizza -> Integer
deliveryFee [_] = 3
deliveryFee [_, _] = 2
deliveryFee _ = 0

export
orderPrice : List Pizza -> Integer
orderPrice pizzas = priceOfAll pizzas + deliveryFee pizzas

export
countToppings : Pizza -> Nat
countToppings (ExtraSauce pizza) = countToppings pizza
countToppings (ExtraToppings pizza) = 1 + countToppings pizza
countToppings _ = 0

export
removeSauce : Pizza -> Pizza
removeSauce (ExtraSauce pizza) = removeSauce pizza
removeSauce (ExtraToppings pizza) = ExtraToppings (removeSauce pizza)
removeSauce pizza = pizza
