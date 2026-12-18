-- Solution 6.1
example (P Q : Prop) (hq : Q) : P ∨ Q := by
  exact Or.inr hq

-- Solution 6.2
example (P : Prop) (h : P ∨ P) : P := by
  cases h with
  | inl a => exact a
  | inr b => exact b

-- Solution 6.3
example (P Q R : Prop) (f : P → R) (h : P ∨ Q) :
    R ∨ Q := by
  cases h with
  | inl hp => exact Or.inl (f hp)
  | inr hq => exact Or.inr hq
