#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:true)[
#h1(new-page:false)[Checking a finite claim]

*Unit 3, Section 3.* On a six-sided die, the event “even and greater than three” contains 4 and 6. The outcome 2 passes the first test and fails the second.

#h2[Reading an arithmetic condition]

#code-listing("5.1", title: "Checking one outcome", ```lean
example : 4 % 2 = 0 ∧ 4 > 3 := by
  decide
```)

The operator `%` returns the remainder after division. Here `4 % 2` is 0. The symbol `>` compares two numbers. The whole statement groups as `(4 % 2 = 0) ∧ (4 > 3)`.

The tactic `decide` uses a decision procedure available for the proposition. Lean knows how to decide equality and order on concrete natural numbers, and how to combine decisions for a conjunction. If the computation gives positive evidence, the tactic can close the goal.

#code-listing("5.2", title: "Seeing the two computations separately", ```lean
#eval 4 % 2
#eval decide (4 > 3)
#eval decide (2 > 3)
```)

Expect `0`, `true` and `false`. Compare the two appearances of `decide`. After `#eval` it is a function that returns a Boolean value. In the proof block, it is a tactic used to establish the proposition. A Boolean is data with two possible values. A proposition is a type of evidence.

#panel([A deliberate failure])[
  Replace both occurrences of 4 in Code 5.1 by 2. Look for the words “proved that the proposition” and “is false”. Inspect its two parts separately. Restore the working proof after the experiment.
]

#pagebreak(weak:true)
#h2[What exactly was checked?]

Suppose a friend replaces 4 with 8. Lean will accept the arithmetic. Would you add 8 to the list of favourable die outcomes?

#code-listing("5.3", title: "Including the sample space", ```lean
example : (1 ≤ 4 ∧ 4 ≤ 6) ∧ (4 % 2 = 0 ∧ 4 > 3) := by
  decide
```)

The symbol `≤` means “less than or equal to”. Type `\le` then Space. Grouping the bounds makes the left component express membership of the sample space. The right component expresses the event.

#h3[From one observation to a mathematical claim]

On paper, enumerate the six faces. The even ones are 2, 4 and 6. Removing those at most 3 leaves 4 and 6. The probability is therefore $2/6=1/3$ *if* the faces are equally likely.

Code 5.3 establishes the claim at 4. It says nothing about the physical die, the probabilities of the faces or whether our list is exhaustive. A successful check has exactly the scope of the proposition that was submitted.

#h2(numbered:false,outlined:false)[Exercises]

#block(breakable:false)[#prompt(link(<sol5.1>)[5.1])[Check the original event at 6. Change both numerals representing the outcome. Which tests succeed?]] <task5.1>

#block(breakable:false)[#prompt(link(<sol5.2>)[5.2])[At 2 the original claim fails. Prove that 2 is even and at most 3. Keep a record of which comparison changed.]] <task5.2>

#block(breakable:false)[#prompt(link(<sol5.3>)[5.3])[Give two checked statements showing that 8 passes the event tests but exceeds the largest face. Why is it unsafe to infer a die outcome from the first alone?]] <task5.3>

]
