#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:true)[
#h1(new-page:false)[Reading Lean as a language]

A student writes “two plus three” and another writes “two plus three equals five”. Only the second student has made a claim. Lean lets us ask what kind of expression we have before we try to prove anything.

#h2[Values, types and propositions]

#code-listing("2.1", title: "Three questions for Lean", ```lean
#check (2 + 3 : Nat)
#eval 2 + 3
#check (2 + 3 = 5)
```)

Place the cursor on one command at a time. The symbol `#` is part of the command. Parentheses group an expression. The spaces in these examples make the grouping easier to see.

#code-line("2.1",1) asks for a *type*. The annotation `: Nat` says to read the calculation as a natural number. `Nat` includes zero. The answer ends in `: Nat`.

#code-line("2.1",2) asks for the *value* of a calculation. The result is 5. The command `#eval` runs the computation.

#code-line("2.1",3) asks about an equality. Its type is `Prop`, the type of propositions. A proposition is something for which we can request a proof.

#code-listing("2.2", title: "A well-formed false statement", ```lean
#check (2 + 3 = 6)
```)

This also has type `Prop`. The command accepts it because it makes sense to compare the two numbers. You have discovered why `#check` on a statement alone cannot establish its truth.

#panel([Predict before typing])[
  What will `#check (7 : Nat)` tell you? What about `#check (7 = 7)`? One expression denotes a number. The other asks whether two numbers are equal.
]

#pagebreak(weak:true)
#h2[Names, arguments and definitions]

To double a natural number, add it to itself. We can give this operation a name and then use it with different inputs.

#code-listing("2.3", title: "Defining a function and using it", ```lean
def twiceCB (n : Nat) : Nat := n + n
#check twiceCB
#eval twiceCB 4
example : twiceCB 4 = 8 := by
  rfl
```)

#code-line("2.3",1) starts with `def`, which introduces a definition. We chose the name `twiceCB`. Lean distinguishes upper and lower case. The parentheses in `(n : Nat)` introduce an input named `n` and specify its type. The next `: Nat` specifies the output type.

Read `:=` as “is defined here by”. Its right side gives the body of the definition. Compare the single `=` in the example. That symbol forms an equality someone could prove or disprove.

#code-line("2.3",2) shows `twiceCB (n : Nat) : Nat`, a function of type `Nat → Nat`. Read this as “takes a natural number and returns a natural number”. On #code-line("2.3",3), a space applies the function to 4. The output is 8.

#code-line("2.3",4) asks for a proof of a particular equality. Lean can unfold `twiceCB 4` to `4 + 4`, then reduce that to 8. This is why `rfl` works.

#h3[Try changing the parentheses]

Compare `#eval twiceCB 4 + 1` with `#eval twiceCB (4 + 1)`. Function application groups more tightly than addition. The first gives 9 and the second gives 10. Use the original file or copy the definition too. A definition in one file is not automatically available in another.

#pagebreak(weak:true)
#h2[How does Lean check a proof?]

A proposition plays the role of a type. A *proof term* is an expression of that type. A *tactic* is an instruction that helps construct a proof term. Here are two presentations of the same argument.

#code-listing("2.4", title: "One equality, two ways to give evidence", ```lean
example : 8 = 8 := Eq.refl 8
example : 8 = 8 := by
  rfl
```)

`Eq.refl` is the reflexivity proof. Given a value, it proves that the value equals itself. The first line supplies the term directly. In the second declaration `by` switches to tactics. The tactic `rfl` can close an equality when both sides are the same after the reductions Lean uses to compare expressions. This is called *definitional equality*.

#panel([From a line of text to a checked proof])[
  *Parsing.* Lean groups characters into meaningful pieces. A missing closing parenthesis can stop the process here.

  *Elaboration.* Lean works out details such as the type of a numeral from its surroundings. In a tactic proof, it builds a term from the instructions and tracks the remaining goals.

  *Kernel checking.* A small checker called the kernel verifies the resulting term against the stated type. It can check a proof built by a tactic without repeating the tactic’s search.
]

The kernel checks the formal statement under the assumptions used. It has no access to what you intended to say. A proof of `8 = 8` makes no claim about every natural number.

#h2(numbered:false,outlined:false)[Exercises]

#block(breakable:false)[#prompt(link(<sol2.1>)[2.1])[Ask Lean for the type of a sum, its value and the type of the claim that it equals 9. Use 4 and 5.]] <task2.1>

#block(breakable:false)[#prompt(link(<sol2.2>)[2.2])[Define a function named `addTwoCB` on natural numbers. Evaluate it at 7 and prove the resulting equality.]] <task2.2>

#block(breakable:false)[#prompt(link(<sol2.3>)[2.3])[Give a direct proof term for `12 = 12`, then prove it again with a tactic.]] <task2.3>

]
