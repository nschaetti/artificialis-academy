#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:true)[
#h1(new-page:false)[Reading a goal]

*Unit 1, Section 5.* You have evidence that a parcel is sealed and labelled. To establish that it is sealed, use the first part of the evidence. Whether the parcel is really sealed is a separate question. Here we are learning what follows from the given information.

#h2[Typing mathematical symbols]

In a Lean file, type a backslash followed by a short name, then press Space to finish the abbreviation. Hover over a symbol in the editor to discover input suggestions. Try these in a comment first. You may also copy the symbol itself. In a Lean file the Command Palette command `Lean 4: Show All Abbreviations` opens a longer list.

#align(center,table(columns:3,align:left,inset:6pt,stroke:0.4pt+rgb("#18654e"),
  [Type],[Symbol],[Read aloud],
  [`\to`],[`→`],[implies, or maps to],
  [`\and`],[`∧`],[and],
  [`\or`],[`∨`],[or],
  [`\exists`],[`∃`],[there exists],
  [`\forall`],[`∀`],[for every],
  [`\langle` and `\rangle`],[`⟨ ⟩`],[opening and closing brackets]))

Start with just one proposition. If you are given evidence of `P`, can you supply evidence of `P`?

#code-listing("3.1", title: "Returning the assumption", ```lean
example (P : Prop) : P → P := by
  intro h
  exact h
```)

`(P : Prop)` introduces an arbitrary proposition. This says what kind of object `P` is. It does not assume `P` is true. The arrow between two propositions is implication. To prove this implication, suppose its premise holds and establish its conclusion.

The tactic `intro h` names the assumed evidence `h`. You choose the name. The tactic `exact h` gives that evidence to Lean to finish the current goal.

#pagebreak(weak:true)
#h2[Following the cursor]

#code-listing("3.2", title: "Keeping the first part", ```lean
example (P Q : Prop) : P ∧ Q → P := by
  intro h
  exact h.left
```)

Read `(P Q : Prop)` as two declarations with the same type. The space between `P` and `Q` here separates names. Read the target as `(P ∧ Q) → P`. The conjunction groups more tightly than the arrow.

#panel([Before line 2])[
  `P Q : Prop`

  `⊢ P ∧ Q → P`

  The lines above the turnstile form the *local context*. Here they contain two proposition names. We have no proof of either proposition.
]

#panel([After line 2])[
  `P Q : Prop`

  `h : P ∧ Q`

  `⊢ P`

  Introducing the premise moved it into the context as a named hypothesis. The conclusion is now the entire goal.
]

On #code-line("3.2",3), the dot selects part of a structured object. `h.left` has type `P` and `h.right` has type `Q`. Only the first matches this goal in general.

#h3[An experiment with names]

Rename `h` in the second line to `parcel`. The last line still refers to the old name. Repair it by writing `exact parcel.left`. A name lives in the scope where it was introduced. It is unavailable in the next independent example.

#pagebreak(weak:true)
#h2[Building a conjunction]

Now suppose you have two separate pieces of evidence and want to combine them. A proof of “sealed and labelled” must contain both parts in the order requested.

#code-listing("3.3", title: "Building a pair of proofs", ```lean
example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  exact ⟨hp, hq⟩
```)

The parameters `hp` and `hq` are already in the context. There is no implication to introduce. The goal tells Lean what the brackets must build. The comma separates the two proofs.

#code-listing("3.4", title: "Splitting the same task", ```lean
example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  constructor
  · exact hp
  · exact hq
```)

#code-line("3.4",2) replaces the conjunction with two goals. The centred dot `·` focuses on one goal at a time. Type `\cdot` followed by Space. Keep both dots aligned. After the first bullet the second goal remains. Both listings give the same evidence.

#panel([Before the exercises])[
  Open `Practice/Session03.lean`. Lines starting with `--` are inactive. Remove the leading `-- ` from a starter declaration and its indented lines, keeping the spaces that follow. Complete one declaration before moving on.
]

#h2(numbered:false,outlined:false)[Exercises]

#block(breakable:false)[#prompt(link(<sol3.1>)[3.1])[Adapt Code 3.2 to prove `P ∧ Q → Q`. Name your assumption `pair`. Describe the goal after `intro`.]] <task3.1>

#block(breakable:false)[#prompt(link(<sol3.2>)[3.2])[Prove `P ∧ Q → Q ∧ P`. Explain the order of the two components.]] <task3.2>

#block(breakable:false)[#prompt(link(<sol3.3>)[3.3])[From `h : P ∧ (Q ∧ R)` obtain `Q`. Identify the intermediate type.]] <task3.3>

]
