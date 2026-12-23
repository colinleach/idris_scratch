# Idris Track Learning Path Roadmap

This document is the plan for the Idris track's concepts and concept exercises.
It lists every planned concept in syllabus order, with what it teaches and which exercise teaches it.
It is a working document for maintainers, and is not shown on the Exercism website.

It is planned and built with Claude Code skills: `syllabus-design` writes and updates it, and `add-concept` and `add-concept-exercise` read it.

## Design principles

- **One concept per exercise**: each concept is taught by exactly one concept exercise, and each exercise teaches exactly one concept.
- **Prerequisites form a graph**: every concept except `basics` has one or more prerequisites, and each exercise must be solvable with its own concept plus those up its prerequisite chain.
  The **Prerequisites** lines list only the direct ones.
- **Idris 2, version 0.8.0**: everything must run in the test runner's Docker image, with only `base` and `contrib`.
- **No Haskell needed**: the official documentation assumes that the reader knows Haskell or OCaml.
  This syllabus does not: it starts from Python, JavaScript or Java.
- **The functional core comes first**: pattern matching, lists, recursion and higher-order functions, in small steps.
- **Dependent types are the goal, not an appendix**: `natural-numbers`, `generics` and `implicit-arguments` lead straight to `vectors`, with no detour through interfaces or monads.
  After `generics`, students can take the branch with interfaces and effects, or the one with dependent types, in either order.
- **Total by default**: functions in the docs cover every case, and partial functions appear only as something to avoid.
- **Reuse existing Exercism stories** where they fit, and invent new ones only where none does.
  Julia and R come first; OCaml, Elm, Gleam and Lean where Idris's features are closer to theirs.
- **Stubs compile**: every name the tests use is defined in the stub, as a hole.
- **Docs-only concepts**: a concept with no suitable exercise can be written without one, as reference docs to link to.
  Its **Concept Exercise** line says "None: docs only".
  No exercise can list it as a prerequisite, since no exercise teaches it, so its **Prerequisites** only suggest a reading order.

## Open questions

Claude made these choices on 2026-12-23, when the user asked for the syllabus to be designed without waiting for them.
None is hard to change before the exercises are written.

- **Start of the syllabus**: a single line, `basics`, `booleans`, `numbers`, then `conditionals`, as on the user's OCaml, Ballerina, Free Pascal, D and Fortran tracks.
- **Size**: 52 concepts with an exercise, and 4 that are docs only.
  This is larger than the user's other tracks, because of the 8 concepts about dependent types.
- **Two new stories**: *Harvest Festival* for `monoids`, and *Cloakroom* for `quantities`.
  No existing story was found for either.
- **Lean's stories**: eleven exercises come from the Lean track, where they are chapters of one long adventure.
  Each needs a new opening that stands alone.
- **Left out**, with the reasons:
  - *Foreign function interface*: it is mostly about C or Scheme, depends on the backend, and is hard to test in the runner.
  - *Concurrency*: `System.Concurrency` is low-level, its support differs between backends, and tests could be unreliable.
  - *Exceptions*: errors are values, which `either`, `applicatives`, `monads` and `monad-transformers` cover.
    `Control.App` has exceptions, but is a whole system of its own.
  - *Files*: a section in `io` covers them, since tests would need files on disk.
  - *Elaborator reflection*: too advanced, apart from deriving `Show`, in `interfaces`.

## Concepts

A ✅ marks a concept whose docs are written.
Whether its exercise is written too is recorded in `config.json`, and shown in `flowchart.md`.

### `basics` ✅

- **Prerequisites**: None
- **Teaches**: Definitions with a type signature, function application without parentheses or commas, `Integer` with `+`, `-` and `*`, reading a type such as `Integer -> Integer -> Integer`, negative arguments, definitions having to come before their use, `--` and `{- -}` comments, holes such as `?area_rhs`, `module` and `export`.
  `about.md` also covers the REPL, `|||` documentation comments, and names.
- **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): compute preparation, remaining and total cooking times with simple functions.

### `booleans` ✅

- **Prerequisites**: `basics`
- **Teaches**: `Bool`, `True` and `False`, `&&`, `||` and `not`, precedence, and short-circuit evaluation.
- **Concept Exercise**: *Annalyn's Infiltration* (`annalyns-infiltration`, existing story, from `julia/annalyns-infiltration`): decide which rescue actions are possible.

