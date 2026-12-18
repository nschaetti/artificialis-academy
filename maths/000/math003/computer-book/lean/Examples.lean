-- Code 1.1  Checking a small equality
example : 2 + 3 = 5 := by
  rfl

-- Code 2.1  Three questions for Lean
#check (2 + 3 : Nat)
#eval 2 + 3
#check (2 + 3 = 5)

-- Code 2.2  A well-formed false statement
#check (2 + 3 = 6)

-- Code 2.3  Defining a function and using it
def twiceCB (n : Nat) : Nat := n + n
#check twiceCB
#eval twiceCB 4
example : twiceCB 4 = 8 := by
  rfl

-- Code 2.4  One equality, two ways to give evidence
example : 8 = 8 := Eq.refl 8
example : 8 = 8 := by
  rfl

-- Code 3.1  Returning the assumption
example (P : Prop) : P → P := by
  intro h
  exact h

-- Code 3.2  Keeping the first part
example (P Q : Prop) : P ∧ Q → P := by
  intro h
  exact h.left

-- Code 3.3  Building a pair of proofs
example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  exact ⟨hp, hq⟩

-- Code 3.4  Splitting the same task
example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  constructor
  · exact hp
  · exact hq

-- Code 4.1  Applying a rule
example (P Q : Prop) (f : P → Q) (hp : P) : Q := by
  exact f hp

-- Code 4.2  Saving an intermediate fact
example (P Q R : Prop) (f : P → Q) (g : Q → R) : P → R := by
  intro hp
  have hq : Q := f hp
  exact g hq

-- Code 4.3  Reducing a goal to a premise
example (P Q R : Prop) (f : P → Q) (g : Q → R) : P → R := by
  intro hp
  apply g
  apply f
  exact hp

-- Code 4.4  Two assumptions in succession
example (P Q : Prop) : P → Q → P ∧ Q := by
  intro hp
  intro hq
  exact ⟨hp, hq⟩

-- Code 5.1  Checking one outcome
example : 4 % 2 = 0 ∧ 4 > 3 := by
  decide

-- Code 5.2  Seeing the two computations separately
#eval 4 % 2
#eval decide (4 > 3)
#eval decide (2 > 3)

-- Code 5.3  Including the sample space
example : (1 ≤ 4 ∧ 4 ≤ 6) ∧ (4 % 2 = 0 ∧ 4 > 3) := by
  decide

-- Code 6.1  Choosing a side of the goal
example (P Q : Prop) (hp : P) : P ∨ Q := by
  exact Or.inl hp
example (P Q : Prop) (hp : P) : Q ∨ P := by
  exact Or.inr hp

-- Code 6.2  Exchanging the alternatives
example (P Q : Prop) (h : P ∨ Q) : Q ∨ P := by
  cases h with
  | inl hp => exact Or.inr hp
  | inr hq => exact Or.inl hq

-- Code 6.3  Two ways to reach the same conclusion
example (P Q R : Prop) (p : P → R) (q : Q → R)
    (h : P ∨ Q) : R := by
  cases h with
  | inl hp => exact p hp
  | inr hq => exact q hq

-- Code 7.1  A natural number and its certificate
example : ∃ n : Nat, n + n = 10 := by
  exact ⟨5, rfl⟩

-- Code 7.2  Choosing first and proving afterwards
example : ∃ n : Nat, n + n = 10 := by
  refine ⟨5, ?_⟩
  rfl

-- Code 7.3  Using the input to build the witness
example : ∀ n : Nat, ∃ m : Nat, m = n + n := by
  intro n
  exact ⟨n + n, rfl⟩

-- Code 7.4  Opening an existential hypothesis
example (h : ∃ n : Nat, n + n = 10) :
    ∃ m : Nat, m + m = 10 := by
  cases h with
  | intro k hk => exact ⟨k, hk⟩

-- Code 8.1  Reading the computation rules
#check Nat.succ
#eval Nat.succ 2
example (a : Nat) : a + 0 = a := by
  rfl
example (a n : Nat) : a + Nat.succ n = Nat.succ (a + n) := by
  rfl

-- Code 8.2  Transporting an equality through a function
example (a b : Nat) (h : a = b) :
    Nat.succ a = Nat.succ b := by
  exact congrArg Nat.succ h

-- Code 8.3  The step in isolation
example (n : Nat) (ih : 0 + n = n) :
    0 + Nat.succ n = Nat.succ n := by
  exact congrArg Nat.succ ih

-- Code 8.4  Adding zero on the left
example (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg Nat.succ ih

-- Code 8.5  Looking up the underlying rules
#check congrArg
#check Nat.rec
#check Nat.zero_add

-- Code 9.1  Keeping a theorem for later use
theorem identifyCB (S D I : Prop) (rule : S → I) :
    S ∧ D → I := by
  intro request
  exact rule request.left

-- Code 9.2  Asking Lean what it constructed
#check identifyCB
#print identifyCB
#print axioms identifyCB

-- Code 9.3  Writing the function ourselves
example (S D I : Prop) (rule : S → I) : S ∧ D → I :=
  fun request => rule request.left

-- Code 9.4  Changing the interpretation
example (A B C : Prop) (f : A → C) (h : A ∧ B) : C := by
  exact identifyCB A B C f h
