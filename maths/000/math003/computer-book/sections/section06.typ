#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:true)[
#h1(new-page:false)[Following both branches]

*Unit 4, Section 3.* A traveller can enter with a pass or a ticket. The information “pass or ticket” suffices to conclude “ticket or pass”. We can explain why even when nobody has told us which document the traveller carries.

#h2[How to prove an alternative]

An inclusive “or” allows both alternatives to hold. To establish the disjunction it suffices to supply evidence for one side. Begin with a situation in which you know exactly which side you can prove.

#code-listing("6.1", title: "Choosing a side of the goal", ```lean
example (P Q : Prop) (hp : P) : P ∨ Q := by
  exact Or.inl hp
example (P Q : Prop) (hp : P) : Q ∨ P := by
  exact Or.inr hp
```)

`Or` is Lean’s name for disjunction. The dot in `Or.inl` is part of a qualified name. The ending `inl` means that we are putting evidence into the left alternative. The ending `inr` selects the right alternative.

Read the *target* before selecting the name. On #code-line("6.1",2) the proof of `P` belongs on the left of `P ∨ Q`. On #code-line("6.1",4) exactly the same evidence belongs on the right of `Q ∨ P`.

#panel([Why there is no projection here])[
  From `P ∧ Q` we could always take the left part. From `P ∨ Q` we cannot always obtain `P`. The original proof might have been made using only `Q`. To use the disjunction we must handle either way it could have been built.
]

#pagebreak(weak:true)
#h2[Opening an alternative]

#code-listing("6.2", title: "Exchanging the alternatives", ```lean
example (P Q : Prop) (h : P ∨ Q) : Q ∨ P := by
  cases h with
  | inl hp => exact Or.inr hp
  | inr hq => exact Or.inl hq
```)

On #code-line("6.2",2), `cases h with` asks Lean to consider each possible construction of `h`. Each vertical bar starts one alternative. The pattern before `=>` names what we receive. The instructions after it say what to do. The two characters `=>` belong to the branch syntax. They do not state a logical implication.

#panel([Branch one])[
  `hp : P` with goal `⊢ Q ∨ P`.

  The input came from the left of the old statement. We have to select the right side of the new one.
]

#panel([Branch two])[
  `hq : Q` with goal `⊢ Q ∨ P`.

  This time we have the first part of the desired alternative. The name `hp` from the other branch is unavailable here.
]

Try deleting the final line. Lean reports that the alternative named `inr` has not been provided. The first branch may be completely correct while the proof as a whole is unfinished. Put the line back. Next try replacing `Or.inl hq` by `Or.inr hq`. The right side needs `P` but the branch gives you `Q`. These errors have different causes and different repairs.

#pagebreak(weak:true)
#h2[A common destination]

Suppose that either a pass or a ticket grants entry. Our conclusion is now entry itself. We shall use a different rule in each branch.

#code-listing("6.3", title: "Two ways to reach the same conclusion", ```lean
example (P Q R : Prop) (p : P → R) (q : Q → R)
    (h : P ∨ Q) : R := by
  cases h with
  | inl hp => exact p hp
  | inr hq => exact q hq
```)

The declaration is long enough to wrap onto a second, indented line. The last `: R` gives the common goal. The branch instructions are applications of functions, exactly as in Session 4. The goal has no `∨`, so neither branch needs to construct a new disjunction.

#h2(numbered:false,outlined:false)[Exercises]

#block(breakable:false)[#prompt(link(<sol6.1>)[6.1])[Given `hq : Q`, prove `P ∨ Q`. State which side determines your choice.]] <task6.1>

#block(breakable:false)[#prompt(link(<sol6.2>)[6.2])[Given `h : P ∨ P`, show `P`. Give the evidence different names in the two branches.]] <task6.2>

#block(breakable:false)[#prompt(link(<sol6.3>)[6.3])[Given `f : P → R` and `h : P ∨ Q`, prove `R ∨ Q`. Decide where the rule is needed.]] <task6.3>

]
