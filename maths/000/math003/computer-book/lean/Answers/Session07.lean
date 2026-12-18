-- Solution 7.1
example : ∃ n : Nat, n + n = 14 := by
  exact ⟨7, rfl⟩

-- Solution 7.2
example : ∃ n : Nat, n + 3 = 11 := by
  refine ⟨8, ?_⟩
  rfl

-- Solution 7.3
example : ∀ n : Nat, ∃ m : Nat, m = n + 2 := by
  intro n
  exact ⟨n + 2, rfl⟩
