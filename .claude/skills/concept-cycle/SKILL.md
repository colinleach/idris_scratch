---
name: concept-cycle
description: Do the next concept in the Idris syllabus end to end without stopping between steps - write the concept's docs, review them as a learner, apply every finding, run the checks, commit and push. Use when asked to do the next concept or concepts, run the cycle, or do a concept end to end. Writes a concept exercise only when the user asks for exercises.
---

# Concept cycle

This skill chains the existing skills, so that the user is out of the loop until the end.
It does not replace them: each step follows its own skill, and each skill can still be used on its own.

On this track the docs of every concept come first, and the exercises later (the user's decision, 2026-12-23).
So by default a cycle writes **docs only**.
When the user asks for exercises, a cycle takes a concept whose docs exist, and writes its exercise.

## Before starting

1. Run `git status`.
   Leave alone any changes that are not yours.
2. Find the concept to do.
   If the user named one, use it.
   Otherwise take the first entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` that has no ✅, or, for exercises, the first ✅ entry whose exercise is not in `config.json`.
3. Read the entry.
   If something in it is undecided, choose the option that fits the roadmap's design principles, record the choice in the roadmap or `STATUS.md`, and go on; stop only for a choice that would be hard to reverse.

## The docs

1. Follow `add-concept <concept>`, including its checks.
2. Follow `review-concept-docs <concept>`, apply every finding, and repeat the checks they affect.
3. Mark the concept ✅ in the roadmap, and run the `flowchart` skill.

Closely related concepts can go through these steps together.

## The exercise, only when the user asks for exercises

1. Follow `add-concept-exercise <concept> <exercise>`.
   If the exercise needs something that the docs do not teach, change the docs.
2. Follow `review-concept-exercise <exercise>`, and apply every finding.
3. After changing `introduction.md`, run `bin/configlet generate -e <exercise> -u -y`.

## Finish

1. Look at `git status` and `git diff`, and stage only this cycle's files, by name.
2. Commit, with a message such as "Add the lists concept", and push to `origin main`, never with force.
   Do this only if every check passed.
   If the push is rejected, stop and tell the user.
3. Go straight on to the next concept if the user asked for more than one.
4. At the end, write one report: the concepts written, the decisions taken without asking and how to reverse them, each check with its result, and anything that could not be checked.

## When to stop early

Stop, report what has been done so far, and ask the user, if a check still fails after fixing, or the work needs something that the repository cannot settle.
