#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Propositions and Truth]

  The teacher turns card $g$ face down. A late arrival sees six values and hears someone say, “The hidden card has value 3.” Can the new student tell whether this is true? Does turning the card over change the truth of the claim?

  #chart(8,[*Label*],[$a$],[$b$],[$c$],[$d$],[$e$],[$f$],[$g$],
    [*Value*],[2],[2],[2],[$-2$],[2],[$-2$],[?])

  #h2[Understanding mathematical statements]

  The card is the same one we used in Section 3. Its value is already 3. Turning it over changes what the student knows. The claim was true all along.

  #definition("Proposition")[
    A proposition is a statement with a definite truth value in the context under discussion. In classical logic the two truth values are *true* (T) and *false* (F).
  ]

  A false statement still makes a claim. A question asks for information, a command asks for an action and a numerical expression names a number. None of these, on its own, asserts anything.

  #block(breakable: false)[
    #example("4.1", title: "Four ways to use a square", solution: [
      Only (d) is a proposition. It is false because $(-3)^2=9$. Part (a) is an expression, (b) a command and (c) a question. Having a definite answer does not turn the question itself into a claim.
    ])[Which of the following are propositions? Give their truth values where possible.

    (a) $(-3)^2$ #h(1em) (b) Evaluate $(-3)^2$. \
    (c) Is $(-3)^2=9$? #h(1em) (d) $(-3)^2=-9$.]
  ]

  #block(breakable: false)[
    #activity([4.1])[Classify “Find the value of $d$”, “$v(d)$”, “$v(d)>0$” and “Does $d$ have the same value as $f$?” Rewrite the question as a true proposition.]
  ]

  #pagebreak(weak:true)
  #h3[What has been fixed?]

  A diagram can supply the context for a statement. Suppose a student says that a point $M$ is the midpoint of a segment. We need to know which point and which segment. Once they are specified, we can check the claim even if the drawing is rough.

  #align(center,block(width:105mm,height:25mm,{
    place(top+left,dx:7mm,dy:10mm,line(length:90mm,stroke:1pt+ink))
    for (i,label) in ([$A(0,1)$],[$M(2,1)$],[$N(4,1)$],[$B(6,1)$]).enumerate() {
      place(top+left,dx:5.8mm+i*30mm,dy:8.8mm,circle(radius:1.2mm,fill:ink))
      place(top+left,dx:i*30mm,dy:14mm,block(width:15mm,align(center,label)))
    }
  }))

  #block(breakable: false)[
    #example("4.2", title: "A point on a segment", solution: [
      All four points have second coordinate 1. Since $0<2<6$, the first claim is true. The midpoint has first coordinate $(0+6)/2=3$, so the second claim is false. Since $2<3<4$, the third is true.
    ])[Decide whether each claim is true. “$M$ lies on the segment $A B$.” “$M$ is the midpoint of $A B$.” “The midpoint of $A B$ lies between $M$ and $N$.”]
  ]

  #block(breakable: false)[
    #activity([4.2])[Use the same points. Decide whether $A M=M N$ and whether $A N=N B$, where the letters denote distances. Turn “How far is $N$ from $A$?” into a true statement and a false one.]
  ]

  Now suppose all we are told is “the point is close to $A$”. Even after identifying the point as $M$, we still need a meaning for “close”. With a distance limit of one unit, $M$ is too far away. With a limit of three units, it qualifies.

  #panel([A test for precision])[
    Ask what information a second reader would need to check your claim. If the two of you could agree on all the measurements and still disagree about the meaning of a word, replace that word by a precise condition.
  ]

  #pagebreak(weak:true)
  #h2[Open statements]

  Compare the hidden card with a blank space in “the value of card #box(width:8mm,stroke:(bottom:0.6pt)) is positive”. The hidden card had already been chosen. Here we are free to insert any label. Putting $a$ in the space gives a true proposition. Putting $d$ there gives a false one.

  #definition("Predicate and domain")[
    An open statement contains one or more free variables. A predicate specifies a condition on the allowed inputs. The set of allowed inputs for a variable is its *domain of discourse*. Supplying values for all the free variables gives a proposition.
  ]

  Write $L=\{a,b,c,d,e,f,g\}$ for the set of labels. We name our condition $P$ and write $P(x)$ for “$v(x)>0$”, with $x in L$. Read $P(a)$ as “$P$ holds for $a$”. The number $v(a)$ is 2, whereas the truth value of $P(a)$ is T.

  #chart(8,[$x$],[$a$],[$b$],[$c$],[$d$],[$e$],[$f$],[$g$],
    [$v(x)$],[2],[2],[2],[$-2$],[2],[$-2$],[3],
    [$P(x)$],[T],[T],[T],[F],[T],[F],[T])

  The *truth set* collects the inputs that make a predicate true. Here it is $\{x in L mid P(x)\}=\{a,b,c,e,g\}$. This is the set-builder notation of Section 1.

  #block(breakable: false)[
    #example("4.3", title: "Labels or numbers?", solution: [
      Since $(-2)^2=4$, $Q(f)$ is true. Since $3^2=9$, $Q(g)$ is false. The number 2 is outside $L$, so $Q(2)$ is not an allowed instance. There is no card labelled 2.
    ])[Let $Q(x)$ mean $v(x)^2=4$ on $L$. Evaluate $Q(f)$ and $Q(g)$. Is $Q(2)$ false?]
  ]

  #block(breakable: false)[
    #activity([4.3])[For $x,y in L$, let $R(x,y)$ mean $v(x)<v(y)$. Evaluate $R(d,a)$ and $R(a,b)$. Which variable remains free in $R(a,y)$? Find all its possible values that make the statement true.]
  ]

  #pagebreak(weak:true)
  #h3[Solving means finding the truth set]

  A solution of an equation is an allowed input for which the equality is true. Changing the domain changes which solutions we may keep. Even when the algebra stays the same, the answer can change.

  #block(breakable: false)[
    #example("4.4", title: "One equation in three domains", solution: [
      No integer works. An integer has absolute value at most 1 or at least 2, so its square is at most 1 or at least 4. The integer truth set is $emptyset$. Over the reals the two solutions give $\{-sqrt(2),sqrt(2)\}$. Restricting to non-negative reals leaves $\{sqrt(2)\}$.
    ])[Find the truth set of $x^2=2$ over the integers, the real numbers and the non-negative real numbers.]
  ]

  #block(breakable: false)[
    #activity([4.4])[Find the truth set of $2x+1<8$ first over $RR$ and then over $D=\{0,1,2,3,4,5\}$. Explain how the two answers are related.]
  ]

  Think of the domain as the list of candidates and the predicate as the test. The equation $x^2=2$ has no integer solution, yet $x^2=2$ with $x$ free and “the equation has no integer solution” play different roles. The latter makes a definite claim about the entire search.

  #panel([A variable with a fixed value])[
    After “let $x=5$”, the sentence “$x^2=25$” is true. After “let $x$ range over the integers”, the same formula is a test to apply to each integer. Look at the preceding sentence before deciding what a letter means.
  ]

  #pagebreak(weak:true)
  #h2[Negation]

  Two students disagree about the teacher's cards. One says “there are more than seven cards”. The other replies “there are fewer than seven”. Count the cards. Both students are wrong. How could you contradict the first student in a way that covers every possibility?

  #definition("Negation")[
    The negation of a proposition $P$, written $¬P$ and read “not $P$”, is true exactly when $P$ is false. For every possible case, exactly one of $P$ and $¬P$ is true.
  ]

  If the number of cards is $n$, the first claim is $n>7$. Its negation is $n<=7$. The case $n=7$ shows why “fewer than seven” fails. For real numbers $x$ and $y$, one of the three possibilities $x<y$, $x=y$ and $x>y$ must hold. Cross out the cases covered by the claim and keep all the others.

  #chart(6,[*Claim*],[$x=y$],[$x<y$],[$x<=y$],[$x>y$],[$x>=y$],
    [*Negation*],[$x!=y$],[$x>=y$],[$x>y$],[$x<=y$],[$x<y$])

  #block(breakable: false)[
    #example("4.5", title: "Keeping the boundary", solution: [
      The claim is $abs(x)>=2$. Its negation is $abs(x)<2$, which holds inside the open interval $(-2,2)$. At $-2$ the distance is exactly 2, so the original claim is true and its negation is false.
    ])[Negate “the distance of $x$ from zero is at least 2”. Is the negation true at $x=-2$?]
  ]

  #block(breakable: false)[
    #activity([4.5])[Negate $x^2=4$ and $x^2<4$. For each negation, list all inputs in $\{-3,-2,-1,0,1,2,3\}$ that make it true.]
  ]

  #pagebreak(weak:true)
  #h3[Which words does “not” affect?]


  #block(breakable: false)[
    #example("4.6", title: "Not all or none?", solution: [
      One card whose value is zero or negative is enough to refute the original claim. Its negation is “at least one card has a non-positive value”. Card $d$ establishes this. The stronger statement “none has a positive value” is false because $v(a)=2$.
    ])[Write the negation of “all seven cards have positive values”. Compare it with “none of the seven cards has a positive value”.]
  ]

  The *scope* of a negation is the part it affects. Read $¬P$ as “it is not the case that ($P$)” before shortening the sentence.

  #definition("Double negation")[
    Negating twice gives $¬(¬P)$. In classical logic this has the same truth value as $P$. The first negation reverses the truth value and the second reverses it again.
  ]

  #block(breakable: false)[
    #example("4.7", title: "Two negatives in a measurement", solution: [
      Write $l$ for the length in centimetres. The inner phrase “not less than 5” means $l>=5$. Negating that gives $l<5$. A length of exactly 5 cm is excluded.
    ])[A report says “It is not true that the length is not less than 5 cm.” What lengths does this allow?]
  ]

  #block(breakable: false)[
    #activity([4.6])[A box contains cards with values 0 and 2. Evaluate “not every value is positive” and “every value is negative”. Simplify “it is not the case that no value is positive”.]
  ]

  #block(breakable: false)[
    #activity([4.7])[Let $P$ mean $3 in \{1,2\}$. Give the truth values of $P$, $¬P$ and $¬(¬P)$. Rewrite the last claim without a negation.]
  ]

  #pagebreak(weak:true)
  #h2[Conjunction and disjunction]

  The teacher gives two instructions in turn. First, “Pick out the cards whose values are positive and even.” Then, after the cards have been put back, “Pick out the cards whose values are positive or even.” Should card $a$, with value 2, be picked up both times?

  #definition("Two ways to combine propositions")[
    The *conjunction* $P ∧ Q$ is true when both propositions are true.

    The *disjunction* $P ∨ Q$ is true when at least one proposition is true, including the case where both are true.
  ]

  #block(breakable: false)[
    #example("4.8", title: "Two tests on a card", solution: [
      The value 2 passes both tests, so $a$ is picked up both times. The value $-2$ is even but negative. The value 3 is positive but odd. Thus $d$ and $g$ are picked up only the second time.
    ])[Let $P(x)$ mean “$v(x)$ is positive” and $Q(x)$ mean “$v(x)$ is even”. Apply both instructions to cards $a$, $d$ and $g$.]
  ]

  #chart(5,[$x$],[$P(x)$],[$Q(x)$],[$P(x) ∧ Q(x)$],[$P(x) ∨ Q(x)$],
    [$a$],[T],[T],[T],[T],[$d$],[F],[T],[F],[T],[$g$],[T],[F],[F],[T])

  In everyday speech, “choose tea or coffee” may allow just one drink. This *exclusive or* means “one or the other, but not both”. In mathematics the symbol $∨$ always includes the possibility of both. We can express the exclusive choice using the connectives we already have.
  $ (P ∨ Q) ∧ ¬(P ∧ Q) $

  #block(breakable: false)[
    #activity([4.8])[Which of the seven cards pass exactly one of the two tests? Give a new integer value that would fail both. Would that value pass the exclusive test?]
  ]

  #pagebreak(weak:true)
  #h3[From logical tests to sets]

  For the same predicates, put the labels that pass each test into a set.
  $ A=\{a,b,c,e,g\} quad B=\{a,b,c,d,e,f\} $
  A label that passes both tests lies in the intersection. A label that passes at least one lies in the union. A label that fails the first test lies outside $A$ but still inside the domain $L$.

  #chart(3,[*Condition*],[*Truth set*],[*Labels*],
    [$P(x) ∧ Q(x)$],[$A ∩ B$],[$\{a,b,c,e\}$],
    [$P(x) ∨ Q(x)$],[$A ∪ B$],[$L$],
    [$¬P(x)$],[$L without A$],[$\{d,f\}$])

  #block(breakable: false)[
    #example("4.9", title: "Two ways to reject a card", solution: [
      For $¬(P(x) ∧ Q(x))$ remove the four labels in $A ∩ B$ from $L$. This leaves $d,f,g$. For $(¬P(x)) ∧ Q(x)$ keep the even cards outside $A$. This leaves $d,f$. The positive odd card $g$ separates the two readings.
    ])[Which labels fail the test “positive and even”? Which labels pass the test “not positive and even”, taking “not” to apply only to “positive”?]
  ]

  #block(breakable: false)[
    #activity([4.9])[On $D=\{-2,-1,0,1,2,3\}$ let $P(x)$ mean $x>=0$ and $Q(x)$ mean $x^2<4$. Find the truth sets of $P$, $Q$, $P ∧ Q$, $P ∨ Q$ and $P ∧ (¬Q)$, applying each test to $x$.]
  ]

  #panel([A check on your answer])[
    For each input the conjunction can only be true if the disjunction is also true. Check that the intersection is contained in the union. Can the two sets ever be equal? Try taking the same test twice.
  ]

  #pagebreak(weak:true)
  #h2[Truth tables]

  Every card on our desk passed at least one test. Does that make $P ∨ Q$ true for every possible pair of truth values? A new card showing $-1$ would fail both tests. Our record of the seven cards omitted a possibility.

  #definition("Truth table")[
    A truth table lists every assignment of truth values to the distinct proposition letters in a formula. Each row gives the result for one assignment. With $n$ letters there are $2^n$ rows, since each new letter doubles the number of choices.
  ]

  #block(breakable: false)[
    #example("4.10", title: "Filling four rows", solution: [
      Write T twice and F twice under $P$. Within each pair, give $Q$ first T and then F. The conjunction succeeds only in the first row. The disjunction fails only in the last row.
    ])[Build the table for $P ∧ Q$ and $P ∨ Q$. How can you avoid repeating or missing a row?]
  ]

  #chart(5,[$P$],[$Q$],[$¬P$],[$P ∧ Q$],[$P ∨ Q$],
    [T],[T],[F],[T],[T],
    [T],[F],[F],[F],[T],
    [F],[T],[T],[F],[T],
    [F],[F],[T],[F],[F])

  #block(breakable: false)[
    #activity([4.10])[Prepare the input columns for $(P ∧ Q) ∨ (¬P ∧ R)$. How many rows are needed? Find the result on the rows where $Q$ is false and $R$ is true.]
  ]

  Each row is a possible assignment to letters. A particular interpretation may rule out some rows. For example, if $P$ means $x<0$ and $Q$ means $x>0$, no real number gives the first row. The table still tells us how the connectives work for any choice of propositions.

  #pagebreak(weak:true)
  #h3[Comparing two instructions]

  Two tutors want to set aside every card that fails the combined test “positive and even”. One proposes “set it aside if it is not positive or it is not even”. The other proposes “set it aside if it is not positive and it is not even”. Would either instruction work for any new card?

  #block(breakable: false)[
    #example("4.11", title: "Work from the inside out", solution: [
      First compute $P ∧ Q$, then reverse that column to obtain $U=¬(P ∧ Q)$. Reverse the individual inputs to form $¬P$ and $¬Q$. Use those columns to compute $V=(¬P) ∨ (¬Q)$ and $W=(¬P) ∧ (¬Q)$.
    ])[Compare $¬(P ∧ Q)$ with $(¬P) ∨ (¬Q)$ and $(¬P) ∧ (¬Q)$.]
  ]

  #chart(8,[$P$],[$Q$],[$P ∧ Q$],[$U$],[$¬P$],[$¬Q$],[$V$],[$W$],
    [T],[T],[T],[F],[F],[F],[F],[F],
    [T],[F],[F],[T],[F],[T],[T],[F],
    [F],[T],[F],[T],[T],[F],[T],[F],
    [F],[F],[F],[T],[T],[T],[T],[T])

  Columns $U$ and $V$ agree in every row. The first tutor's instruction works for any card. Column $W$ disagrees in the two middle rows. For instance, card $g$ has value 3. It fails the combined test but the second tutor would keep it.

  #block(breakable: false)[
    #activity([4.11])[Make a similar comparison for $¬(P ∨ Q)$ and $(¬P) ∧ (¬Q)$. What would the matching cards look like? Give an integer example.]
  ]

  #panel([When can you stop?])[
    One row of disagreement settles that two instructions can give different answers. One row of agreement settles very little. To establish agreement by a truth table, compare every row.
  ]

  #pagebreak(weak:true)
  #h3[Boolean decisions]

  A reading room has two entrances. A sensor at each entrance reports 1 when the door is open and 0 when it is closed. The librarian wants a light to come on when exactly one door is open. How can we test the design before connecting any wires?

  Use 1 for T and 0 for F. These are *Boolean* values. The operations AND, OR and NOT follow the same rules as $∧$, $∨$ and $¬$. For instance, 1 OR 1 gives 1. Treating OR as ordinary addition would give 2, which is outside our two allowed values.

  #block(breakable: false)[
    #example("4.12", title: "Testing the light", solution: [
      OR turns on the light when both doors are open. Compute $A=P ∨ Q$ to detect an open door and $B=P ∧ Q$ to detect two. The light should use $A ∧ (¬B)$. This is the exclusive choice from Section 4.4.
    ])[Let $P$ and $Q$ record the door states. A designer suggests an OR operation. Find the error and repair the design.]
  ]

  #chart(6,[$P$],[$Q$],[$A$],[$B$],[$¬B$],[*Light*],
    [1],[1],[1],[1],[0],[0],
    [1],[0],[1],[0],[1],[1],
    [0],[1],[1],[0],[1],[1],
    [0],[0],[0],[0],[1],[0])

  #block(breakable: false)[
    #activity([4.12])[A second designer uses $(P ∧ ¬Q) ∨ (¬P ∧ Q)$. Compute the two inner columns and the output. Explain the design in words.]
  ]

  Notice how the two designs answer different intermediate questions. One asks whether any door is open and whether both are open. The other checks each of the two ways in which exactly one door can be open. The final column gives us a way to compare them directly.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 4]

  A *proposition* makes a claim with a definite truth value. You may have to do some work to discover that value. A hidden card already has a value. A blank space for a card label still needs to be filled.

  A *predicate* specifies a test on a domain. Substituting an allowed input gives a proposition. Collecting the inputs for which it is true gives the truth set. Solving an equation or inequality amounts to finding this set in the stated domain.

  #chart(3,[*Formula*],[*When true*],[*Truth set*],
    [$¬P$],[$P$ is false],[$D without A$],
    [$P ∧ Q$],[Both true],[$A ∩ B$],
    [$P ∨ Q$],[At least one true],[$A ∪ B$])

  Here $A$ and $B$ are the truth sets of $P$ and $Q$ on $D$. The domain matters even when the formula stays the same. On the seven cards, the union of the positive and even groups contains every label. On the integers, $-1$ belongs to neither group.

  A *truth table* lists all $2^n$ assignments for $n$ distinct proposition letters. Work out the inner expressions first. To compare two formulas, keep the input rows in the same order and compare the final columns.

  #panel([Check your reasoning])[
    When negating an inequality, test the boundary. When reading “or”, test a case in which both parts hold. When negating a compound statement, mark the scope with brackets. A single carefully chosen case can expose a mistake.
  ]

  #panel([Looking ahead])[
    Suppose all we know about a card is that its value is positive and even. Can we conclude that it is positive? Can we reverse that argument? Section 5 introduces implication and logical equivalence. We will also read a short Lean proof of the first inference.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 4]

  Give reasons for your answers. Use the row order TT, TF, FT, FF for tables with two inputs.

  #block(breakable: false)[
    #prompt([4.1])[Classify $sqrt(16)$, “Is $sqrt(16)=4$?”, “Compute $sqrt(16)$” and $sqrt(16)=-4$. Give truth values where applicable.]
  ]

  #block(breakable: false)[
    #prompt([4.2])[A die has been rolled under a cup. Compare “the upper face shows 6” with “$n=6$” for a free variable $n$ ranging from 1 to 6.]
  ]

  #block(breakable: false)[
    #prompt([4.3])[Let $A=(-1,2)$ and $B=(5,2)$. Test “$A B$ has length 6” and “the midpoint lies on the $y$-axis”. Negate each claim.]
  ]

  #block(breakable: false)[
    #prompt([4.4])[Find the truth set of $x^2=x$ over $RR$, then over the strictly positive integers. What solution could division by $x$ lose?]
  ]

  #block(breakable: false)[
    #prompt([4.5])[For integers $x,y$ let $S(x,y)$ mean $x^2+y^2=5$. Find all $y$ satisfying $S(1,y)$. Is $S(2,2)$ true?]
  ]

  #block(breakable: false)[
    #prompt([4.6])[Negate $3x-1<=8$ and solve the negation over $RR$. Check $x=3$ in both statements.]
  ]

  #block(breakable: false)[
    #prompt([4.7])[Negate “all the cards show 2”. Give a two-card collection where the negation is true but “no card shows 2” is false.]
  ]

  #block(breakable: false)[
    #prompt([4.8])[For $D=\{1,2,3,4,5,6\}$ let $P$ test divisibility by 2 and $Q$ divisibility by 3. List the inputs passing both, at least one and exactly one test.]
  ]

  #block(breakable: false)[
    #prompt([4.9])[Compare $¬(P ∨ Q)$ and $(¬P) ∨ Q$ by a truth table. Give an input where the results differ.]
  ]

  #block(breakable: false)[
    #prompt([4.10])[Show by a table that $(P ∧ Q) ∨ (P ∧ ¬Q)$ has the same output as $P$. Explain why $Q$ makes no difference.]
  ]

  #block(breakable: false)[
    #prompt([4.11])[A light should come on when both doors are in the same state. Write a formula and check its four Boolean outputs.]
  ]

  #block(breakable: false)[
    #prompt([4.12])[On the seven cards, “positive or even” and “value at least $-2$” always agree. Find two new integer values giving opposite disagreements.]
  ]

]