### `numbers` ✅

- **Prerequisites**: `booleans`
- **Teaches**: `Integer`, `Double` and `Nat`, literals taking their type from the context, no implicit conversion, `cast`, `/` for `Double`, `div` and `mod`, and `floor` and `ceiling`.
  `about.md` also covers `Int` and the fixed-width types, division by zero, `the`, and rounding errors.
- **Concept Exercise**: *Currency Exchange* (`currency-exchange`, existing story, from `julia/currency-exchange`): work out exchanged values, numbers of bills and leftovers.
- **Note**: The exercise must not need `if` or comparisons.

### `conditionals` ✅

- **Prerequisites**: `numbers`
- **Teaches**: `==`, `/=`, `<`, `>`, `<=` and `>=`, `if ... then ... else` as an expression, both branches having the same type, `else` being compulsory, `else if`, and `min` and `max`.
- **Concept Exercise**: *Cars, Assemble!* (`cars-assemble`, existing story, from `julia/cars-assemble`): compute success rates and production by speed band.

### `local-definitions` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: `let ... in`, several definitions in one `let`, `where` with type signatures, helpers using the outer function's arguments, and indentation.
  `about.md` also covers shadowing, and choosing between `let` and `where`.
- **Concept Exercise**: *Expedition Rations* (`expedition-rations`, existing story, from `lean/expedition-rations`): work out the crates, spare rations and costs for a journey.

### `strings` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: `String`, escapes, `++`, `length` giving a `Nat`, `==` and `<` on strings, `import Data.String`, `toUpper`, `toLower`, `trim`, `isPrefixOf`, `isSuffixOf` and `isInfixOf`, and `substr`.
  `about.md` also covers multiline and raw strings, and strings being Unicode.
- **Concept Exercise**: *Log Levels* (`log-levels`, existing story, from `julia/log-levels`): extract the level and message from log lines, and reformat them.

### `string-formatting` ✅

- **Prerequisites**: `strings`
- **Teaches**: `show`, interpolation with `\{ }`, only strings going into it directly, `padLeft` and `padRight`, and `replicate`.
  `about.md` also covers the `Interpolation` interface, `show` on strings, and rounding a `Double` for display.
- **Concept Exercise**: *Party Robot* (`party-robot`, existing story, from `go/party-robot`): welcome guests and give directions.

### `pattern-matching` ✅

- **Prerequisites**: `local-definitions`, `string-formatting`
- **Teaches**: Definitions with several clauses, literal patterns, names and `_`, clauses tried in order, `case ... of`, and the error for a missing case.
  `about.md` also covers `partial`, unreachable clauses, matching in a lambda, and there being no guards.
- **Concept Exercise**: *Blackjack* (`blackjack`, existing story, from `r/blackjack`): value cards and decide the first move.

### `data-types` ✅

- **Prerequisites**: `pattern-matching`
- **Teaches**: `data` declarations, type and data constructors, constructors with arguments, matching on them, and coverage finding a missing constructor.
  `about.md` also covers the long form of `data`, `Bool` as an example, and why a new type has no `==` or `show`.
- **Concept Exercise**: *Valentine's Day* (`valentines-day`, existing story, from `fsharp/valentines-day`): choose an activity from a partner's suggestions.
- **Note**: The stub declares the types, so the exercise needs new tasks on them.

### `tuples` ✅

- **Prerequisites**: `pattern-matching`
- **Teaches**: Tuples and their types, `fst` and `snd`, matching in arguments and in `let`, returning several values, and `case` on two values at once.
  `about.md` also covers `()`, and longer tuples being nested pairs.
- **Concept Exercise**: *Tisbury Treasure Hunt* (`tisbury-treasure-hunt`, existing story, from `fsharp/tisbury-treasure-hunt`): extract, match and combine treasure coordinates.

### `maybe` ✅

- **Prerequisites**: `data-types`
- **Teaches**: `Maybe`, `Just` and `Nothing`, types that take a type, matching, `fromMaybe` and `maybe`, functions that may have no answer, and `parseInteger` and `parseDouble`.
  `about.md` also covers `isJust`, `<|>`, and laziness in the default.
- **Concept Exercise**: *Pizza Slices* (`pizza-slices`, existing story, from `swift/pizza-slices`): compute the size of a slice when the input may be invalid.

### `lists` ✅

