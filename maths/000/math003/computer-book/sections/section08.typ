#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:true)[
#h1(new-page:false)[Reading an induction proof]

*Unit 4, Section 6.* For every natural number $n$, adding zero on the left gives $n$. It may seem strange that such a familiar fact needs a proof. The puzzle becomes interesting when we ask which additions Lean can compute with an unknown input.

#h2[Zero and successor]

A natural number is built from zero and the successor operation. `Nat.succ` takes a number to the next number. For example, `Nat.succ 2` is 3. A natural number is either zero or the successor of a smaller natural number.

#code-listing("8.1", title: "Reading the computation rules", ```lean
#check Nat.succ
#eval Nat.succ 2
example (a : Nat) : a + 0 = a := by
  rfl
example (a n : Nat) : a + Nat.succ n = Nat.succ (a + n) := by
  rfl
```)

Lean’s natural number addition reduces by inspecting its second argument. Adding zero on the right returns the first argument. Adding a successor on the right takes the successor of the smaller sum.

#panel([Compute slowly])[
  `0 + Nat.succ 2` reduces to `Nat.succ (0 + 2)`.

  Continuing through the two remaining successors reaches `0 + 0`. The result is three successors of zero.
]

Now try changing `a + 0` in the first equality to `0 + a`. With an arbitrary `a`, Lean cannot tell whether the second input is zero or a successor. Reflexivity alone no longer suffices. We will use induction to handle both possibilities.

#pagebreak(weak:true)
#h2[What happens to an equality?]

On paper, if two numbers are equal then their successors are equal. The general rule is that applying the same function to equal arguments gives equal outputs. Lean calls this rule `congrArg`.

#code-listing("8.2", title: "Transporting an equality through a function", ```lean
example (a b : Nat) (h : a = b) :
    Nat.succ a = Nat.succ b := by
  exact congrArg Nat.succ h
```)

The expression `congrArg Nat.succ h` has two visible arguments. The first is the function itself. The second is the proof of equality. Lean can infer the inputs `a` and `b` from the type of `h`.

#h3[Practise just the inductive step]

Suppose someone has already given us an equality `0 + n = n`. What does it tell us about the next number?

#code-listing("8.3", title: "The step in isolation", ```lean
example (n : Nat) (ih : 0 + n = n) :
    0 + Nat.succ n = Nat.succ n := by
  exact congrArg Nat.succ ih
```)

The evidence on #code-line("8.3",3) proves the equality
`Nat.succ (0 + n) = Nat.succ n`.

Look back at the second computation rule in Code 8.1. The left side of our target, `0 + Nat.succ n`, reduces to `Nat.succ (0 + n)`. This is how Lean recognises the proof as evidence for the target.

There is still a gap between this example and the full theorem. We assumed the result at `n`. We need a reason to start and a principle that lets the step reach every natural number.

#pagebreak(weak:true)
#h2[Putting the two cases together]

#code-listing("8.4", title: "Adding zero on the left", ```lean
example (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg Nat.succ ih
```)

#code-line("8.4",2) uses the induction principle for natural numbers. Lean obtains the family of claims from the target. In familiar mathematical notation it is $P(n)$ given by $0+n=n$.

#panel([The zero branch])[
  `⊢ 0 + 0 = 0`

  The second input is zero. The computation rule finishes the proof by reflexivity. No earlier case is needed.
]

#panel([The successor branch])[
  `n : Nat`

  `ih : 0 + n = n`

  `⊢ 0 + Nat.succ n = Nat.succ n`

  The name `n` in the pattern denotes the predecessor in this branch. The editor may show its successor as `n + 1`. The hypothesis proves exactly the preceding case.
]

#code-line("8.4",4) is the isolated step from Code 8.3. Remove the expression after `=>` temporarily and inspect the available evidence. Then restore it. Replacing `induction` with `cases` would split the number into zero and successor, but would provide no induction hypothesis.

In words, zero plus zero is zero. Assuming zero plus $n$ is $n$, taking successors gives the next case. Induction establishes the equality for every natural number.

#pagebreak(weak:true)
#h2[Reading the rules behind a proof]

The proof above is short enough to memorise. A better test is to see whether you can recognise the same structure with different names or a different operation.

#code-listing("8.5", title: "Looking up the underlying rules", ```lean
#check congrArg
#check Nat.rec
#check Nat.zero_add
```)

The output of `#check Nat.rec` may show braces, a universe level and a parameter called `motive`. Read only three parts on your first pass. Look for the starting value, a rule taking one case to its successor, and the natural number to which the rule is applied. The *motive* describes what we want to establish at each number.

The library already contains `Nat.zero_add`. The purpose of the longer proof was to discover how the inductive step works. In a later argument you can use a checked result by name, just as you cite an earlier theorem on paper.

#h2(numbered:false,outlined:false)[Exercises]

#block(breakable:false)[#prompt(link(<sol8.1>)[8.1])[Prove `n + 0 = n` for an arbitrary natural number by computation. Which input makes the reduction possible?]] <task8.1>

#block(breakable:false)[#prompt(link(<sol8.2>)[8.2])[Restore the proof of zero plus `n`, naming the predecessor `k` and the hypothesis `previous`. Explain the type of `previous`.]] <task8.2>

#block(breakable:false)[#prompt(link(<sol8.3>)[8.3])[Prove `1 + n = Nat.succ n` by induction on `n`. Write down the successor case before typing it.]] <task8.3>

]
