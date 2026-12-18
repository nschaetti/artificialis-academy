#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:false)[
#h1(numbered:false,new-page:false)[Worked solutions]

Compare the goal and the evidence first. Different names and different valid proofs are possible. Select a solution number to return to its question.

#h2(numbered:false)[1   Installing Lean and checking a first file]

#block(breakable:false)[
#solution(link(<task1.1>)[1.1])[Before the instruction you should see the equality after the turnstile. Its two sides compute to 7.]
#code-listing("S1.1", title: "Solution 1.1", ```lean
example : 3 + 4 = 7 := by
  rfl
```)
] <sol1.1>

#block(breakable:false)[
#solution(link(<task1.2>)[1.2])[The empty block lacks evidence. The placeholder admits it. This final instruction supplies the evidence by computation.]
#code-listing("S1.2", title: "Solution 1.2", ```lean
example : 5 + 1 = 6 := by
  rfl
```)
] <sol1.2>

#pagebreak(weak:true)
#h2(numbered:false)[2   Reading Lean as a language]

#block(breakable:false)[
#solution(link(<task2.1>)[2.1])[Expect a natural number type, the value 9 and a proposition type. The last command still asks only for a type.]
#code-listing("S2.1", title: "Solution 2.1", ```lean
#check (4 + 5 : Nat)
#eval 4 + 5
#check (4 + 5 = 9)
```)
] <sol2.1>

#block(breakable:false)[
#solution(link(<task2.2>)[2.2])[Both commands use the same definition. The second asks for evidence that the output equals 9.]
#code-listing("S2.2", title: "Solution 2.2", ```lean
def addTwoCB (n : Nat) : Nat := n + 2
#eval addTwoCB 7
example : addTwoCB 7 = 9 := by
  rfl
```)
] <sol2.2>

#block(breakable:false)[
#solution(link(<task2.3>)[2.3])[The first declaration supplies reflexivity at the value 12. The second leaves construction of the term to the tactic.]
#code-listing("S2.3", title: "Solution 2.3", ```lean
example : 12 = 12 := Eq.refl 12
example : 12 = 12 := by
  rfl
```)
] <sol2.3>

#pagebreak(weak:true)
#h2(numbered:false)[3   Reading a goal]

#block(breakable:false)[
#solution(link(<task3.1>)[3.1])[The target becomes `Q`. The second projection provides exactly that proof.]
#code-listing("S3.1", title: "Solution 3.1", ```lean
example (P Q : Prop) : P ∧ Q → Q := by
  intro pair
  exact pair.right
```)
] <sol3.1>

#block(breakable:false)[
#solution(link(<task3.2>)[3.2])[The required pair begins with evidence for `Q`, so we select the right component first.]
#code-listing("S3.2", title: "Solution 3.2", ```lean
example (P Q : Prop) : P ∧ Q → Q ∧ P := by
  intro h
  exact ⟨h.right, h.left⟩
```)
] <sol3.2>

#block(breakable:false)[
#solution(link(<task3.3>)[3.3])[The right projection has type `Q ∧ R`. Its left projection has type `Q`.]
#code-listing("S3.3", title: "Solution 3.3", ```lean
example (P Q R : Prop) (h : P ∧ (Q ∧ R)) : Q := by
  exact h.right.left
```)
] <sol3.3>

#pagebreak(weak:true)
#h2(numbered:false)[4   Repairing an argument]

#block(breakable:false)[
#solution(link(<task4.1>)[4.1])[The whole conjunction is not the requested input. Select its second proof before applying the rule.]
#code-listing("S4.1", title: "Solution 4.1", ```lean
example (P Q R : Prop) (f : Q → R) (h : P ∧ Q) : R := by
  exact f h.right
```)
] <sol4.1>

#block(breakable:false)[
#solution(link(<task4.2>)[4.2])[Store the proof of `Q`. Use it once directly and once as the input to `g`.]
#code-listing("S4.2", title: "Solution 4.2", ```lean
example (P Q R : Prop) (f : P → Q) (g : Q → R) :
    P → Q ∧ R := by
  intro hp
  have hq : Q := f hp
  exact ⟨hq, g hq⟩
```)
] <sol4.2>

#block(breakable:false)[
#solution(link(<task4.3>)[4.3])[To obtain `P` use the given rule with conclusion `P`. The remaining goal `Q` follows from the evidence for `R`.]
#code-listing("S4.3", title: "Solution 4.3", ```lean
example (P Q R : Prop) (back : Q → P) (step : R → Q) :
    R → P := by
  intro hr
  apply back
  exact step hr
```)
] <sol4.3>

#pagebreak(weak:true)
#h2(numbered:false)[5   Checking a finite claim]

#block(breakable:false)[
#solution(link(<task5.1>)[5.1])[The remainder is zero and 6 exceeds 3. Both parts are true.]
#code-listing("S5.1", title: "Solution 5.1", ```lean
example : 6 % 2 = 0 ∧ 6 > 3 := by
  decide
```)
] <sol5.1>

#block(breakable:false)[
#solution(link(<task5.2>)[5.2])[The test for evenness is unchanged. The second test is now the true inequality `2 ≤ 3`. This establishes a different proposition.]
#code-listing("S5.2", title: "Solution 5.2", ```lean
example : 2 % 2 = 0 ∧ 2 ≤ 3 := by
  decide
