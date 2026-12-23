# Instructions

A school elects the president of its students' association, and needs a new system to count the votes.
The votes come in all day long, so each candidate has a counter that changes: a reference to a number, of type `IORef Nat`.

The examples are small programs that use your functions.

## 1. Create a vote counter

Define the function `newVoteCounter`, of type `Nat -> IO (IORef Nat)`.
It takes a number of votes, and gives a new counter that starts with this number.

```idris
create : IO ()
create = do
  mary <- newVoteCounter 3
  votes <- readIORef mary
  printLn votes
```

```idris
:exec create -- => 3
```

## 2. Add some votes

Define the function `addVotes`, of type `IORef Nat -> Nat -> IO ()`.
It takes a counter and a number of votes, and adds the votes to the counter.

```idris
add : IO ()
add = do
  mary <- newVoteCounter 3
  addVotes mary 2
  votes <- readIORef mary
  printLn votes
```

```idris
:exec add -- => 5
```

## 3. Count the ballots

At the end of the day, there is a box of ballots, each with the name of one candidate.

Define the function `countBallots`, of type `String -> IORef Nat -> List String -> IO ()`.
It takes the name of a candidate, the candidate's counter, and the list of ballots.
It adds one vote to the counter for each ballot with this name.

```idris
count : IO ()
count = do
  mary <- newVoteCounter 10
  countBallots "Mary" mary ["Mary", "John", "Mary"]
  votes <- readIORef mary
  printLn votes
```

```idris
:exec count -- => 12
```

## 4. Announce a result

The results are shown on the little message boards of the school.

Define the function `announce`, of type `String -> IORef Nat -> IO String`.
It takes the name of a candidate and the counter, and gives the message, as in `Peter (51)`.
It does not print the message.

```idris
result : IO ()
result = do
  peter <- newVoteCounter 51
  message <- announce "Peter" peter
  putStrLn message
```

```idris
:exec result -- => Peter (51)
```

## 5. Correct a mistake

In a recount, it turns out that some ballots were counted for the wrong candidate.

Define the function `moveVote`, of type `IORef Nat -> IORef Nat -> IO ()`.
It takes the counter that has a vote too many, and the one that the vote belongs to.
It moves one vote from the first to the second.
The first counter always has at least one vote.

Sometimes people get confused, and give you the same counter twice.
Then its number of votes has to stay the same.

```idris
recount : IO ()
recount = do
  mary <- newVoteCounter 10
  john <- newVoteCounter 51
  moveVote mary john
  maryVotes <- readIORef mary
  johnVotes <- readIORef john
  printLn (maryVotes, johnVotes)
```

```idris
:exec recount -- => (9, 52)
```
