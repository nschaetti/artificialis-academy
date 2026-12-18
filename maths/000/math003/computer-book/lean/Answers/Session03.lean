-- Solution 3.1
example (P Q : Prop) : P ∧ Q → Q := by
  intro pair
  exact pair.right

-- Solution 3.2
example (P Q : Prop) : P ∧ Q → Q ∧ P := by
  intro h
  exact ⟨h.right, h.left⟩

-- Solution 3.3
example (P Q R : Prop) (h : P ∧ (Q ∧ R)) : Q := by
  exact h.right.left
