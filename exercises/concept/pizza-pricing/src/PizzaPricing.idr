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
pizzaPrice pizza = ?pizzaPrice_rhs

export
orderPrice : List Pizza -> Integer
orderPrice pizzas = ?orderPrice_rhs

export
countToppings : Pizza -> Nat
countToppings pizza = ?countToppings_rhs

export
removeSauce : Pizza -> Pizza
removeSauce pizza = ?removeSauce_rhs
