-- Reading an induction proof
-- Uncomment any starter lines for one exercise at a time.

-- Exercise 8.1
-- Prove n + 0 = n for an arbitrary natural number by computation. Which input makes the reduction possible?
-- example (n : Nat) : n + 0 = n := by
-- Write your answer here.

-- Exercise 8.2
-- Restore the proof of zero plus n, naming the predecessor k and the hypothesis previous. Explain the type of previous.
-- example (n : Nat) : 0 + n = n := by
--   induction n with
--   | zero => rfl
-- Write your answer here.

-- Exercise 8.3
-- Prove 1 + n = Nat.succ n by induction on n. Write down the successor case before typing it.
-- example (n : Nat) : 1 + n = Nat.succ n := by
-- Write your answer here.
