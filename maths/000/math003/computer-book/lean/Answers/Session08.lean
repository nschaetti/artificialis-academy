-- Solution 8.1
example (n : Nat) : n + 0 = n := by
  rfl

-- Solution 8.2
example (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ k previous => exact congrArg Nat.succ previous

-- Solution 8.3
example (n : Nat) : 1 + n = Nat.succ n := by
  induction n with
  | zero => rfl
  | succ k ih => exact congrArg Nat.succ ih
