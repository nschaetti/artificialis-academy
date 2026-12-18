#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:true)[
#h1(new-page:false)[Repairing an argument]

*Unit 2, Section 6.* Every approved request gets a ticket. Every ticket grants access. Therefore an approved request grants access. The ticket is the missing intermediate fact.

#h2[Using an implication]

Let `P` mean approval, `Q` possession of a ticket and `R` access. A proof of `P → Q` can be used as a function. Give it a proof of `P` and you obtain a proof of `Q`.

#code-listing("4.1", title: "Applying a rule", ```lean
example (P Q : Prop) (f : P → Q) (hp : P) : Q := by
  exact f hp
```)

Read `f hp` as “apply the rule `f` to the evidence `hp`”. The space here performs function application, just as in `twiceCB 4`. Lean compares the input type expected by `f` with the type of `hp`.

#code-listing("4.2", title: "Saving an intermediate fact", ```lean
example (P Q R : Prop) (f : P → Q) (g : Q → R) : P → R := by
  intro hp
  have hq : Q := f hp
  exact g hq
```)

On #code-line("4.2",2) the target becomes `R`. On #code-line("4.2",3), `have` adds a local fact. To the left of `:=` we give a name and the type we expect. To its right we give the proof. The target remains `R`, but now `hq : Q` is available.

On #code-line("4.2",4), `g` takes the ticket and returns access. Try replacing the last two lines with `exact g (f hp)`. Parentheses make the whole result of the first application the input to the second.

#pagebreak(weak:true)
#h2[Reading a mismatch]

In a copy of Code 4.2, replace `f hp` by `g hp`. Which symbol should the editor underline? It may highlight a larger expression than you expect. Look for `Application type mismatch`. Read the lines after `has type` and `is expected to have type`.

#panel([Diagnosing the application])[
  *Offered.* `hp : P`

  *Required by the rule.* `g` takes a proof of `Q`.

  *Repair.* Use `f hp` to produce the required input. Then apply `g`.
]

Now try a different direction. Given only `hq : Q` and `f : P → Q`, could you get `P` by writing `f hq`? It fails because the input type is wrong. More importantly, an unapproved visitor might already have a ticket. Set `P` false and `Q` true. Both assumptions then hold but the proposed conclusion fails.

An unsuccessful tactic establishes only that this attempt failed. In the first experiment we repaired a valid argument. In the second we found a counterexample to the proposed inference.

#h3[Working backwards instead]

#code-listing("4.3", title: "Reducing a goal to a premise", ```lean
example (P Q R : Prop) (f : P → Q) (g : Q → R) : P → R := by
  intro hp
  apply g
  apply f
  exact hp
```)

`apply g` compares the conclusion of `g` with the target `R`. It leaves `Q` as a new obligation. Next `apply f` asks for `P`. We already have that proof. Moving backwards through goals has used both implications in their valid direction.

#pagebreak(weak:true)
#h2[Practice with implications]

When reading a chain of arrows, group from the right. For instance `P → Q → R` means `P → (Q → R)`. The first input is a proof of `P`. The result still expects a proof of `Q`.

#code-listing("4.4", title: "Two assumptions in succession", ```lean
example (P Q : Prop) : P → Q → P ∧ Q := by
  intro hp
  intro hq
  exact ⟨hp, hq⟩
```)

Stop just after the first `intro`. At this point `hp` is available and the goal is `Q → P ∧ Q`. After the next introduction the goal is a conjunction. This is why a third `intro` would be the wrong tool.

#h2(numbered:false,outlined:false)[Exercises]

#block(breakable:false)[#prompt(link(<sol4.1>)[4.1])[Given `f : Q → R` and `h : P ∧ Q`, prove `R`. Explain why `f h` fails.]] <task4.1>

#block(breakable:false)[#prompt(link(<sol4.2>)[4.2])[With `f : P → Q` and `g : Q → R` prove `P → Q ∧ R`. Use `have` so that the same proof can be used twice.]] <task4.2>

#block(breakable:false)[#prompt(link(<sol4.3>)[4.3])[A reversed rule is unsafe. Supply a separate rule `back : Q → P` and prove `R → P` given `step : R → Q`. Work backwards.]] <task4.3>

]
