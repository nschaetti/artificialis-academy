-- Solution 9.1
example (P T E S : Prop) (p : P → E) (t : T → E)
    (seat : E → S) (h : P ∨ T) : S := by
  apply seat
  cases h with
  | inl hp => exact p hp
  | inr ht => exact t ht

-- Solution 9.2
example : ∃ n : Nat, n > 3 ∧ n + n = 10 := by
  refine ⟨5, ?_⟩
  decide

-- Solution 9.3
theorem keepSecondCB (P Q : Prop) : P ∧ Q → Q := by
  intro h
  exact h.right
#print keepSecondCB
#print axioms keepSecondCB
