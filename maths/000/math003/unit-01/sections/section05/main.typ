#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Implication and Logical Equivalence]

  The teacher chooses a card and tells you that its value is positive and even. Can you conclude that the value is positive? Now suppose she tells you only that the value is positive. Can you conclude that it is even?

  #chart(8,[*Card*],[$a$],[$b$],[$c$],[$d$],[$e$],[$f$],[$g$],
    [*Value*],[2],[2],[2],[$-2$],[2],[$-2$],[3])

  #h2[Conditional statements]

  The first conclusion follows immediately. For the second, imagine that the teacher chose $g$. Its value is positive but odd. One card settles the question.

  #definition("Implication")[
    The conditional statement $P → Q$ reads “if $P$, then $Q$”. We call $P$ the *hypothesis* and $Q$ the *conclusion*. The implication is false precisely when $P$ is true and $Q$ is false.
  ]

  Think of an implication as ruling out one combination. To challenge the rule “if the value is positive, then it is even”, look for a positive value that fails the evenness test. Such a case is called a *counterexample*.

  #block(breakable: false)[
    #example("5.1", title: "Choosing a useful card", solution: [
      Card $a$ passes both tests. Card $d$ has value $-2$, so it passes the hypothesis and fails the conclusion. This refutes the claim. Card $g$ has odd value, so it cannot be a counterexample.
    ])[A student claims that if a card has an even value, then its value is positive. Which of $a$, $d$ and $g$ refutes the claim?]
  ]

  #block(breakable: false)[
    #activity([5.1])[On these seven cards test “if the value is negative, then it is even”. Identify the hypothesis and conclusion. Give a new card that would break the rule.]
  ]

  #pagebreak(weak:true)
  #h3[When the hypothesis is false]

  Imagine an inspector checking a library rule. “If a book is on loan, then its borrower is recorded.” Which records should the inspector flag? A book on the shelf might have a borrower recorded from an earlier loan, or its record might be blank. Neither case breaks this particular rule.

  #chart(4,[$P$ (on loan)],[$Q$ (recorded)],[$P → Q$],[$¬P ∨ Q$],
    [T],[T],[T],[T],
    [T],[F],[F],[F],
    [F],[T],[T],[T],
    [F],[F],[T],[T])

  Read the last two rows separately. Both make the conditional true, yet $Q$ changes value. A false hypothesis therefore tells us nothing about the truth of the conclusion. The last column gives another way to read the rule. Either the book is not on loan or its borrower is recorded, possibly both.

  #block(breakable: false)[
    #example("5.2", title: "No cases to inspect", solution: [
      No card shows zero. Every card therefore falls in one of the last two rows. The rule holds *vacuously*, meaning there are no cases satisfying its hypothesis. The rule alone gives no value for $a$.
    ])[On the seven cards, is “if the value is zero, then the label is $a$” true for every card? Does this tell us the value on $a$?]
  ]

  #block(breakable: false)[
    #activity([5.2])[Replace the conclusion of the zero rule by “the label is $b$”. Does the revised rule hold? Add a card $h$ showing zero and test both rules again.]
  ]

  #panel([Implication and cause])[
    If a whole number ends in 0 in decimal notation, it is even. Writing the number in decimal does not cause it to be even. The units digit lets us recognise a property that the number already has.
  ]

  #pagebreak(weak:true)
  #h3[Proof check in Lean 4 — Reading a first proof]

  Return to the first question. Write $P$ for “the value is positive” and $Q$ for “the value is even”. The argument has the form
  $ (P ∧ Q) → P. $
  We can forget the cards entirely. Whatever the two statements mean, evidence for both already contains evidence for the first.

  #block(breakable: false)[
    #example("5.3", title: "From an assumption to a goal", solution: [
      Assume that $P ∧ Q$ holds. By the meaning of “and”, we have both $P$ and $Q$. Take the first of these. This gives $P$, as required.
    ])[How can we prove $(P ∧ Q) → P$ without checking four rows?]
  ]

  Lean is a proof assistant. It checks that our proof establishes the stated result. Here is the argument from Example 5.3 in Lean 4.

  #code-listing("5.1", title: "Extracting the first part of a conjunction", ```lean
  example (P Q : Prop) : P ∧ Q → P := by
    intro h
    exact h.left
  ```)

  #code-line("5.1", 1) states the result. The keyword `example` introduces an unnamed result, and `P` and `Q` have type `Prop`, the type of propositions. Read the formula before `:= by` as $(P ∧ Q) → P$.

  #code-line("5.1", 2) assumes the hypothesis and names its proof `h`. Our goal is now $P$.

  #code-line("5.1", 3) supplies `h.left`, the first part of the proof of $P ∧ Q$. Lean checks that it proves exactly $P$.

  #chart(3,[*Stage*],[*Evidence available*],[*Goal*],
    [At the start],[None yet],[$(P ∧ Q) → P$],
    [After #raw("intro h")],[$h : P ∧ Q$],[$P$],
    [After #raw("exact h.left")],[$h : P ∧ Q$],[No goals left])

  Installation and hands-on practice are covered in the Computer Book.

  #block(breakable: false)[
    #activity([5.3])[On paper, explain why knowing both claims also establishes the second. Give a card showing why knowing the second alone need not establish the first.]
  ]

  #pagebreak(weak:true)
  #h2[Necessary and sufficient conditions]

  Suppose an integer is divisible by 6. You can conclude that it is even, since $6k=2(3k)$ for every integer $k$. Now start with an even number. Can you conclude that it is divisible by 6? The number 8 should make you hesitate.

  #definition("Two readings of one arrow")[
    When $P → Q$ holds, $P$ is *sufficient* for $Q$ and $Q$ is *necessary* for $P$. Having $P$ guarantees $Q$. Without $Q$ we cannot have $P$.
  ]

  In our example, divisibility by 6 is sufficient for evenness. Evenness is necessary for divisibility by 6. Both sentences describe the same direction.

  #chart(2,[*Words*],[*Symbols*],
    [$Q$ if $P$],[$P → Q$],
    [$P$ only if $Q$],[$P → Q$],
    [$P$ if $Q$],[$Q → P$])

  #block(breakable: false)[
    #example("5.4", title: "Where does “only” point?", solution: [
      “Only if” makes divisibility by 6 necessary. The even number 8 refutes this. Remove “only” to get “an integer is even if it is divisible by 6”, which follows from $6k=2(3k)$.
    ])[A student writes “an integer is even only if it is divisible by 6”. Test the sentence and repair it by changing just one word or removing one word.]
  ]

  #block(breakable: false)[
    #activity([5.4])[Let $x$ be real. Is $x=3$ necessary, sufficient, both or neither for $x^2=9$? What changes if $x$ must be non-negative?]
  ]

  #pagebreak(weak:true)
  #h3[Reading conditions as sets]

  Let $A$ collect the objects that satisfy $P$ and $B$ those that satisfy $Q$. Saying that $P(x) → Q(x)$ holds throughout the domain means exactly that $A ⊆ B$. A counterexample would be a point of $A without B$.

  Consider quadrilaterals in the Euclidean plane. A rectangle has four right angles. A square has four right angles and four equal sides. Under these definitions every square is a rectangle.

  #align(center,block(width:110mm,height:39mm,stroke:ink+0.7pt,radius:4pt,{
    place(top+left,dx:4mm,dy:2mm,[Rectangles])
    place(top+left,dx:5mm,dy:10mm,block(width:47mm,height:25mm,fill:pale,stroke:ink+0.6pt,radius:3pt,align(center+horizon,[Squares #linebreak() $2 times 2$])))
    place(top+left,dx:61mm,dy:12mm,block(width:43mm,align(center,[A $2 times 3$ rectangle #linebreak() with unequal #linebreak() adjacent sides])))
  }))

  #block(breakable: false)[
    #example("5.5", title: "Testing the reverse inclusion", solution: [
      It is necessary. The $2 times 3$ rectangle shows it is insufficient. Equal adjacent side lengths suffice for a rectangle, since opposite sides already have equal lengths. This makes all four sides equal.
    ])[Is being a rectangle necessary or sufficient for being a square? What extra condition on a rectangle would guarantee a square?]
  ]

  #block(breakable: false)[
    #activity([5.5])[For a quadrilateral, classify “has four equal sides” as a condition for being a square. Then classify “has four equal sides and one right angle” within the class of parallelograms.]
  ]

  #pagebreak(weak:true)
  #h2[Converse, inverse and contrapositive]

  Start with “if a number is divisible by 6, then it is even”. We can exchange the two parts, negate both parts, or do both. Which changes preserve the force of the original statement?

  #chart(3,[*Form*],[*Formula*],[*For an integer $n$*],
    [Original],[$P → Q$],[If $6 ∣ n$, then $n$ is even.],
    [Converse],[$Q → P$],[If $n$ is even, then $6 ∣ n$.],
    [Inverse],[$¬P → ¬Q$],[If $6 ∤ n$, then $n$ is odd.],
    [Contrapositive],[$¬Q → ¬P$],[If $n$ is odd, then $6 ∤ n$.])

  Here $6 ∣ n$ means that 6 divides $n$ and $6 ∤ n$ means that it does not. The inverse in this table is a logical statement. It has a different meaning from the inverse of a function.

  #block(breakable: false)[
    #example("5.6", title: "One number, two failures", solution: [
      For 8, $P$ is false and $Q$ is true. The original and contrapositive have false hypotheses, so both are true for this input. The converse says that 8 is divisible by 6 and the inverse says that 8 is odd, given their respective true hypotheses. Both general claims fail.
    ])[Use $n=8$ to test all four forms. Which general claims can you rule out?]
  ]

  #block(breakable: false)[
    #activity([5.6])[For real $x$, write the converse, inverse and contrapositive of “if $x>2$, then $x^2>4$”. Find one input refuting two of these forms.]
  ]

  #panel([Negating the whole implication])[
    The inverse is easy to confuse with a denial of the original rule. To deny $P → Q$ we must assert $P ∧ ¬Q$. That describes its single failing row.
  ]

  #pagebreak(weak:true)
  #h3[Why the contrapositive works]

  The original conditional fails when $P$ is true and $Q$ is false. Its contrapositive fails when $¬Q$ is true and $¬P$ is false. These describe exactly the same situation. Compare the columns below.

  #chart(6,[$P$],[$Q$],[$P → Q$],[$¬Q → ¬P$],[$Q → P$],[$¬P → ¬Q$],
    [T],[T],[T],[T],[T],[T],
    [T],[F],[F],[F],[T],[T],
    [F],[T],[T],[T],[F],[F],
    [F],[F],[T],[T],[T],[T])

  The two columns on the right also match. In fact, the inverse is the contrapositive of the converse. When a direct argument seems awkward, see whether starting with the negation of the conclusion gives something easier to use.

  #block(breakable: false)[
    #example("5.7", title: "Working with an even number", solution: [
      The contrapositive says that if the integer is even, its square is even. Write $n=2k$ with $k$ an integer. Then $n^2=4k^2=2(2k^2)$, which is even. This proves the contrapositive and hence the original claim.
    ])[Show that if the square of an integer is odd, the integer itself is odd.]
  ]

  #block(breakable: false)[
    #activity([5.7])[Use the contrapositive to show that if the sum of two integers is odd, at least one of them is odd. What is the negation of “at least one is odd”?]
  ]

  The activity uses a small but important step. “At least one is odd” allows both to be odd. Its negation has to exclude oddness for each number. We will return to this pattern in Section 5.5.

  #pagebreak(weak:true)
  #h2[Logical equivalence]

  A visitor wants a test that selects exactly the cards showing 2. The rule “the value is positive” accepts all four of them, but it also accepts $g$. A complete test needs two guarantees. It must accept every correct card and reject every incorrect one.

  #definition("Biconditional and logical equivalence")[
    The *biconditional* $P ↔ Q$ reads “$P$ if and only if $Q$”, often shortened to “$P$ iff $Q$”. It means $(P → Q) ∧ (Q → P)$.

    Two formulas are *logically equivalent*, written $F ≡ G$ here, when their truth values agree under every assignment. Then $F ↔ G$ is true in every row.
  ]

  #chart(5,[$P$],[$Q$],[$P → Q$],[$Q → P$],[$P ↔ Q$],
    [T],[T],[T],[T],[T],
    [T],[F],[F],[T],[F],
    [F],[T],[T],[F],[F],
    [F],[F],[T],[T],[T])

  #block(breakable: false)[
    #example("5.8", title: "Agreement on the desk", solution: [
      Every 2 is positive and even. Conversely, of the available values $-2,2,3$, only 2 is positive and even. Both directions hold on the desk. The value 4 breaks the reverse direction on the integers.
    ])[On our seven cards, is the value 2 if and only if it is positive and even? Would this work for arbitrary integers?]
  ]

  #block(breakable: false)[
    #activity([5.8])[On the same cards, compare “the value is negative” with “the value is $-2$”. Give both directions and decide which survives if we admit any integer.]
  ]

  Agreement on a particular collection depends on that collection. The agreement of $P → Q$ with $¬Q → ¬P$ depends only on logical form.

  #pagebreak(weak:true)
  #h3[Which algebraic steps can we reverse?]

  Equations in the same variable are equivalent on a domain if they have the same solution set there. In a calculation we use a two-way arrow when neither step loses solutions nor introduces new ones.

  #block(breakable: false)[
    #example("5.9", title: "A root that appeared on squaring", solution: [
      The square root is non-negative, so any solution must have $x>=0$. On the domain $x>=-2$, keeping this sign condition makes squaring reversible.
    $ sqrt(x+2)=x quad ↔ quad (x>=0) ∧ (x+2=x^2) $
    Factoring gives $(x-2)(x+1)=0$. Of the candidates 2 and $-1$, only 2 passes the sign test. Indeed $sqrt(2+2)=2$, whereas $sqrt(-1+2)=1!= -1$.
    ])[Solve $sqrt(x+2)=x$ over the reals. Which part of the original equation must we remember when we square it?]
  ]

  On the domain $x>=-2$ where the square root is defined, squaring alone gives a one-way implication. The sign test restores the reverse direction. To see why, take square roots of $x+2=x^2$. The right side becomes $abs(x)$, which equals $x$ exactly when $x>=0$.

  #block(breakable: false)[
    #activity([5.9])[A student replaces $x(x-3)=0$ by $x-3=0$. Which implication holds over the reals? Give a counterexample to the other direction and repair the calculation.]
  ]

  #panel([Two questions for each step])[
    Does every old solution still work? Does every new solution work in the original equation? Squaring can introduce an unwanted candidate. Dividing by an expression that might vanish can discard a genuine solution.
  ]

  #pagebreak(weak:true)
  #h2[Laws of elementary logic]

  A search form asks for records that are public and either recent or reviewed. A second form offers two searches, one for public recent records and one for public reviewed records. If we combine the results, will we retrieve exactly the same records?

  #definition("Reordering and regrouping")[
    The *commutative laws* allow us to swap the inputs.
    $ P ∧ Q ≡ Q ∧ P quad P ∨ Q ≡ Q ∨ P $
    The *associative laws* allow us to move brackets when the connective stays the same.
    $ (P ∧ Q) ∧ R ≡ P ∧ (Q ∧ R) $
    $ (P ∨ Q) ∨ R ≡ P ∨ (Q ∨ R) $
  ]

  In a chain of ANDs every condition must pass, whatever the order. In a chain of ORs one success anywhere suffices. With mixed connectives, the brackets matter. The two *distributive laws* tell us how to expand a grouped condition.
  $ P ∧ (Q ∨ R) ≡ (P ∧ Q) ∨ (P ∧ R) $
  $ P ∨ (Q ∧ R) ≡ (P ∨ Q) ∧ (P ∨ R) $

  #block(breakable: false)[
    #example("5.10", title: "The missing test", solution: [
      A private reviewed record passes this expression because $R$ is true. It fails the first form. The correct expansion repeats $P$ in both branches, giving $(P ∧ Q) ∨ (P ∧ R)$. Either branch now requires public access.
    ])[Write $P$ for public, $Q$ for recent and $R$ for reviewed. Would $(P ∧ Q) ∨ R$ implement the first form?]
  ]

  #block(breakable: false)[
    #activity([5.10])[Use the laws to rewrite $(R ∧ Q) ∨ P$ as a conjunction of two disjunctions with $P$ first in each. Explain why both clauses must hold when $P$ is false.]
  ]

  #pagebreak(weak:true)
  #h3[De Morgan's laws]

  A reviewer rejects a record unless it is both public and recent. Does a rejected record have to fail both tests? One failure is enough. On the other hand, to fail a test that accepts either qualification, a record must fail both.

  #definition("Moving a negation through brackets")[
    De Morgan's laws interchange AND and OR as each part is negated.
    $ ¬(P ∧ Q) ≡ ¬P ∨ ¬Q $
    $ ¬(P ∨ Q) ≡ ¬P ∧ ¬Q $
    In classical logic, double negation gives $¬(¬P) ≡ P$.
  ]

  #block(breakable: false)[
    #example("5.11", title: "Outside a closed interval", solution: [
      Write $P$ for $-2<=x$ and $Q$ for $x<=5$. Failing the conjunction means $x< -2$ or $x>5$. The last two columns below agree even in the last row, which cannot occur for these particular inequalities.
    ])[Negate the condition $-2<=x<=5$ for real $x$. Check the result against a truth table.]
  ]

  #chart(5,[$P$],[$Q$],[$P ∧ Q$],[$¬(P ∧ Q)$],[$¬P ∨ ¬Q$],
    [T],[T],[T],[F],[F],
    [T],[F],[F],[T],[T],
    [F],[T],[F],[T],[T],
    [F],[F],[F],[T],[T])

  #block(breakable: false)[
    #activity([5.11])[Simplify $¬(¬P ∨ (Q ∧ R))$ until each remaining negation applies to a single letter. Interpret your result for the search form.]
  ]

  You have already used these laws for sets. A point outside $A ∪ B$ lies outside both sets. A point outside $A ∩ B$ lies outside at least one. The two statements above apply the same reasoning to truth values.

  #pagebreak(weak:true)
  #h3[Always true, always false or sometimes true?]

  A correct deduction should survive every choice of truth values. Consider “$P$ holds and $P$ implies $Q$, so $Q$ holds”. How can a truth table check the whole argument?

  #definition("Tautology and contradiction")[
    A *tautology* is true in every row. A *contradiction* is false in every row. A formula with both true and false rows is *contingent*.
  ]

  For instance, $P ∨ ¬P$ is a tautology and $P ∧ ¬P$ is a contradiction. The formula $P → Q$ is contingent. To check a deduction, put all the assumptions together on the left of an implication and the proposed conclusion on the right.

  #block(breakable: false)[
    #example("5.12", title: "Checking a deduction", solution: [
      Let $H$ stand for $P ∧ (P → Q)$. The table shows that the only row with $H$ true also has $Q$ true. In every other row $H$ is false. Thus $H → Q$ is true in all four rows.
    ])[Is $(P ∧ (P → Q)) → Q$ a tautology?]
  ]

  #chart(5,[$P$],[$Q$],[$P → Q$],[$H$],[$H → Q$],
    [T],[T],[T],[T],[T],
    [T],[F],[F],[F],[T],
    [F],[T],[T],[F],[T],
    [F],[F],[T],[F],[T])

  #block(breakable: false)[
    #activity([5.12])[A student starts from $Q$ and $P → Q$ and concludes $P$. Test $(Q ∧ (P → Q)) → P$. Find a failing row and illustrate it with divisibility by 6 and evenness.]
  ]

  The first proof in Lean established $(P ∧ Q) → P$. A truth table can also check this formula. The proof took a shorter route by identifying which part of the assumption supplied the goal.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  *Follow the arrow.* In $P → Q$, the condition $P$ is sufficient for $Q$ and $Q$ is necessary for $P$. A counterexample must satisfy $P$ and fail $Q$. For predicates on a common domain, look for an input in the first truth set but outside the second.

  #chart(2,[*These formulas agree*],[*Reason*],
    [$P → Q$ and $¬P ∨ Q$],[Both fail only at TF.],
    [$P → Q$ and $¬Q → ¬P$],[Same counterexamples.],
    [$Q → P$ and $¬P → ¬Q$],[Both fail only at FT.])

  *Check both directions.* The biconditional $P ↔ Q$ requires both $P → Q$ and $Q → P$. For equations, check that the solution sets coincide on the chosen domain. Test any value excluded by a division and check candidates introduced by squaring.

  *Keep track of brackets.* Commutativity swaps inputs. Associativity regroups repeated ANDs or repeated ORs. Distribution expands a mixed expression. De Morgan's laws move a negation inside brackets, changing AND to OR or OR to AND.

  *Read the final column.* All T means a tautology, all F a contradiction. Two formulas are logically equivalent if their final columns agree on every row. Equivalently, their biconditional is a tautology.

  *Read a proof.* To establish an implication, assume its hypothesis and show its conclusion. In our Lean example the assumption supplied two pieces of evidence. The first one settled the goal.

  #panel([Looking ahead])[
    Compare “every card has an even value” with “some card has an even value”. One odd card settles the first claim. Does it settle the second? In Section 6 we will use quantifiers to say precisely how many cases a statement covers.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 5]

  Justify your answers. Give a counterexample whenever you reject a general claim.

  #block(breakable: false)[
    #prompt([5.1])[For the seven cards, test “if the value is odd, then it is positive” and its converse. Would the original claim hold for all integers?]
  ]

  #block(breakable: false)[
    #prompt([5.2])[A rule says “if a file is archived, then it is read-only”. List the four possible pairs of statuses. Which violates the rule? Can a read-only file be unarchived?]
  ]

  #block(breakable: false)[
    #prompt([5.3])[For integers, classify divisibility by 4 as a condition for divisibility by 6. Test necessity and sufficiency separately.]
  ]

  #block(breakable: false)[
    #prompt([5.4])[Write “$x$ is positive only if $x^2$ is positive” as an implication for real $x$. Test it and its converse.]
  ]

  #block(breakable: false)[
    #prompt([5.5])[For real $x$ write the converse, inverse and contrapositive of “if $x<1$, then $x<3$”. Which are true throughout $RR$?]
  ]

  #block(breakable: false)[
    #prompt([5.6])[Use the contrapositive to prove that if a product of two integers is odd, both factors are odd.]
  ]

  #block(breakable: false)[
    #prompt([5.7])[Show in both directions that $x^2=4$ if and only if $abs(x)=2$ for real $x$.]
  ]

  #block(breakable: false)[
    #prompt([5.8])[Solve $sqrt(x+6)=x$ and explain why squaring without a sign condition changes the solution set.]
  ]

  #block(breakable: false)[
    #prompt([5.9])[Negate “if $x$ is positive, then $x<5$”. Find the truth set of the negation over the reals.]
  ]

  #block(breakable: false)[
    #prompt([5.10])[Simplify $¬((P ∨ ¬Q) ∧ R)$ so that negations apply only to letters.]
  ]

  #block(breakable: false)[
    #prompt([5.11])[Use a truth table to compare $P → Q$ and $¬(P ∧ ¬Q)$. Classify their biconditional.]
  ]

  #block(breakable: false)[
    #prompt([5.12])[Classify $(P ∧ Q) → P$, $(P ∧ Q) ∧ ¬P$ and $P ↔ Q$ as tautologies, contradictions or contingent formulas.]
  ]

]
