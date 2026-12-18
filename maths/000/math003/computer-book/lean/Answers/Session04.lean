-- Solution 4.1
example (P Q R : Prop) (f : Q → R) (h : P ∧ Q) : R := by
  exact f h.right

-- Solution 4.2
example (P Q R : Prop) (f : P → Q) (g : Q → R) :
    P → Q ∧ R := by
  intro hp
  have hq : Q := f hp
  exact ⟨hq, g hq⟩

-- Solution 4.3
example (P Q R : Prop) (back : Q → P) (step : R → Q) :
    R → P := by
  intro hr
  apply back
  exact step hr
