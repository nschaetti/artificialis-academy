#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:true)[
#h1(new-page:false)[From a written argument to a checked theorem]

A request must be signed and dated. A signature is enough to identify the author. Therefore a signed and dated request has an identifiable author. Before typing, underline the evidence you will use and cross out the detail you will not need.

#h2[Naming a result]

Write `S` for signed, `D` for dated and `I` for identifiable. Unlike an anonymous `example`, a `theorem` has a name you can use in later declarations.

#code-listing("9.1", title: "Keeping a theorem for later use", ```lean
theorem identifyCB (S D I : Prop) (rule : S → I) :
    S ∧ D → I := by
  intro request
  exact rule request.left
```)

The statement does not assert that signatures really identify authors. The parameter `rule` is an explicit assumption. If that assumption is unavailable, we cannot apply this theorem to the request.

#code-listing("9.2", title: "Asking Lean what it constructed", ```lean
#check identifyCB
#print identifyCB
#print axioms identifyCB
```)

Run these commands after the definition in the same file. The first reports the type. The second shows the declaration with its proof term. The third reports which axioms it depends on. For this theorem you should see that it does not depend on any axioms.

The parameter `rule` is still required. It is an input bound inside the theorem, so it does not appear as a global axiom. This is an important distinction when reading a successful check.

#pagebreak(weak:true)
#h2[Reading the term behind the tactics]

Look for the word `fun` in the output of Code 9.2. It introduces a function without giving it a separate name. The names before `=>` tell us which inputs the function receives. Its body follows the arrow.

#code-listing("9.3", title: "Writing the function ourselves", ```lean
example (S D I : Prop) (rule : S → I) : S ∧ D → I :=
  fun request => rule request.left
```)

The expected type tells Lean that `request` is evidence for `S ∧ D`. The body selects the signature and applies the rule. This is what the two tactics in Code 9.1 asked Lean to construct. The printer may display the first projection as `request.1` instead of `request.left`.

#panel([Read from the outside in])[
  `request` has type `S ∧ D`.

  `request.left` has type `S`.

  `rule request.left` has type `I`.

  The entire function has type `S ∧ D → I`.
]

#h3[Using the theorem in a new situation]

#code-listing("9.4", title: "Changing the interpretation", ```lean
example (A B C : Prop) (f : A → C) (h : A ∧ B) : C := by
  exact identifyCB A B C f h
```)

Here the three propositions are explicit arguments because we wrote them in round parentheses in Code 9.1. The next input is the rule. The final input supplies the conjunction. The same logical structure can be used with new meanings for the letters.

#pagebreak(weak:true)
#h2[Practical completion check]

Open `Practice/Session09.lean`. Work from the comments and the statements alone. For each argument, write a one-sentence explanation as a comment. Then complete the proof. Move the cursor through it and check the target after each step.

#panel([What counts as complete?])[
  You can identify the givens and the claim, explain the purpose of each line and say what the claim leaves open. The saved file checks without errors, unresolved goals or admitted proofs.

  Run `lake env lean Practice/Session09.lean` in the project terminal. Check also that your declarations are active. Lean can accept a file made entirely of comments.
]

#h2(numbered:false,outlined:false)[Exercises]

#block(breakable:false)[#prompt(link(<sol9.1>)[9.1])[A reader has a pass or a ticket. Either document grants entry. An extra rule says entry grants a seat. From `P ∨ T` prove `S` using rules `P → E`, `T → E` and `E → S`. Explain the common intermediate goal.]] <task9.1>

#block(breakable:false)[#prompt(link(<sol9.2>)[9.2])[Prove that some natural number is both greater than 3 and a witness for doubling to 10. Use `refine` to make the conditions visible.]] <task9.2>

#block(breakable:false)[#prompt(link(<sol9.3>)[9.3])[Name and prove a theorem `keepSecondCB` that takes `P ∧ Q` to `Q`. Print its proof and inspect its axioms. Explain why this does not establish `Q` without a premise.]] <task9.3>

#pagebreak(weak:true)
#h2[A reference for your next proof]

#align(center,table(columns:(40%,60%),align:left,inset:5pt,stroke:0.4pt+rgb("#18654e"),
  [What you see],[What to try],
  [Goal `P → Q`],[`intro hp` to assume the premise.],
  [Goal `∀ n : Nat, …`],[`intro n` to receive an input.],
  [Goal `P ∧ Q`],[`constructor` to expose both tasks.],
  [Evidence `h : P ∧ Q`],[Select `h.left` or `h.right`.],
  [Goal `P ∨ Q`],[Use `Or.inl` or `Or.inr` with evidence.],
  [Evidence `h : P ∨ Q`],[`cases h with` and cover both branches.],
  [Goal `∃ n : Nat, …`],[`refine ⟨5, ?_⟩` if 5 is your candidate.],
  [A rule `f : P → Q`],[`apply f` when the target is `Q`.],
  [An equality],[Try `rfl` if both sides compute to the same expression.],
  [A concrete test],[Try `decide` if Lean can compute a decision.],
  [Goal indexed by `n`],[Consider `induction n with` if the next case uses the previous one.]))

#h3[Further reading]

- #link("https://lean-lang.org/install/")[Install Lean] and #link("https://lean-lang.org/getting-started/")[Install and Prove] cover the editor and project setup.
- #link("https://lean-lang.org/theorem_proving_in_lean4/")[Theorem Proving in Lean 4] develops propositions, tactics and induction.
- #link("https://lean-lang.org/doc/reference/latest/Elaboration-and-Compilation/")[The Lean Language Reference] describes how the elaborator and kernel process a declaration.
- #link("https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/")[Build Tools and Distribution] explains Lake and Elan.

]