- **Prerequisites**: `maybe`
- **Teaches**: `List`, literals, `[]` and `::`, `++`, `length`, `reverse`, `elem`, `import Data.List`, matching on `[]`, `[x]` and `x :: xs`, and `head'` and `last'`.
  `about.md` also covers `take`, `drop`, `head` with its proof of non-emptiness, sharing, and the cost of each operation.
- **Concept Exercise**: *Tracks on Tracks on Tracks* (`tracks-on-tracks-on-tracks`, existing story, from `fsharp/tracks-on-tracks-on-tracks`): build and query a list of languages.

### `recursion` ✅

- **Prerequisites**: `lists`
- **Teaches**: Recursive functions on lists, base cases, building a list on the way back, accumulators and a helper in `where`, and recursion in place of loops.
  `about.md` also covers tail calls, and `mutual` recursion.
- **Concept Exercise**: *Bird Count* (`bird-count`, existing story, from `elixir/bird-count`): total and query daily bird counts.
- **Note**: The accumulator's helper can be a separate function, since `local-definitions` is not a prerequisite.

### `natural-numbers` ✅

- **Prerequisites**: `recursion`
- **Teaches**: `Z` and `S`, literals as shorthand for them, matching on `Z` and `S k`, recursion on a `Nat`, `minus`, and converting with `cast` and `integerToNat`.
  `about.md` also covers why `-` does not work, `S` and `Z` being efficient when compiled, and matching on two numbers at once.
- **Concept Exercise**: *Piper's Pie* (`pipers-pie`, existing story, from `elm/pipers-pie`): compute factorials, double factorials and an approximation of π.

### `totality` ✅

- **Prerequisites**: `natural-numbers`
- **Teaches**: `total`, `covering` and `partial`, a total function covering every case and always finishing, the argument getting smaller, `%default total`, and fuel as a way to make a function total.
  `about.md` also covers `assert_total`, why proofs and types need it, and how Idris decides.
- **Concept Exercise**: *Bottomless Stair* (`bottomless-stair`, existing story, from `lean/bottomless-stair`): solve riddles about digits and divisors with functions that always finish.

### `records` ✅

- **Prerequisites**: `lists`, `tuples`
- **Teaches**: `record` declarations with a `constructor`, projections such as `team.name`, updating with `{ field := value }` and `{ field $= function }`, and matching on the constructor.
  `about.md` also covers nested updates, records with parameters, and named arguments to a constructor.
- **Concept Exercise**: *Bandwagoner* (`bandwagoner`, existing story, from `fsharp/bandwagoner`): model sports teams and their coaches.

### `higher-order-functions` ✅

- **Prerequisites**: `recursion`
- **Teaches**: Function types as arguments, lambdas, `map`, `filter`, `any` and `all`, `find`, `mapMaybe`, operator sections, and closures.
- **Concept Exercise**: *Cheese Club* (`cheese-club`, existing story, from `julia/cheese-club`): classify customers and transform their ratings.

### `chars` ✅

- **Prerequisites**: `higher-order-functions`
- **Teaches**: `Char` and its literals, `isAlpha`, `isDigit`, `isSpace`, `isUpper` and `isLower`, `toUpper` and `toLower` on characters, `ord` and `chr`, and `unpack` and `pack`.
  `about.md` also covers `strUncons`, and comparing with ranges.
- **Concept Exercise**: *Squeaky Clean* (`squeaky-clean`, existing story, from `julia/squeaky-clean`): clean up identifiers character by character.

### `list-comprehensions` ✅

- **Prerequisites**: `higher-order-functions`, `tuples`
- **Teaches**: Ranges such as `[1..10]` and `[1, 3..9]`, comprehensions with one and more generators, conditions, `let` in a comprehension, and the order of the results.
- **Concept Exercise**: *Boutique Suggestions* (`boutique-suggestions`, existing story, from `elixir/boutique-suggestions`): suggest outfits that match and that the customer can afford.
- **Note**: Garments are tuples, since `records` is not a prerequisite.

### `currying` ✅

- **Prerequisites**: `higher-order-functions`, `tuples`
- **Teaches**: Every function taking one argument, `a -> b -> c` as `a -> (b -> c)`, partial application, functions that return functions, and `flip`.
  `about.md` also covers `curry` and `uncurry`, and the order of arguments.
