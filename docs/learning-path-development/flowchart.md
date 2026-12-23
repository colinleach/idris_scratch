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
style basics fill:#cfc

basics -->|booleans| booleans["annalyns-infiltration"]
style booleans fill:#cfc

booleans -->|numbers| numbers["currency-exchange"]
style numbers fill:#cfc

numbers -->|conditionals| conditionals["cars-assemble"]
style conditionals fill:#cfc

conditionals -->|local-definitions| local-definitions["expedition-rations"]
style local-definitions fill:#cfc

conditionals -->|strings| strings["log-levels"]
style strings fill:#cfc

strings -->|string-formatting| string-formatting["party-robot"]
style string-formatting fill:#cfc

local-definitions -->|pattern-matching| pattern-matching["blackjack"]
string-formatting -->|pattern-matching| pattern-matching["blackjack"]
style pattern-matching fill:#cfc

pattern-matching -->|data-types| data-types["valentines-day"]
style data-types fill:#cfc

pattern-matching -->|tuples| tuples["tisbury-treasure-hunt"]
style tuples fill:#cfc

data-types -->|maybe| maybe["pizza-slices"]
style maybe fill:#cfc

maybe -->|lists| lists["tracks-on-tracks-on-tracks"]
style lists fill:#cfc

lists -->|recursion| recursion["bird-count"]
style recursion fill:#cfc

recursion -->|natural-numbers| natural-numbers["pipers-pie"]
style natural-numbers fill:#cfc

natural-numbers -->|totality| totality["bottomless-stair"]
style totality fill:#cfc

lists -->|records| records["bandwagoner"]
tuples -->|records| records["bandwagoner"]
style records fill:#cfc

recursion -->|higher-order-functions| higher-order-functions["cheese-club"]
style higher-order-functions fill:#cfc

higher-order-functions -->|chars| chars["squeaky-clean"]
style chars fill:#cfc

higher-order-functions -->|list-comprehensions| list-comprehensions["boutique-suggestions"]
tuples -->|list-comprehensions| list-comprehensions["boutique-suggestions"]
style list-comprehensions fill:#cfc

higher-order-functions -->|currying| currying["coordinate-transformation"]
tuples -->|currying| currying["coordinate-transformation"]
style currying fill:#cfc

currying -->|function-composition| function-composition["high-school-sweetheart"]
chars -->|function-composition| function-composition["high-school-sweetheart"]
style function-composition fill:#cfc

currying -->|folds| folds["librarians-ledger"]
style folds fill:#cfc

recursion -->|recursive-types| recursive-types["pizza-pricing"]
style recursive-types fill:#cfc

higher-order-functions -->|generics| generics["treasure-chest"]
tuples -->|generics| generics["treasure-chest"]
style generics fill:#cfc

generics -->|implicit-arguments| implicit-arguments["lillys-lasagna-leftovers"]
style implicit-arguments fill:#cfc

chars -->|either| either["password-checker"]
style either fill:#cfc

generics -->|interfaces| interfaces["airport-robot"]
records -->|interfaces| interfaces["airport-robot"]
style interfaces fill:#cfc

interfaces -->|ordering| ordering["blorkemon-cards"]
style ordering fill:#cfc

interfaces -->|operators| operators["dead-reckoning"]
style operators fill:#cfc

interfaces -->|monoids| monoids["harvest-festival"]
folds -->|monoids| monoids["harvest-festival"]
style monoids fill:#cfc

folds -->|maps| maps["high-score-board"]
style maps fill:#cfc

maps -->|sets| sets["gotta-snatch-em-all"]
style sets fill:#cfc

conditionals -->|bitwise-operations| bitwise-operations["secrets"]
style bitwise-operations fill:#cfc

generics -->|modules| modules["secure-treasure-chest"]
style modules fill:#cfc

interfaces -->|functors| functors["faded-inscriptions"]
either -->|functors| functors["faded-inscriptions"]
style functors fill:#cfc

functors -->|applicatives| applicatives["hoist-manifest"]
monoids -->|applicatives| applicatives["hoist-manifest"]
style applicatives fill:#cfc

applicatives -->|monads| monads["go"]
style monads fill:#cfc

monads -->|io| io["riddle-guardian"]
style io fill:#cfc

io -->|mutable-references| mutable-references["election-day"]
style mutable-references fill:#cfc

io -->|randomness| randomness["captains-log"]
style randomness fill:#cfc

monads -->|state| state["relic-tags"]
style state fill:#cfc

recursive-types -->|laziness| laziness["endless-scroll"]
generics -->|laziness| laziness["endless-scroll"]
natural-numbers -->|laziness| laziness["endless-scroll"]
style laziness fill:#cfc

laziness -->|streams| streams["lucas-numbers"]
totality -->|streams| streams["lucas-numbers"]
style streams fill:#cfc

natural-numbers -->|vectors| vectors["elyses-enchantments"]
implicit-arguments -->|vectors| vectors["elyses-enchantments"]
style vectors fill:#cfc

vectors -->|fin| fin["seven-lanterns"]
style fin fill:#cfc

vectors -->|indexed-types| indexed-types["treasure-factory"]
style indexed-types fill:#cfc

indexed-types -->|type-level-functions| type-level-functions["factory-sensors"]
style type-level-functions fill:#cfc

fin -->|dependent-pairs| dependent-pairs["elyses-transformative-enchantments"]
style dependent-pairs fill:#cfc

vectors -->|equality-proofs| equality-proofs["arbiters-door"]
totality -->|equality-proofs| equality-proofs["arbiters-door"]
style equality-proofs fill:#cfc

equality-proofs -->|proof-arguments| proof-arguments["guardians-scale"]
either -->|proof-arguments| proof-arguments["guardians-scale"]
style proof-arguments fill:#cfc

proof-arguments -->|decidable-equality| decidable-equality["faceid-2"]
interfaces -->|decidable-equality| decidable-equality["faceid-2"]
style decidable-equality fill:#cfc

implicit-arguments -->|quantities| quantities["cloakroom"]
style quantities fill:#cfc
```