```)
] <sol5.2>

#block(breakable:false)[
#solution(link(<task5.3>)[5.3])[The first declaration lacks an upper bound. The second establishes precisely the violation of the missing bound.]
#code-listing("S5.3", title: "Solution 5.3", ```lean
example : 8 % 2 = 0 ∧ 8 > 3 := by
  decide
example : 8 > 6 := by
  decide
```)
] <sol5.3>

#pagebreak(weak:true)
#h2(numbered:false)[6   Following both branches]

#block(breakable:false)[
#solution(link(<task6.1>)[6.1])[The proof available is for the right alternative of the target. The other proposition can be arbitrary.]
#code-listing("S6.1", title: "Solution 6.1", ```lean
example (P Q : Prop) (hq : Q) : P ∨ Q := by
  exact Or.inr hq
```)
] <sol6.1>

#block(breakable:false)[
#solution(link(<task6.2>)[6.2])[In either branch the received evidence already has the goal type. There is no disjunction to construct in the conclusion.]
#code-listing("S6.2", title: "Solution 6.2", ```lean
example (P : Prop) (h : P ∨ P) : P := by
  cases h with
  | inl a => exact a
  | inr b => exact b
```)
] <sol6.2>

#block(breakable:false)[
#solution(link(<task6.3>)[6.3])[In the first branch apply the rule before selecting the left side. The second branch already supplies the right side.]
#code-listing("S6.3", title: "Solution 6.3", ```lean
example (P Q R : Prop) (f : P → R) (h : P ∨ Q) :
    R ∨ Q := by
  cases h with
  | inl hp => exact Or.inl (f hp)
  | inr hq => exact Or.inr hq
```)
] <sol6.3>

#pagebreak(weak:true)
#h2(numbered:false)[7   Supplying a witness]

#block(breakable:false)[
#solution(link(<task7.1>)[7.1])[Choose 7. Substitution leaves `7 + 7 = 14`, which is true by computation.]
#code-listing("S7.1", title: "Solution 7.1", ```lean
example : ∃ n : Nat, n + n = 14 := by
  exact ⟨7, rfl⟩
```)
] <sol7.1>

#block(breakable:false)[
#solution(link(<task7.2>)[7.2])[After choosing 8 the remaining task is `8 + 3 = 11`. The question mark creates an obligation which the next line discharges.]
#code-listing("S7.2", title: "Solution 7.2", ```lean
example : ∃ n : Nat, n + 3 = 11 := by
  refine ⟨8, ?_⟩
  rfl
```)
] <sol7.2>

#block(breakable:false)[
#solution(link(<task7.3>)[7.3])[We receive `n` and choose the witness afterwards. The final equality has the same expression on both sides.]
#code-listing("S7.3", title: "Solution 7.3", ```lean
example : ∀ n : Nat, ∃ m : Nat, m = n + 2 := by
  intro n
  exact ⟨n + 2, rfl⟩
```)
] <sol7.3>

#pagebreak(weak:true)
#h2(numbered:false)[8   Reading an induction proof]

#block(breakable:false)[
#solution(link(<task8.1>)[8.1])[Zero is in the second position, so the first rule of addition applies immediately.]
#code-listing("S8.1", title: "Solution 8.1", ```lean
example (n : Nat) : n + 0 = n := by
  rfl
```)
] <sol8.1>

#block(breakable:false)[
#solution(link(<task8.2>)[8.2])[The hypothesis states `0 + k = k`. Applying the successor to both sides proves the required equality for the next number.]
#code-listing("S8.2", title: "Solution 8.2", ```lean
example (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ k previous => exact congrArg Nat.succ previous
```)
] <sol8.2>

#block(breakable:false)[
#solution(link(<task8.3>)[8.3])[At zero both sides reduce to 1. The hypothesis says `1 + k = Nat.succ k`. Its successor gives the target after reducing addition on the left.]
#code-listing("S8.3", title: "Solution 8.3", ```lean
example (n : Nat) : 1 + n = Nat.succ n := by
  induction n with
  | zero => rfl
  | succ k ih => exact congrArg Nat.succ ih
```)
] <sol8.3>

#pagebreak(weak:true)
#h2(numbered:false)[9   From a written argument to a checked theorem]

#block(breakable:false)[
#solution(link(<task9.1>)[9.1])[Use the seating rule backwards. Both branches must now establish entry. Each branch uses exactly the rule for the document received.]
#code-listing("S9.1", title: "Solution 9.1", ```lean
example (P T E S : Prop) (p : P → E) (t : T → E)
    (seat : E → S) (h : P ∨ T) : S := by
  apply seat
  cases h with
  | inl hp => exact p hp
  | inr ht => exact t ht
```)
] <sol9.1>

#block(breakable:false)[
#solution(link(<task9.2>)[9.2])[Select 5. The remaining conjunction has two concrete tests. A single decision procedure can check them together.]
#code-listing("S9.2", title: "Solution 9.2", ```lean
example : ∃ n : Nat, n > 3 ∧ n + n = 10 := by
  refine ⟨5, ?_⟩
  decide
```)
] <sol9.2>

#block(breakable:false)[
#solution(link(<task9.3>)[9.3])[The term projects the second proof from the supplied pair. The theorem has no global axiom dependencies, but applying it still requires the conjunction.]
#code-listing("S9.3", title: "Solution 9.3", ```lean
theorem keepSecondCB (P Q : Prop) : P ∧ Q → Q := by
  intro h
  exact h.right
#print keepSecondCB
#print axioms keepSecondCB
```)
] <sol9.3>

]