- **Concept Exercise**: *Coordinate Transformation* (`coordinate-transformation`, existing story, from the OCaml fork's adaptation): build and combine transformation functions.

### `function-composition` ✅

- **Prerequisites**: `currying`, `chars`
- **Teaches**: `.`, `$`, `|>`, pipelines of partially applied functions, and leaving out the last argument.
  `about.md` also covers `.:`, `id` and `const`, and when a pipeline helps.
- **Concept Exercise**: *High School Sweetheart* (`high-school-sweetheart`, existing story, from `gleam/high-school-sweetheart`): turn two names into initials in a heart.

### `folds` ✅

- **Prerequisites**: `currying`
- **Teaches**: `foldl` and `foldr`, choosing the accumulator, a tuple as the accumulator, `sum`, `product` and `concat`, and replacing recursion with a fold.
  `about.md` also covers `foldl` and `foldr` giving different results, and `foldlM`-style folds being left out.
- **Concept Exercise**: *Librarian's Ledger* (`librarians-ledger`, existing story, from `factor/librarians-ledger`): work out patrons' balances from their fines and payments.

### `recursive-types` ✅

- **Prerequisites**: `data-types`, `recursion`
- **Teaches**: Types that refer to themselves, functions that follow the shape of a type, and trees and expressions as examples.
  `about.md` also covers `mutual` types, and strict positivity.
- **Concept Exercise**: *Pizza Pricing* (`pizza-pricing`, existing story, from `fsharp/pizza-pricing`): price pizzas with any number of extras.

### `generics` ✅

- **Prerequisites**: `data-types`, `higher-order-functions`, `tuples`
- **Teaches**: Type variables in signatures, functions that work for any type, data types and records with parameters, and what a function can know about an `a`.
  `about.md` also covers `Type` as the type of types, kinds such as `Type -> Type`, and phantom parameters.
- **Concept Exercise**: *Treasure Chest* (`treasure-chest`, existing story, from `gleam/treasure-chest` and `elm/treasure-chest`): lock any kind of treasure in a chest.

### `implicit-arguments` ✅

- **Prerequisites**: `generics`
- **Teaches**: Lower-case names in types as implicit arguments, writing them with `{ }`, passing them by name, using them in a definition, named explicit arguments, and default arguments.
  `about.md` also covers the quantity `0` of unbound implicits, `auto` implicits in short, and `_` for an argument that Idris can find.
- **Concept Exercise**: *Lilly's Lasagna Leftovers* (`lillys-lasagna-leftovers`, existing story, from `common-lisp/lillys-lasagna-leftovers`): make the lasagna functions easier to use for different recipes.

### `either` ✅

- **Prerequisites**: `chars`, `data-types`
- **Teaches**: `Either`, `Left` for an error and `Right` for a result, an error type of one's own, matching, `either`, and when to use `Either` rather than `Maybe`.
  `about.md` also covers `mapFst`, `maybeToEither`, `partitionEithers`, and `Either` for two kinds of value.
- **Concept Exercise**: *Password Checker* (`password-checker`, existing story, from `fsharp/password-checker`): check a password against rules, and report the rule it breaks.

### `interfaces` ✅

- **Prerequisites**: `generics`, `records`
- **Teaches**: `interface` and implementations, constraints such as `Show a =>`, implementing `Show` and `Eq`, default methods, and implementations with constraints of their own.
  `about.md` also covers extending an interface, named implementations, and deriving with `%runElab`.
- **Concept Exercise**: *Airport Robot* (`airport-robot`, existing story, from `go/airport-robot`): greet visitors in their own language.

### `ordering` ✅

- **Prerequisites**: `interfaces`
- **Teaches**: `Ordering`, `compare`, implementing `Ord`, `sort`, `sortBy`, `comparing`, combining orderings with `<+>`, and reversing one.
- **Concept Exercise**: *Blorkemon Cards* (`blorkemon-cards`, existing story, from `elm/blorkemon-cards`): compare and sort trading cards.

### `operators` ✅

- **Prerequisites**: `interfaces`
- **Teaches**: Defining operators, `infixl`, `infixr`, `infix` and `prefix` with a precedence, implementing `Num` and `Neg`, and `fromInteger` giving meaning to literals.
  `about.md` also covers `export infixl`, and backticks with a fixity.
- **Concept Exercise**: *Dead Reckoning* (`dead-reckoning`, existing story, from `lean/dead-reckoning`): navigate with vectors that can be added and scaled.

### `monoids` ✅

- **Prerequisites**: `interfaces`, `folds`
- **Teaches**: `Semigroup` and `<+>`, `Monoid` and `neutral`, `concat` and `concatMap`, implementing both, and their laws.
  `about.md` also covers the named implementations for numbers and `Bool`, and `Maybe` as a monoid.
- **Concept Exercise**: *Harvest Festival* (`harvest-festival`, new story): combine the baskets and tallies of many growers into one.

### `maps` ✅

- **Prerequisites**: `folds`
- **Teaches**: `Data.SortedMap`, `empty`, `fromList`, `insert`, `delete`, `lookup`, `update`, `keys`, `values` and `toList`, and mapping over the values.
  `about.md` also covers `insertWith`, `mergeWith`, the `Ord` that keys need, and clashing names.
- **Concept Exercise**: *High Score Board* (`high-score-board`, existing story, from `gleam/high-score-board`): keep the scores of an arcade game.

### `sets` ✅

- **Prerequisites**: `maps`
- **Teaches**: `Data.SortedSet`, `empty`, `fromList`, `insert`, `delete`, `contains`, `union`, `intersection` and `difference`, and removing duplicates from a list.
- **Concept Exercise**: *Gotta Snatch 'Em All* (`gotta-snatch-em-all`, existing story, from `gleam/gotta-snatch-em-all`): manage a collection of cards.

### `bitwise-operations` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: `Bits8` and the other fixed-width types, hexadecimal and binary literals, `.&.`, `.|.` and `xor`, `complement`, and `shiftL` and `shiftR`.
  `about.md` also covers `testBit`, `setBit` and `popCount`, the type of a shift, and wrapping around.
- **Concept Exercise**: *Secrets* (`secrets`, existing story, from `julia/secrets`): shift, set, flip and clear bits, and decrypt a message.

### `modules` ✅

- **Prerequisites**: `generics`, `maybe`
- **Teaches**: Files and module names, `import`, `import ... as`, `private`, `export` and `public export` for functions and for types, abstract types, and `namespace`.
  `about.md` also covers `hiding`, `import public`, packages, and resolving clashing names.
- **Concept Exercise**: *Secure Treasure Chest* (`secure-treasure-chest`, existing story, from `gleam/secure-treasure-chest`): hide how a chest is made, so that only the password opens it.
- **Note**: The student chooses the export modifiers, so a wrong one must be seen by the tests: use a `failing` block in the test module.

### `functors` ✅

- **Prerequisites**: `interfaces`, `either`
- **Teaches**: `map` on `List`, `Maybe`, `Either` and pairs, `<$>`, the `Functor` interface, implementing it, and the laws.
  `about.md` also covers `<&>`, `$>`, `ignore`, functors inside functors, and `Bifunctor`.
- **Concept Exercise**: *Faded Inscriptions* (`faded-inscriptions`, existing story, from `lean/faded-inscriptions`): transform readings without disturbing what surrounds them.

### `applicatives` ✅

- **Prerequisites**: `functors`, `monoids`
- **Teaches**: `pure` and `<*>`, applying a function to several `Maybe` or `Either` values, implementing `Applicative`, collecting every error, and `traverse`.
  `about.md` also covers idiom brackets, `<*` and `*>`, `sequence`, `Alternative`, and the laws.
- **Concept Exercise**: *Hoist Manifest* (`hoist-manifest`, existing story, from `lean/hoist-manifest`): check a manifest, and report every fault at once.

### `monads` ✅

- **Prerequisites**: `applicatives`
- **Teaches**: `>>=`, steps that depend on earlier ones, `do` notation with `<-` and `let`, `Maybe` and `Either` as monads, `when`, and matching in a bind with `|`.
  `about.md` also covers implementing `Monad`, the list monad, `!`-notation, and the laws.
- **Concept Exercise**: *Go* (`go`, existing story, from `gleam/go` and `elm/go`): apply the rules of the game of Go, and stop at the first broken one.

### `io` ✅

- **Prerequisites**: `monads`
- **Teaches**: `IO` as a description of effects, `putStrLn`, `printLn` and `getLine`, `do` in `IO`, `pure`, `main`, `traverse_` and `for_`, and keeping pure code apart.
  `about.md` also covers `HasIO`, `System`, recursion as a loop, and files in short.
- **Concept Exercise**: *Riddle Guardian* (`riddle-guardian`, existing story, from `lean/riddle-guardian`): write a guardian that asks riddles and checks the answers.
- **Note**: The tests cannot easily supply input or capture output, so most tasks should take the action to run as an argument.

### `mutable-references` ✅

- **Prerequisites**: `io`
- **Teaches**: `Data.IORef`, `newIORef`, `readIORef`, `writeIORef` and `modifyIORef`, aliasing, and when mutation is worth it.
- **Concept Exercise**: *Election Day* (`election-day`, existing story, from `go/election-day`): count votes and announce the result.

### `randomness` ✅

- **Prerequisites**: `io`
- **Teaches**: `System.Random` from `contrib`, `randomRIO`, `rndSelect`, random numbers being effects, and testing random code.
  `about.md` also covers `randomIO`, and pure generators.
- **Concept Exercise**: *Captain's Log* (`captains-log`, existing story, from `julia/captains-log`): generate random registry numbers and stardates.

### `state` ✅

- **Prerequisites**: `monads`
- **Teaches**: `Control.Monad.State`, `State`, `get`, `put` and `modify`, `runState`, `evalState` and `execState`, and `traverse` with state.
- **Concept Exercise**: *Relic Tags* (`relic-tags`, existing story, from `lean/relic-tags`): number finds with a stamp that moves on by itself.

### `monad-transformers` ✅

- **Prerequisites**: `state`, `io`
- **Teaches**: `StateT` around `IO` and `Either`, `runStateT`, `lift`, `EitherT` with `throwE` and `catchE`, and how the order of the layers changes the result of an error.
  `about.md` also covers `MonadState` and `MonadError`, the other transformers, and when not to use one.
- **Concept Exercise**: None: docs only

### `laziness` ✅

- **Prerequisites**: `recursive-types`, `generics`, `natural-numbers`
- **Teaches**: Strict evaluation, `Lazy`, `Delay` and `Force` being inserted automatically, lazy arguments, and lazy fields in a data type.
  `about.md` also covers why `if` and `&&` can be ordinary functions, `Data.List.Lazy`, and lazy values being computed again at each use.
- **Concept Exercise**: *Endless Scroll* (`endless-scroll`, existing story, from `lean/endless-scroll`): read a scroll that is written only as it is unrolled.

### `streams` ✅

- **Prerequisites**: `laziness`, `totality`
- **Teaches**: `Stream`, `Inf`, `iterate`, `repeat` and `cycle`, `take` from a stream, corecursion, and productive functions being total.
  `about.md` also covers `Data.Stream`, `unfoldr`, infinite processes, and ranges such as `[1..]`.
- **Concept Exercise**: *Lucas Numbers* (`lucas-numbers`, existing story, from `elixir/lucas-numbers`): generate the Lucas numbers without end.

### `vectors` ✅

- **Prerequisites**: `natural-numbers`, `implicit-arguments`
- **Teaches**: `Data.Vect`, a type that mentions a value, `Vect n a`, `[]` and `::`, `head` and `tail` needing `S n`, `map` and `zipWith` keeping the length, `++` adding lengths, and writing functions on vectors.
  `about.md` also covers `replicate`, `fromList`, impossible cases being left out, and common type errors.
- **Concept Exercise**: *Elyse's Enchantments* (`elyses-enchantments`, existing story, from `r/elyses-enchantments`): add, remove and change cards in a deck whose size is part of its type.

### `fin` ✅

- **Prerequisites**: `vectors`
- **Teaches**: `Data.Fin`, `Fin n`, `FZ` and `FS`, literals, `index`, `replaceAt` and `updateAt`, and `natToFin` and `integerToFin` giving a `Maybe`.
  `about.md` also covers `finToNat`, `last`, `allFins`, arithmetic on `Fin`, and why there is no value of type `Fin 0`.
- **Concept Exercise**: *Seven Lanterns* (`seven-lanterns`, existing story, from `lean/seven-lanterns`): look after a ring of seven lanterns, without ever asking for an eighth.

### `indexed-types` ✅

- **Prerequisites**: `vectors`
- **Teaches**: The long form of `data`, types with an index, constructors that fix the index, types that describe the state of a thing, and functions that accept only some states.
  `about.md` also covers `Vect` as an example, parameters and indices, and well-typed expressions.
- **Concept Exercise**: *Treasure Factory* (`treasure-factory`, existing story, from `elm/treasure-factory`): build treasure chests that cannot be sold before they are checked.

### `type-level-functions` ✅

- **Prerequisites**: `indexed-types`
- **Teaches**: Types as values, functions that return a type, result types that depend on an argument, type synonyms, and `public export` for such functions.
  `about.md` also covers functions with a varying number of arguments, and types being erased.
- **Concept Exercise**: *Factory Sensors* (`factory-sensors`, existing story, from `julia/factory-sensors`): read sensors that each give their own type of reading.

### `dependent-pairs` ✅

- **Prerequisites**: `fin`
- **Teaches**: `(n ** Vect n a)`, why filtering a vector needs one, building and matching them, `_` for the first part, and `fst` and `snd`.
  `about.md` also covers `DPair`, `Exists` and `Subset`, and dependent records.
- **Concept Exercise**: *Elyse's Transformative Enchantments* (`elyses-transformative-enchantments`, existing story, from `javascript/elyses-transformative-enchantments`): transform decks whose new size is known only when the trick is done.

### `equality-proofs` ✅

- **Prerequisites**: `vectors`, `totality`
- **Teaches**: `=` as a type, `Refl`, proofs by computation, proofs by induction, `cong`, `sym` and `trans`, and `rewrite`.
  `about.md` also covers `plusZeroRightNeutral` and `plusSuccRightSucc`, using a proof to change a vector's type, and `believe_me`.
- **Concept Exercise**: *Arbiter's Door* (`arbiters-door`, existing story, from `lean/arbiters-door`): open a door that accepts no claim without a proof.
- **Note**: The proofs are checked by the compiler, so the tests only need to use them.

### `proof-arguments` ✅

- **Prerequisites**: `equality-proofs`, `either`
- **Teaches**: Predicates as types, `LTE`, `NonEmpty` and `Elem`, `auto` implicit arguments, functions that ask for a proof, `So`, and building one with `isLTE` or `choose`.
  `about.md` also covers `Void`, `Not` and `absurd`, and writing a predicate of one's own.
- **Concept Exercise**: *Guardian's Scale* (`guardians-scale`, existing story, from `lean/guardians-scale`): let only loads that are proved light enough cross a bridge.

### `decidable-equality` ✅

- **Prerequisites**: `proof-arguments`, `interfaces`
- **Teaches**: `Dec`, `Yes` and `No`, `DecEq` and `decEq`, using the proof in the `Yes` branch, the difference from `==`, and implementing `DecEq` for a small type.
  `about.md` also covers `isYes`, `with`, and `impossible`.
- **Concept Exercise**: *FaceID 2.0* (`faceid-2`, existing story, from `csharp/faceid-2`): admit only faces that are proved to match.

### `quantities` ✅

- **Prerequisites**: `implicit-arguments`
- **Teaches**: The quantities `0`, `1` and unrestricted, erased arguments, linear arguments used exactly once, linear functions in types, and the errors for using a value too often or not at all.
  `about.md` also covers erasure of implicit arguments, resource protocols, `LPair`, and `Data.Linear`.
- **Concept Exercise**: *Cloakroom* (`cloakroom`, new story): run a cloakroom where no ticket can be lost or used twice.

### `arrays` ✅

- **Prerequisites**: `quantities`, `mutable-references`
- **Teaches**: `IOArray` in short, and `LinArray` from `contrib` in detail: why arrays are linear, `newArray`, `write`, `mread` and `toIArray`, helper functions, and loops.
  `about.md` also covers counting, a sieve, the usual error messages and what they mean, looking at quantities with a hole, and how an array can leak out of `newArray`.
- **Concept Exercise**: None: docs only
- **Note**: Students have found linear arrays hard to learn, so the docs are longer than most (the user, 2026-12-23).

### `interactive-editing` ✅

- **Prerequisites**: `pattern-matching`, `lists`
- **Teaches**: Holes as a way to work, looking at a hole's type and context with `:t`, splitting cases, adding clauses, searching for a definition, and the type, define, refine steps.
- **Concept Exercise**: None: docs only

### `views` ✅

- **Prerequisites**: `decidable-equality`
- **Teaches**: The `with` rule, matching on the result of an expression, views such as `SnocList` and `Data.List.Views`, recursion on a view, and writing a view.
- **Concept Exercise**: None: docs only
