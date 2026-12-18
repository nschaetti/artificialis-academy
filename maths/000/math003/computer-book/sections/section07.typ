#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:true)[
#h1(new-page:false)[Supplying a witness]

*Unit 4, Section 5.* Is there a natural number whose double is ten? Five works because five plus five is ten. The answer contains an object and a justification.

#h2[Reading the quantifier]

#code-listing("7.1", title: "A natural number and its certificate", ```lean
example : ∃ n : Nat, n + n = 10 := by
  exact ⟨5, rfl⟩
```)

Read the first line from left to right. The first colon introduces the statement of the example. The symbol `∃` introduces an existence claim. The next colon tells us that the candidate `n` must be a natural number. The comma separates this declaration from the condition that the candidate must satisfy.

The name `n` belongs to the statement after the quantifier. We cannot simply assume a suitable number is available. We must provide one.

#panel([Substitution is the key step])[
  *Before choosing.* Find `n : Nat` and prove `n + n = 10`.

  *After choosing 5.* The outstanding proof has type `5 + 5 = 10`.

  *After computation.* Both sides reduce to 10. Reflexivity closes the goal.
]

The brackets look like the pair in Code 3.3. There we supplied two proofs. Here the first component is a number. Its value changes the type required for the second component. Lean gets this interpretation from the target.

#pagebreak(weak:true)
#h2[Making the second goal visible]

#code-listing("7.2", title: "Choosing first and proving afterwards", ```lean
example : ∃ n : Nat, n + n = 10 := by
  refine ⟨5, ?_⟩
  rfl
```)

`refine` supplies part of the evidence. The characters `?_` mark a piece still to be constructed. Lean turns that space into a goal. Move the cursor just after the closing bracket on #code-line("7.2",2). You should see `⊢ 5 + 5 = 10`.

Replace 5 by 4. The new goal is `4 + 4 = 10`. The last instruction fails because computation gives 8 on the left. This failure rules out 4 as the witness. Five still works, so the existence claim survives.

#h3[An input supplied by the reader]

For every natural number there is a natural number equal to its double. The witness may depend on the input.

#code-listing("7.3", title: "Using the input to build the witness", ```lean
example : ∀ n : Nat, ∃ m : Nat, m = n + n := by
  intro n
  exact ⟨n + n, rfl⟩
```)

The symbol `∀` means “for every”. On #code-line("7.3",2), `intro n` brings an arbitrary number into the context. Compare this with `intro hp` in Session 3. With a universal goal we receive a value. With an implication we receive evidence for a premise.

The witness is `n + n`. The remaining equality is `n + n = n + n`. Even with `n` unknown, both sides are identical.

#pagebreak(weak:true)
#h2[Using evidence of existence]

Sometimes someone else has already established existence. You can use their evidence without knowing the particular number they chose.

#code-listing("7.4", title: "Opening an existential hypothesis", ```lean
example (h : ∃ n : Nat, n + n = 10) :
    ∃ m : Nat, m + m = 10 := by
  cases h with
  | intro k hk => exact ⟨k, hk⟩
```)

This intentionally simple result changes only the bound name. The pattern `intro k hk` names the two parts of the supplied evidence. In this branch `k : Nat` and `hk : k + k = 10`. The word `intro` here names the way existential evidence was built. It occurs after a branch bar, unlike the tactic at the start of a proof line.

#panel([A limit of the result])[
  Existence alone leaves uniqueness open. For example, the natural numbers 2 and 3 both satisfy the condition “greater than 1”. A proof giving 2 as its witness does not exclude 3. The doubling problem requires a separate argument for uniqueness.
]

#h2(numbered:false,outlined:false)[Exercises]

#block(breakable:false)[#prompt(link(<sol7.1>)[7.1])[Find a natural number whose double is 14. Supply the witness and proof in one line.]] <task7.1>

#block(breakable:false)[#prompt(link(<sol7.2>)[7.2])[Show there is a natural number whose sum with 3 is 11. Use `refine` and record the new goal before finishing.]] <task7.2>

#block(breakable:false)[#prompt(link(<sol7.3>)[7.3])[Prove that every natural number `n` has a natural number equal to `n + 2`. Who chooses each number?]] <task7.3>

]
