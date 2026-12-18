-- From a written argument to a checked theorem
-- Uncomment any starter lines for one exercise at a time.

-- Exercise 9.1
-- A reader has a pass or a ticket. Either document grants entry. An extra rule says entry grants a seat. From P ∨ T prove S using rules P → E, T → E and E → S. Explain the common intermediate goal.
-- example (P T E S : Prop) (p : P → E) (t : T → E)
--     (seat : E → S) (h : P ∨ T) : S := by
-- Write your answer here.

-- Exercise 9.2
-- Prove that some natural number is both greater than 3 and a witness for doubling to 10. Use refine to make the conditions visible.
-- example : ∃ n : Nat, n > 3 ∧ n + n = 10 := by
-- Write your answer here.

-- Exercise 9.3
-- Name and prove a theorem keepSecondCB that takes P ∧ Q to Q. Print its proof and inspect its axioms. Explain why this does not establish Q without a premise.
-- theorem keepSecondCB (P Q : Prop) : P ∧ Q → Q := by
-- Write your answer here.
