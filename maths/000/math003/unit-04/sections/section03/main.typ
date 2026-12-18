#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#let rust=rgb("#b04b21")
#let axis()=align(center,block(width:114mm,height:30mm,{
  let label(x,y,s)=place(top+left,dx:x*1mm - 13mm,dy:y*1mm,box(width:26mm,align(center,s)))
  for (x,t) in ((21,[$x<1$]),(57,[$1<=x<4$]),(93,[$x>=4$])) {label(x,0,t)}
  for (l,r,c) in ((3,39,ink),(39,75,rust),(75,111,ink)) {
    place(top+left,line(start:(l*1mm,12mm),end:(r*1mm,12mm),stroke:1.3pt+c))
  }
  for (x,t) in ((39,[1]),(75,[4])) {
    place(top+left,dx:x*1mm - 1mm,dy:11mm,circle(radius:1mm,fill:ink))
    label(x,14,t)
  }
  for (x,t) in ((21,[$5-2x$]),(57,[$3$]),(93,[$2x-5$])) {label(x,23,t)}
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Proof by Cases and Exhaustion]

  Can a square number leave remainder 2 on division by 4? A search through the first hundred squares will give you a long list of remainders. A proof needs only two lines of algebra, provided you choose the right two cases.

  #h2[Understanding case distinctions]

  #definition("Proof by cases")[
    Divide the possibilities allowed by the hypotheses into cases. Show that every admissible possibility belongs to at least one case. Then establish the required conclusion under each case assumption.
  ]

  Cases are *collectively exhaustive* if they cover every possibility. They are *mutually exclusive* if no two can occur together. A proof needs coverage. Overlap is harmless if the reasoning is valid in each case.

  #block(breakable: false)[
    #example("3.1", title: "Two ways to cover a line", solution: [
      The first split is mutually exclusive but misses zero. It leaves a gap in a proof about all real numbers. The second covers the entire line. Zero occurs in both cases. If both arguments include their endpoints, the overlap does not weaken the conclusion.
    ])[For a real number $x$, compare the splits “$x<0$ or $x>0$” and “$x<=0$ or $x>=0$”. Could either be used to prove a claim about all real numbers?]
  ]

  #block(breakable: false)[
    #activity([3.1])[Give two mutually exclusive, exhaustive splits of the real line at zero, one with two cases and one with three. Which would you prefer if the calculation requires division by $x$ away from zero?]
  ]

  #pagebreak(weak:true)
  #h3[Proof check in Lean 4 — Covering both alternatives]

  Suppose we know $P or Q$ and want $Q or P$. The word “or” is inclusive. Both statements may be true. We can reason from whichever alternative supplies our evidence.

  #block(breakable: false)[
    #example("3.2", title: "Exchanging the alternatives", solution: [
      If we have $P$, it establishes the right alternative of $Q or P$. If we have $Q$, it establishes the left alternative. The premise assures us that at least one of these arguments applies, so the conclusion follows.
    ])[Given $P or Q$, prove $Q or P$ without assuming that either proposition is false.]
  ]

  #code-listing("3.1", title: "Covering both alternatives", ```lean
  example (P Q : Prop) (h : P ∨ Q) : Q ∨ P := by
    cases h with
    | inl hP => exact Or.inr hP
    | inr hQ => exact Or.inl hQ
  ```)

  #code-line("3.1", 1) names the propositions and gives the premise the name #raw("h"). The goal after the colon is $Q or P$.

  #code-line("3.1", 2) examines the evidence #raw("h"). Lean opens one branch for each way of establishing the premise. Each branch has the same goal.

  #code-line("3.1", 3) takes the left alternative of the premise, named #raw("hP"). The instruction #raw("Or.inr hP") puts that proof of $P$ on the right of the goal.

  #code-line("3.1", 4) takes the right alternative, named #raw("hQ"). Now #raw("Or.inl hQ") supplies the left side of the goal. If we omit this line, Lean reports #raw("alternative 'inr' has not been provided"). The argument has covered the evidence for $P$ only.

  #block(breakable: false)[
    #activity([3.2])[On paper, suppose a number is divisible by 4 or by 6. Show that it is even. Why is no separate argument needed for 12?]
  ]

  #pagebreak(weak:true)
  #h2[Proofs using parity]

  Every integer can be written as $2k$ or $2k+1$ for an integer $k$. This is the division algorithm with divisor 2. It includes negative integers. For instance, $-5=2(-3)+1$.

  #block(breakable: false)[
    #example("3.3", title: "Which remainders can a square have?", solution: [
      Let $n$ be an integer. There are two parity cases.

    *Even.* Write $n=2k$. Then $n^2=4k^2$, a multiple of 4.

    *Odd.* Write $n=2k+1$. Then $n^2=4(k^2+k)+1$, leaving remainder 1.

    The quotients in both lines are integers. These cases cover all integers, so no other remainder is possible. The inputs 2 and 3 give squares 4 and 9, realising 0 and 1 respectively.
    ])[Prove that the square of any integer leaves remainder 0 or 1 on division by 4. Show that both remainders actually occur.]
  ]

  #block(breakable: false)[
    #activity([3.3])[Can 1234567 be a square of an integer? Use the result just proved. Then explain why a remainder of 1 alone would not guarantee a square.]
  ]

  #panel([Why two cases suffice])[
    We could have started with the four possible remainders of $n$ on division by 4. Parity already determines the remainder of $n^2$ on division by 4. Choosing the coarser split saves two calculations.
  ]

  #pagebreak(weak:true)
  #h3[Combining two parity choices]

  A claim about two integers has four possible parity combinations. A table helps us check that none has been missed. Let E mean even and O mean odd.

  #chart(4,[$a$],[$b$],[$a+b$],[$a b$],
    [E],[E],[E],[E],[E],[O],[O],[E],
    [O],[E],[O],[E],[O],[O],[E],[O])

  #block(breakable: false)[
    #example("3.4", title: "A sum and a product", solution: [
      If either factor is even, write that factor as $2k$ and the other as $m$. Then $a b=2(k m)$ is even. This covers the first three rows. In the remaining row both integers are odd, so $a=2r+1$ and $b=2s+1$. Their sum is $2(r+s+1)$, which is even. Every row delivers the required conclusion.
    ])[Prove that for any integers $a,b$, at least one of $a+b$ and $a b$ is even. Explain each group of rows using results from Section 2.]
  ]

  #block(breakable: false)[
    #activity([3.4])[Prove that $a+b$ and $a-b$ have the same parity. First use the table and the fact that $-b$ has the same parity as $b$. Then find a shorter proof using the difference of the two expressions.]
  ]

  In the example the route to the conclusion changed between cases. The first group delivered an even product. The last row delivered an even sum. Both suffice because the conclusion itself contains “or”.

  #pagebreak(weak:true)
  #h2[Proofs involving signs and absolute values]

  An expression defined by different rules suggests its own case distinction. For any real number $x$ the distance from zero is
  $ |x|=cases(x &"if" x>=0, -x &"if" x<0). $
  For $x=-5$ the second line gives $-(-5)=5$. The minus sign in front of $x$ reverses the sign of the input.

  #block(breakable: false)[
    #example("3.5", title: "A bound for every real number", solution: [
      Let $x in RR$. If $x>=0$, the first rule gives $|x|=x$. If $x<0$, the second gives $|x|=-x>0>x$. The cases cover the real line, and equality occurs exactly for $x>=0$.
    ])[Prove $|x|>=x$ and determine all equality cases.]
  ]

  #block(breakable: false)[
    #activity([3.5])[Prove $|x|>=-x$ for all real $x$. Determine the equality cases and explain why zero belongs to the equality sets for both inequalities.]
  ]

  Putting the two results together gives $-|x|<=x<=|x|$. This bound can save work. Once we have proved it by cases, later arguments can use it directly without reopening the sign cases.

  #pagebreak(weak:true)
  #h3[When zero needs its own argument]

  A student wants to describe the quotient $x slash |x|$. The calculation seems easy for a positive or a negative input. The difficulty appears when we ask for the domain.

  #block(breakable: false)[
    #example("3.6", title: "An attempted definition", solution: [
      At $x=0$ the quotient is undefined. Set $s(0)=0$ and retain the quotient elsewhere.

    If $x>0$, then $s(x)=x slash x=1$, so $x s(x)=x=|x|$.

    If $x<0$, then $s(x)=x slash (-x)=-1$, so $x s(x)=-x=|x|$.

    If $x=0$, then $x s(x)=0 times 0=0=|x|$. These three cases cover all inputs.
    ])[A student proposes $s(x)=x slash |x|$ for every real $x$. Identify the defect. Define a function on the whole real line by assigning zero at the missing input. Prove $x s(x)=|x|$.]
  ]

  #block(breakable: false)[
    #activity([3.6])[Does the identity $x s(x)=|x|$ force the choice $s(0)=0$? Give a different assignment at zero that preserves the identity. Then explain what would happen to the claim $s(x)^2=1$ for every real $x$ under the original definition.]
  ]

  #panel([Check the boundary in the original formula])[
    Simplifying the quotient to 1 for positive $x$ does not extend the original quotient to zero. If a new value is assigned at a missing point, use that assignment explicitly in the boundary case.
  ]

  #pagebreak(weak:true)
  #h3[Two changes of sign]

  On a straight road, two stops are at positions 1 and 4. If you stand at $x$, the sum of your distances to the two stops is $D(x)=|x-1|+|x-4|$. Where should you stand to minimise this sum?

  #block(breakable: false)[
    #example("3.7", title: "A whole interval of minimisers", solution: [
      The expressions inside the absolute values change sign at 1 and 4.

    For $x<1$, both are negative. Hence $D(x)=1-x+4-x=5-2x>3$.

    For $1<=x<4$, only the second is negative. Hence $D(x)=x-1+4-x=3$.

    For $x>=4$, both are non-negative. Hence $D(x)=x-1+x-4=2x-5>=3$, with equality here only at 4. Together these cases give equality throughout $[1,4]$ and nowhere else.
    ])[Prove that $D(x)>=3$ for every real $x$. Find every point where equality holds.]
  ]

  #axis()

  #block(breakable: false)[
    #activity([3.7])[Solve $D(x)=5$ using the three formulas. Check each candidate against the interval in which its formula was obtained. Why is there no solution between the stops?]
  ]

  The signs of the two expressions cannot vary freely. For example, $x-1<0$ and $x-4>0$ would require $x<1$ and $x>4$ simultaneously. Ordering the boundary points avoids this impossible case.

  #pagebreak(weak:true)
  #h2[Proofs involving finite collections]

  #definition("Proof by exhaustion")[
    When the possibilities form a finite collection, we can prove a claim by checking every member. The proof must justify that the list covers the collection and show that each entry satisfies the claim.
  ]

  Choose two different numbers from $\{1,2,3,4\}$. A player claims that their product is never 7. You could write down ordered pairs. But reversing the two numbers leaves the product unchanged, so we may list the smaller number first.

  #block(breakable: false)[
    #example("3.8", title: "How many checks are enough?", solution: [
      The smaller number can be 1, 2 or 3. These choices leave three, two and one larger partners respectively.
    #chart(3,[Smaller number],[Partners],[Products],
      [1],[2, 3, 4],[2, 3, 4],
      [2],[3, 4],[6, 8],
      [3],[4],[12])
    The six pairs account for every choice of two distinct numbers. None has product 7, so the claim holds.
    ])[Give an exhaustive proof of the player's claim. Explain why the list has exactly six entries.]
  ]

  #block(breakable: false)[
    #activity([3.8])[Does the same table establish that no two distinct numbers from the set have difference $-2$? Explain why the order convention now matters and settle the claim.]
  ]

  A count such as $binom(4,2)=6$ is a useful check on an enumeration. A list of six entries could still contain a duplicate and omit a pair. The rule for building the rows explains why that did not happen.

  #pagebreak(weak:true)
  #h3[Exhausting remainders instead of integers]

  How can a finite table prove a statement about infinitely many integers? The essential step is to show that the property depends only on a feature with finitely many possible values.

  #block(breakable: false)[
    #example("3.9", title: "The last digit of a square", solution: [
      Write the integer as $n=10q+r$ with $q in ZZ$ and $r in \{0,1,...,9\}$. Then
    $ n^2=100q^2+20q r+r^2=10(10q^2+2q r)+r^2. $
    Thus $n^2$ and $r^2$ have the same remainder on division by 10.
    #chart(6,[$r$],[0],[1],[2],[3],[4],
      [Last digit of $r^2$],[0],[1],[4],[9],[6],
      [$r$],[5],[6],[7],[8],[9],
      [Last digit of $r^2$],[5],[6],[9],[4],[1])
    The ten possible remainders give only 0, 1, 4, 5, 6 and 9 as final digits. This excludes all four proposed digits.
    ])[Prove that a square of an integer cannot end in 2, 3, 7 or 8 in decimal notation.]
  ]

  #block(breakable: false)[
    #activity([3.9])[A student checks the squares of 0 through 9 and reports the same list without the algebra. Which sentence is missing from the proof? Use the result to rule out 2028 as a square. Can it also rule out 2029?]
  ]

  The algebra changes the status of the table. Before it, we have ten examples. After it, every integer belongs to one of ten classes whose members have the same answer to our question.

  #pagebreak(weak:true)
  #h2[Combining cases with other arguments]

  A case distinction often gives us the starting point for several short direct proofs. Try choosing cases that expose a factor, an inequality or a definition needed in the next step.

  #block(breakable: false)[
    #example("3.10", title: "Three consecutive integers", solution: [
      Write $n=3q+r$, where $q$ is an integer and $r$ is 0, 1 or 2.

    If $r=0$, then $n=3q$.

    If $r=1$, then $n+2=3q+3=3(q+1)$.

    If $r=2$, then $n+1=3q+3=3(q+1)$.

    In each case one factor is 3 times an integer. Multiplying by the other two integers preserves divisibility by 3. The three possible remainders cover every integer.
    ])[Prove that $n(n+1)(n+2)$ is divisible by 3 for every integer $n$. Identify the multiple of 3 explicitly in each case.]
  ]

  #block(breakable: false)[
    #activity([3.10])[Prove that $n^3-n$ is divisible by 3 for every integer $n$. Use the result just proved rather than repeating the three cases. Which integer takes the place of the starting value?]
  ]

  #panel([What belongs outside the cases?])[
    In the example the position of the multiple of 3 varies. The reason why a product containing that factor is divisible by 3 stays the same. State the common deduction once after the cases.
  ]

  #pagebreak(weak:true)
  #h3[Recognising equivalent cases]

  Two cases can sometimes be exchanged without affecting the claim. We may then write out one argument and explain why exchanging the labels supplies the other. The phrase *without loss of generality* signals such a reduction.

  #block(breakable: false)[
    #example("3.11", title: "Which number is larger?", solution: [
      Exchanging $a$ and $b$ leaves the maximum and the sum unchanged. It also preserves the absolute difference because $|b-a|=|a-b|$. We may therefore assume $a>=b$ without loss of generality. Then $|a-b|=a-b$, so the right side is $(a+b+a-b)/2=a=max(a,b)$. Equality of the inputs is included.
    ])[For real $a,b$, show that the larger of the two values, written $max(a,b)$, satisfies
    $ max(a,b)=frac(a+b+|a-b|,2). $
    Explain why one order of $a$ and $b$ suffices.]
  ]

  #block(breakable: false)[
    #activity([3.11])[A student claims $a-b=|a-b|$ for all real $a,b$ and writes “Without loss of generality let $a>=b$.” Why is that reduction invalid? Give a counterexample and state a correct restriction.]
  ]

  A symmetry argument needs a reason why the hypotheses and the conclusion survive the exchange. Even when both variables have the same domain, their roles in a formula may be different.

  #pagebreak(weak:true)
  #h3[Can we avoid the split?]

  Sometimes a result already proved by cases lets us give a shorter argument for a new statement. Consider the distance from zero after adding two real numbers. Can this distance exceed the sum of the individual distances?

  #block(breakable: false)[
    #example("3.12", title: "The triangle inequality on the real line", solution: [
      The bounds from Section 3.3 give
    $ -|a|<=a<=|a| quad "and" quad -|b|<=b<=|b|. $
    Adding gives $-(|a|+|b|)<=a+b<=|a|+|b|$. If $a+b>=0$, the upper bound gives the claim. If $a+b<0$, multiply the lower bound by $-1$ to get $-(a+b)<=|a|+|b|$. This is the claim because $|a+b|=-(a+b)$ in that case.
    ])[Prove $|a+b|<=|a|+|b|$ for all real numbers $a,b$. Avoid listing the four possible combinations of signs of $a$ and $b$.]
  ]

  #block(breakable: false)[
    #activity([3.12])[Use the triangle inequality twice to show $abs(|a|-|b|)<=|a-b|$. Begin with $a=(a-b)+b$. Then interchange $a$ and $b$.]
  ]

  Splitting by the signs of the two inputs would still leave a question in the mixed cases. If $a>0$ and $b<0$, the sum might be positive, negative or zero. The proof above uses the sign of the expression whose absolute value we actually need.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  *Choose the cases.* Look for a distinction that changes the next step of the proof. Parity supplies two forms of an integer. The zeros of expressions inside absolute values mark positions where a formula can change.

  *Justify coverage.* State why every admissible input is covered. Cases may overlap. Check zero, equality and endpoints explicitly whenever a calculation might exclude them.

  *Prove a common conclusion.* Within a case, use its extra assumption to make a direct deduction. A conclusion containing “or” may be established by different alternatives in different cases. Lean's #raw("cases") example showed how both branches lead to the same goal.

  *Use exhaustion carefully.* Explain how the list was generated and why nothing was omitted. A finite list of remainders can cover infinitely many integers once you prove that the property depends only on the remainder.

  *Reduce the work.* If two cases are equivalent, identify the symmetry that connects them. If every branch ends with the same argument, write that argument once.

  #panel([A final check])[
    Cover the calculations and read just the case headings. Can you find an input that fits none of them? Then read the last sentence of each branch. Does each sentence provide what you need to finish the proof?
  ]

  In Section 4 we will ask how to proceed when the desired conclusion is hard to reach directly. We will use the negation of a statement in proofs by contrapositive and contradiction.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 3]

  State why your cases cover the domain. If you combine cases, explain which feature of the argument allows you to do so.

  #block(breakable: false)[
    #prompt([3.1])[On the real line consider the cases $x<2$, $2<=x<5$ and $x>5$. Are they disjoint? Are they exhaustive? Repair them first without overlap and then with an overlap.]
  ]

  #block(breakable: false)[
    #prompt([3.2])[Suppose $A,B,C$ are sets with $A subset.eq C$ and $B subset.eq C$. Prove $A union B subset.eq C$ by considering the alternatives for membership. What if an element belongs to both sets?]
  ]

  #block(breakable: false)[
    #prompt([3.3])[Prove that $n^2+n$ is even for every integer $n$ by separately substituting the two possible parity forms of $n$.]
  ]

  #block(breakable: false)[
    #prompt([3.4])[Prove that $a^2+b^2$ is even exactly when $a$ and $b$ have the same parity. Account for all four parity combinations.]
  ]

  #block(breakable: false)[
    #prompt([3.5])[Show that $|x-2|>=x-2$ for every real $x$. Determine when equality holds.]
  ]

  #block(breakable: false)[
    #prompt([3.6])[Solve $|2x-3|=x$ over the reals by splitting where the expression inside the absolute value changes sign. Check both answers.]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Exhaustion and combining arguments]

  #block(breakable: false)[
    #prompt([3.7])[For $x in RR$, show that $|x+1|+|x-2|>=3$. Determine all inputs that give equality.]
  ]

  #block(breakable: false)[
    #prompt([3.8])[Select three distinct numbers from $\{1,2,3,4,5\}$. By exhaustive enumeration show that exactly one unordered triple has its sum equal to its product. Give a reason why your list is complete.]
  ]

  #block(breakable: false)[
    #prompt([3.9])[Prove that the square of an integer has remainder 0 or 1 on division by 3. Use this to decide whether 302 can be a square.]
  ]

  #block(breakable: false)[
    #prompt([3.10])[Prove that among any three consecutive integers exactly one is divisible by 3. Explain which part of the proof of Example 3.10 needs strengthening.]
  ]

  #block(breakable: false)[
    #prompt([3.11])[Prove $min(a,b)=(a+b-|a-b|)/2$ for real $a,b$. Justify any use of symmetry.]
  ]

  #block(breakable: false)[
    #prompt([3.12])[Show that $|x+y|+|x-y|=2 max(|x|,|y|)$ for real $x,y$. First use symmetry to assume $|x|>=|y|$. Then consider the sign of $x$.]
  ]

]
