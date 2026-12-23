# Concept tree for the Idris syllabus

Each box is a concept exercise, and each arrow is labelled with the concept that the exercise it points to teaches.
An arrow comes from a prerequisite concept's exercise.
Arrows implied by a longer path are left out: if C needs A and B, and B already needs A, only the arrow from B is drawn.

Pale green boxes have the concept's docs written, bright green boxes have the exercise too, and white boxes are still planned.

The diagram is generated from `LEARNING_PATH_ROADMAP.md`, which is the source of truth, by the `flowchart` Claude Code skill.
Don't edit it by hand.

Docs-only concepts have no exercise, so they don't appear, and arrows from them are left out: `monad-transformers`, `arrays`, `interactive-editing`, `views`.

```mermaid
graph TD

start(("Start")) -->|basics| basics["lasagna"]
style basics fill:#0f0

basics -->|booleans| booleans["annalyns-infiltration"]
style booleans fill:#0f0

booleans -->|numbers| numbers["currency-exchange"]
style numbers fill:#0f0

numbers -->|conditionals| conditionals["cars-assemble"]
style conditionals fill:#0f0

conditionals -->|local-definitions| local-definitions["expedition-rations"]
style local-definitions fill:#0f0

conditionals -->|strings| strings["log-levels"]
style strings fill:#0f0

strings -->|string-formatting| string-formatting["party-robot"]
style string-formatting fill:#0f0

local-definitions -->|pattern-matching| pattern-matching["blackjack"]
string-formatting -->|pattern-matching| pattern-matching["blackjack"]
style pattern-matching fill:#0f0

pattern-matching -->|data-types| data-types["valentines-day"]
style data-types fill:#0f0

pattern-matching -->|tuples| tuples["tisbury-treasure-hunt"]
style tuples fill:#0f0

data-types -->|maybe| maybe["pizza-slices"]
style maybe fill:#0f0

maybe -->|lists| lists["tracks-on-tracks-on-tracks"]
style lists fill:#0f0

lists -->|recursion| recursion["bird-count"]
style recursion fill:#0f0

recursion -->|natural-numbers| natural-numbers["pipers-pie"]
style natural-numbers fill:#0f0

natural-numbers -->|totality| totality["bottomless-stair"]
style totality fill:#0f0

lists -->|records| records["bandwagoner"]
tuples -->|records| records["bandwagoner"]
style records fill:#0f0

recursion -->|higher-order-functions| higher-order-functions["cheese-club"]
style higher-order-functions fill:#0f0

higher-order-functions -->|chars| chars["squeaky-clean"]
style chars fill:#0f0

higher-order-functions -->|list-comprehensions| list-comprehensions["boutique-suggestions"]
tuples -->|list-comprehensions| list-comprehensions["boutique-suggestions"]
style list-comprehensions fill:#0f0

higher-order-functions -->|currying| currying["coordinate-transformation"]
tuples -->|currying| currying["coordinate-transformation"]
style currying fill:#0f0

currying -->|function-composition| function-composition["high-school-sweetheart"]
chars -->|function-composition| function-composition["high-school-sweetheart"]
style function-composition fill:#0f0

currying -->|folds| folds["librarians-ledger"]
style folds fill:#0f0

recursion -->|recursive-types| recursive-types["pizza-pricing"]
style recursive-types fill:#0f0

higher-order-functions -->|generics| generics["treasure-chest"]
tuples -->|generics| generics["treasure-chest"]
style generics fill:#0f0

generics -->|implicit-arguments| implicit-arguments["lillys-lasagna-leftovers"]
style implicit-arguments fill:#0f0

chars -->|either| either["password-checker"]
style either fill:#0f0

generics -->|interfaces| interfaces["airport-robot"]
records -->|interfaces| interfaces["airport-robot"]
style interfaces fill:#0f0

interfaces -->|ordering| ordering["blorkemon-cards"]
style ordering fill:#0f0

interfaces -->|operators| operators["dead-reckoning"]
style operators fill:#0f0

interfaces -->|monoids| monoids["harvest-festival"]
folds -->|monoids| monoids["harvest-festival"]
style monoids fill:#0f0

folds -->|maps| maps["high-score-board"]
style maps fill:#0f0

maps -->|sets| sets["gotta-snatch-em-all"]
style sets fill:#0f0

conditionals -->|bitwise-operations| bitwise-operations["secrets"]
style bitwise-operations fill:#0f0

generics -->|modules| modules["secure-treasure-chest"]
style modules fill:#0f0

interfaces -->|functors| functors["faded-inscriptions"]
either -->|functors| functors["faded-inscriptions"]
style functors fill:#0f0

functors -->|applicatives| applicatives["hoist-manifest"]
monoids -->|applicatives| applicatives["hoist-manifest"]
style applicatives fill:#0f0

applicatives -->|monads| monads["go"]
style monads fill:#0f0

monads -->|io| io["riddle-guardian"]
style io fill:#0f0

io -->|mutable-references| mutable-references["election-day"]
style mutable-references fill:#0f0

io -->|randomness| randomness["captains-log"]
style randomness fill:#0f0

monads -->|state| state["relic-tags"]
style state fill:#0f0

recursive-types -->|laziness| laziness["endless-scroll"]
generics -->|laziness| laziness["endless-scroll"]
natural-numbers -->|laziness| laziness["endless-scroll"]
style laziness fill:#0f0

laziness -->|streams| streams["lucas-numbers"]
totality -->|streams| streams["lucas-numbers"]
style streams fill:#0f0

natural-numbers -->|vectors| vectors["elyses-enchantments"]
implicit-arguments -->|vectors| vectors["elyses-enchantments"]
style vectors fill:#0f0

vectors -->|fin| fin["seven-lanterns"]
style fin fill:#0f0

vectors -->|indexed-types| indexed-types["treasure-factory"]
style indexed-types fill:#0f0

indexed-types -->|type-level-functions| type-level-functions["factory-sensors"]
style type-level-functions fill:#0f0

fin -->|dependent-pairs| dependent-pairs["elyses-transformative-enchantments"]
style dependent-pairs fill:#0f0

vectors -->|equality-proofs| equality-proofs["arbiters-door"]
totality -->|equality-proofs| equality-proofs["arbiters-door"]
style equality-proofs fill:#0f0

equality-proofs -->|proof-arguments| proof-arguments["guardians-scale"]
either -->|proof-arguments| proof-arguments["guardians-scale"]
style proof-arguments fill:#0f0

proof-arguments -->|decidable-equality| decidable-equality["faceid-2"]
interfaces -->|decidable-equality| decidable-equality["faceid-2"]
style decidable-equality fill:#0f0

implicit-arguments -->|quantities| quantities["cloakroom"]
style quantities fill:#0f0
```
