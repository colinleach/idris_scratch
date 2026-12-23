# Brief: student-perspective review of the Exercism Idris syllabus

The Idris track has a concept syllabus: concepts, and concept exercises that teach them.
Your job is a thorough review of part of it, as a student would experience it.

You are given:

- `{{OUT}}/snapshot/`: a copy of the material, with `concepts/<concept>/`, `exercises/concept/<exercise>/` and `config.json`.
  Read everything there, and give file paths relative to it.
- your batch name, and the concepts in your batch.

## Strict rules

1. **Change nothing except in your own directory**, `{{OUT}}/<your batch name>/`.
   Do not edit the snapshot or the repository it came from, `{{REPO}}`, and run no git command that changes anything.
2. **Stay naive.**
   Do not read design notes, the roadmap or `DECISIONS`-style files, the repository's skills, `prompt.md`, the git history, or pull requests.
   They describe the authors' intentions; the review is about what the material itself communicates.
   The structure reviewer also works in the repository, as its own instructions say.
3. **Do not look at an exercise's exemplar, the reference solution, until you have attempted the exercise.**
   Students do not see it, so it is not in the snapshot.
   The tool hands it over when you ask, once you have run an attempt; do not look for it anywhere else, such as in the repository, or in the exercises of other tracks.
   You may read the tests, as a student can.
4. Start no other agents.

## The learner you are playing

- Comfortable in a mainstream language (Python, JavaScript or Java), but new to Idris and to typed functional programming.
- Type signatures that must be written, application without parentheses or commas, no assignment or loops, holes, definitions by several equations, `Nat` beside `Integer`, `Maybe` in place of null, `let` and `where`, records, currying, interfaces, implicit arguments, `do` notation, types that mention values, proofs and quantities are all new until a concept teaches them.
- They do not know Haskell.
- When working on a concept, they know **only** the Idris taught by the concepts in its row of the table below.
  They do not know concepts that come later, or that sit on other branches.
- They read the concept's `introduction.md` and the exercise's `instructions.md`, can open `hints.md` when stuck, fill in the stub, and may read `about.md` afterwards as a fuller reference.

## What the learner knows

{{CHAINS}}

## Workflow, for each concept in your batch, in order

1. Make sure you know what the learner knows: read `concepts/<concept>/introduction.md` for each concept in its row that you have not read.
2. Read the concept's `introduction.md` from start to finish, as a first-time learner.
3. Read the exercise's `.docs/instructions.md`, the stub `src/<Pascal>.idr` (the exercise's slug in `PascalCase`), and the tests in `test/src/Main.idr`.
4. **Attempt the exercise**, using only what the learner knows.
   Copy the stub to your directory, fill in the functions there, and run the tests:

   ```sh
   {{TOOL}} run {{OUT}} <your batch name> <exercise> {{OUT}}/<your batch name>/<Pascal>.idr
   ```

   Read `.docs/hints.md` as a stuck student would.
   The tool runs the track's real test runner, in Docker, and prints what the website would show: one status, and one message for the whole run.
   `error` means that something does not compile, and `fail` that a test failed or that the program reached a hole.
   A hole that is reached stops the program, so only the results of the tests before it are shown.
   A run that takes too long is stopped, and gives `timeout`: look for a recursion that does not end.
   To try something out, you may also use the local compiler, in your directory: `idris2 -p contrib --no-banner --no-color FILE.idr`, with expressions on standard input.
   Note where you got stuck, what you had to guess, what was ambiguous, and which tests or compiler messages surprised you.
   The tool counts your runs; report the number, and what each failed run was about.
5. Now get the exemplar, and compare it with your attempt:

   ```sh
   {{TOOL}} exemplar {{OUT}} <your batch name> <exercise>
   ```

   Read `.meta/config.json` too.
6. Read `about.md`, as a learner who has just finished the exercise, then the concept's `links.json` and `.meta/config.json`.
7. Check the code examples, which are marked `idris`: `-- => ` shows a result, and `-- Error: ` a part of the compiler's message.
   This compiles and runs all of them, and changes nothing:

   ```sh
   cd {{REPO}} && bin/check-concept-docs {{OUT}}/snapshot/concepts/<concept>/{introduction,about}.md
   cd {{REPO}} && bin/check-concept-exercise <exercise>
   ```

   The second one checks the examples in the instructions, against the repository itself.
   Look by eye at blocks marked `text`, which no script checks.
   For a claim made in prose about what Idris does, test that claim with the local compiler rather than trusting it.

For a concept with no exercise, do only the steps about its docs, and say which concepts they assume and where the concept would fit.

## What to look for

**Concept docs**

- *Hard to understand*: explanations that are abrupt, ambiguous or too brief; examples whose result is not obvious or is not shown; something the exercise needs that the introduction lacks, or describes in words but never shows as code; detail that belongs in `about.md` instead.
- *Not yet taught*: functions, syntax, types, terms or kinds of value (strings, characters, lists, tuples, `Maybe`, operator sections, lambdas and `$` are common slips) that are not in the learner's row; something taught only in an `about.md`; a function used without the `import` that it needs; something true of Idris 1 but not of Idris 2; unstated assumptions, such as no conversion between number types, `-` that does not work on `Nat`, `[1, 2]` belonging to several types, or how application binds; a style convention presented as a rule of the language.
- *Hard to read*: long sentences with several clauses, unclear pronouns, jargon without context, contractions.
- *Too much at once* for one concept and one exercise.
- *Wrong*: any claim or example that is not true.
  Check each comparison with other languages separately for every language it names.
- *Promises*, such as "a later concept": is it named, and do its docs really cover the thing promised?

**Exercise**

- Instructions: each task names the function, and gives its type, arguments and edge cases, with an example.
- Hints: they help a stuck student, without giving a line that can be copied into the solution.
- Stub: it declares everything the tests use, gives none of the solution away, and compiles, so that a student can do the tasks one at a time.
- Tests: they cover every task, every example in the instructions, and sensible edge cases; a correct but different solution passes; each name tells a student what failed.
- Exemplar: idiomatic Idris, using only the concept and the learner's row, and a style worth copying.
- Fit: the exercise makes the student practise the concept, and cannot be solved by copying the examples of the introduction; the story makes sense, and the difficulty suits this point in the syllabus.

## Report

Your final message is the report; it is all that survives.
For each concept in your batch:

```markdown
### <concept> / <exercise>

- **Verdict**: ready, minor fixes or needs work, with a reason in one line.
- **Student experience**: 3 to 6 sentences on your attempt: what was clear, where you got stuck, what you guessed, and how many runs it took.
- **Checks**: what you ran, and the result.
- **Findings**: each tagged **Must Fix**, **Suggestion** or **Nit**, with `file:line`, a quote where useful, what is wrong, and a concrete fix.
```

- **Must Fix**: something wrong, a failing check, or something that stops the learner.
- **Suggestion**: a clear improvement for the learner.
- **Nit**: minor wording, style or Markdown.

End with a **Batch summary**: problems that several concepts share, and how the concepts fit together, including anything that relies on another branch.

Be concrete, and do not pad.
If something is fine, say so in one line; do not invent problems.
If a check could not run, say so, and never report it as passed.
