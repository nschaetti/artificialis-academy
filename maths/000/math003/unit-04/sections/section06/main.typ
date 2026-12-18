#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))

#let squares()=align(center,block(width:108mm,height:32mm,{
  for n in range(1,5) {
    let x=(n - 1)*27mm+(27 - 6*n)*0.5mm
    for i in range(n) {
      for j in range(n) {
        place(top+left,dx:x+i*6mm,dy:(4 - n + j)*6mm,
          rect(width:6mm,height:6mm,stroke:0.55pt+ink,
            fill:if i==n - 1 or j==0 {rgb("#f8cca0")} else {pale}))
      }
    }
    place(top+left,dx:(n - 1)*27mm,dy:26mm,block(width:27mm,align(center,[$#n^2$])))
  }
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Mathematical Induction]

  Build a square floor with one tile. To enlarge it, add a row along the top and a column on the right. Count the corner tile just once. How many tiles do you add each time?

  #squares()

  The orange borders contain 1, 3, 5 and 7 tiles. The picture suggests that adding the first $n$ odd numbers gives $n^2$. How could four pictures tell us anything about the millionth square?

  #h2[Reasoning about infinitely many statements]

  Write $S_n$ for the total number of tiles after $n$ stages. We can describe the total by saying how to start and how to continue. This is a *recursive* description.

  $ S_1=1, quad S_(n+1)=S_n+(2n+1) quad (n>=1). $

  The new top row has $n+1$ tiles. The new column below the corner has $n$. This count makes sense for any positive integer $n$.

  #block(breakable: false)[
    #example("6.1", title: "A family of propositions", solution: [
      The first two statements are $1+3+5=3^2$ and $1+3+5+7=4^2$. The next statement after $P(k)$ is $S_k+(2k+1)=(k+1)^2$. Its left side contains just the sum that occurs in $P(k)$.
    ])[Let $P(n)$ be the statement $S_n=n^2$. Write out $P(3)$ and $P(4)$. What would $P(k+1)$ say?]
  ]

  #block(breakable: false)[
    #activity([6.1])[A second rule predicts $n^2+(n-1)(n-2)(n-3)(n-4)$ tiles at stage $n$. Why does it agree with every picture? Find its first error.]
  ]

  #pagebreak(weak:true)
  #h2[Understanding the principle of induction]

  We can extend the trick in Activity 6.1 to any finite list of initial values by including more factors. What makes the square construction useful is the rule for moving from *any* stage to its successor.

  #panel([The principle of mathematical induction])[
    Let $P(n)$ be a statement for each integer $n>=m$, where $m$ is a fixed natural number.

    *Base case.* Prove $P(m)$.

    *Inductive step.* Take an arbitrary integer $k>=m$. Assume $P(k)$, the *inductive hypothesis*, and use it to prove $P(k+1)$.

    We may then conclude that $P(n)$ holds for every integer $n>=m$.
  ]

  We use induction as a fundamental principle of the natural numbers. Its foundations are studied in MATH101. To see how it works, imagine reaching a particular index, say $m+3$.

  $ P(m) ==> P(m+1) ==> P(m+2) ==> P(m+3). $

  The base case provides the first true statement. The same general step supplies each arrow. Any chosen index is a finite number of steps from the start.

  #block(breakable: false)[
    #example("6.2", title: "What if we forget the start?", solution: [
      Assume $k+1=k$. Adding 1 to both sides gives $(k+1)+1=k+1$, precisely $P(k+1)$. The implication is valid. But $P(0)$ says $1=0$. With no true starting case the step establishes none of the proposed equalities.
    ])[Consider the claim $P(n)$ that $n+1=n$ for every natural number $n$. Can we prove the inductive step?]
  ]

  #block(breakable: false)[
    #activity([6.2])[A proof gives $P(0)$ and proves $P(k) ==> P(k+2)$ for every $k>=0$. Which indices can it reach? What extra base case would suffice?]
  ]

  #pagebreak(weak:true)
  #h3[One step for every natural number in Lean 4]

  We often use $0+n=n$ without thinking. How would we prove it if our only rules for adding natural numbers told us what to do with zero and with a successor in the *second* position?

  Write $s(n)=n+1$ for the successor of $n$. The two computation rules are
  $ a+0=a, quad a+s(n)=s(a+n). $

  #block(breakable: false)[
    #example("6.3", title: "Adding zero on the left", solution: [
      *Base case.* The first rule gives $0+0=0$.

    *Step.* Assume $0+k=k$. Apply the second rule and then the hypothesis.
    $ 0+s(k)=s(0+k)=s(k). $
    This proves the successor case, so the equality holds for every natural number.
    ])[Using these rules, prove $0+n=n$ for all natural numbers, starting at zero.]
  ]

  #code-listing("6.1", title: "One step for every natural number", ```lean
  example (n : Nat) : 0 + n = n := by
    induction n with
    | zero => rfl
    | succ n ih => exact congrArg Nat.succ ih
  ```)

  #code-line("6.1", 1) gives the statement for an arbitrary natural number. #code-line("6.1", 2) splits the proof into the zero and successor cases.

  #code-line("6.1", 3) uses #raw("rfl") because $0+0$ computes to 0. On #code-line("6.1", 4), #raw("ih") is the equality $0+n=n$. The expression #raw("congrArg Nat.succ ih") applies the successor function to both sides. Lean recognises the result as the required equality by the second computation rule.

  #block(breakable: false)[
    #activity([6.3])[On paper, write the successor step with $n=2$. Which equality comes from the computation rule and which uses the hypothesis?]
  ]

  #pagebreak(weak:true)
  #h2[Proving identities by induction]

  In a finite sum the upper index tells us where to stop. For example, $sum_(j=1)^n j$ means $1+2+dots+n$. To pass to the next sum, keep all the old terms together and identify the single new term.

  #block(breakable: false)[
    #example("6.4", title: "The sum of consecutive integers", solution: [
      *Base case.* For $n=1$, both sides equal 1.

    *Step.* Let $k>=1$ and assume $sum_(j=1)^k j=(k(k+1))/2$. The target is $((k+1)(k+2))/2$. Separate the final term.
    $ sum_(j=1)^(k+1) j &= sum_(j=1)^k j+(k+1) \ &= (k(k+1))/2+(k+1) \ &= ((k+1)(k+2))/2. $
    The second equality uses the hypothesis. The last follows by taking out the common factor $k+1$. This proves the identity by induction.
    ])[Prove that $sum_(j=1)^n j=(n(n+1))/2$ for every integer $n>=1$.]
  ]

  If the last factor $k+2$ came as a surprise, go back to the target. Replacing every occurrence of $n$ in $(n(n+1))/2$ by $k+1$ tells us exactly which factors to look for.

  #block(breakable: false)[
    #activity([6.4])[Prove by induction that $2+4+dots+2n=n(n+1)$ for $n>=1$. Then check your formula by doubling Example 6.4.]
  ]

  #pagebreak(weak:true)
  #h3[The odd numbers and the square]

  Return to the floor at the beginning of the section. Cover the orange border of the last picture with your fingers. What remains is exactly the previous square. The algebra below performs the same operation.

  #squares()

  #block(breakable: false)[
    #example("6.5", title: "Counting the border once", solution: [
      *Base case.* The first odd number is $1=1^2$.

    *Step.* Assume the sum of the first $k$ odd numbers is $k^2$ for an arbitrary $k>=1$. The next term is $2(k+1)-1=2k+1$. Hence the new total is
    $ k^2+2k+1=(k+1)^2. $
    The induction proves the formula for all positive integers.
    ])[Prove that $sum_(j=1)^n (2j-1)=n^2$ for all integers $n>=1$.]
  ]

  #block(breakable: false)[
    #activity([6.5])[A student adds $2k-1$ to $k^2$ in the step. Which tile count has been repeated? Illustrate the error for the move from a $3 times 3$ square to a $4 times 4$ square.]
  ]

  #pagebreak(weak:true)
  #h3[Geometric sums]

  Write down $1$, $1+2$, $1+2+4$ and $1+2+4+8$. Each total falls one short of the next power of 2. This time it is convenient to index the sum by its highest exponent.

  #block(breakable: false)[
    #example("6.6", title: "One short of a power of two", solution: [
      *Base case.* At $n=0$ the sum has one term, $2^0=1=2^1-1$.

    *Step.* Let $k>=0$ and assume the formula at $k$. Add the term with exponent $k+1$.
    $ sum_(j=0)^(k+1) 2^j &= (2^(k+1)-1)+2^(k+1) \ &= 2 times 2^(k+1)-1=2^(k+2)-1. $
    This is the formula at $k+1$, completing the induction.
    ])[Prove $sum_(j=0)^n 2^j=2^(n+1)-1$ for every integer $n>=0$.]
  ]

  For a fixed real ratio $r$, the same idea gives a useful identity without any division.
  $ (r-1) sum_(j=0)^n r^j=r^(n+1)-1. $
  Here the first term is taken to be 1. For $r!=1$ we can divide by $r-1$ to obtain the usual formula for a geometric sum.

  #block(breakable: false)[
    #activity([6.6])[Prove the displayed identity by induction. What information does it give when $r=1$? Evaluate the sum directly in that case.]
  ]

  #pagebreak(weak:true)
  #h2[Proving inequalities and divisibility results]

  For an inequality the step may leave us with a second comparison to justify. Start with a small table to see where the statement could hold.

  #chart(7,[$n$],[1],[2],[3],[4],[5],[6],
    [$2^n$],[2],[4],[8],[16],[32],[64],
    [$n^2$],[1],[4],[9],[16],[25],[36])

  #block(breakable: false)[
    #example("6.7", title: "When does doubling stay ahead?", solution: [
      *Base case.* At 4 both sides equal 16.

    *Step.* Assume $2^k>=k^2$ for an arbitrary $k>=4$. Multiplication by 2 preserves the inequality, so $2^(k+1)>=2k^2$. We still need $2k^2>=(k+1)^2$. Subtract the target.
    $ 2k^2-(k+1)^2=k(k-2)-1 >= 4 times 2-1=7. $
    Both factors in the product are positive and bounded below as shown. Thus $2^(k+1)>=(k+1)^2$, completing the proof.
    ])[Prove $2^n>=n^2$ for every integer $n>=4$.]
  ]

  The claim is also true at 1 and 2. Starting at 1 would require us to cross from 2 to 3, where the implication fails. The base case and the range of the step must fit together.

  #block(breakable: false)[
    #activity([6.7])[Find the smallest positive integer $m$ such that $2^n>n^2$ for all $n>=m$. Adapt the proof and explain why no smaller start works.]
  ]

  #pagebreak(weak:true)
  #h3[Keeping a known multiple visible]

  To prove divisibility, try to rewrite the new expression as a multiple of the old one plus a term that is easy to handle. For example, multiplying $4^k-1$ by 4 produces $4^(k+1)-4$. How far is this from $4^(k+1)-1$?

  #block(breakable: false)[
    #example("6.8", title: "A multiple of three", solution: [
      *Base case.* At zero the expression is $0=3 times 0$.

    *Step.* Let $k>=0$. By the inductive hypothesis, $4^k-1=3q$ for some integer $q$. Now
    $ 4^(k+1)-1 &= 4(4^k-1)+3 \ &= 4 times 3q+3=3(4q+1). $
    Since $4q+1$ is an integer, the next expression is also divisible by 3. The result follows by induction.
    ])[Prove that $3 ∣ (4^n-1)$ for every integer $n>=0$.]
  ]

  The final line supplies a witness for the new divisibility statement, just as in Section 5. Given the old quotient $q$, we can even calculate the new one.

  #block(breakable: false)[
    #activity([6.8])[Prove $5 ∣ (6^n-1)$ for every integer $n>=0$. Give the new quotient in terms of the old quotient $q$.]
  ]

  #pagebreak(weak:true)
  #h2[Recursive sequences and induction]

  A sequence begins with $a_0=2$ and follows the rule $a_(n+1)=2a_n+1$ for $n>=0$. Its first few terms are 2, 5, 11, 23 and 47. Add 1 to every entry. What familiar pattern appears?

  #chart(6,[$n$],[0],[1],[2],[3],[4],
    [$a_n$],[2],[5],[11],[23],[47],
    [$a_n+1$],[3],[6],[12],[24],[48])

  #block(breakable: false)[
    #example("6.9", title: "From a recurrence to a formula", solution: [
      *Base case.* The formula gives $3 times 2^0-1=2=a_0$.

    *Step.* Let $k>=0$ and assume $a_k=3 times 2^k-1$. First use the defining rule, then substitute the hypothesis.
    $ a_(k+1) &= 2a_k+1 \ &= 2(3 times 2^k-1)+1 \ &= 3 times 2^(k+1)-1. $
    This proves the proposed formula by induction.
    ])[Prove that $a_n=3 times 2^n-1$ for all integers $n>=0$.]
  ]

  The recurrence tells us how to find the next term once we know the current one. The explicit formula lets us find a distant term without calculating its predecessors.

  #block(breakable: false)[
    #activity([6.9])[A proposed formula is $a_n=4 times 2^n-1$. Show that it obeys the same recurrence. Why is it wrong for this sequence?]
  ]

  #pagebreak(weak:true)
  #h3[Proving a bound directly]

  We can learn something about every term of a sequence even if we have no formula for its general term. Consider a point moving halfway from its current position towards 6 at each step.
  $ x_0=2, quad x_(n+1)=(x_n+6)/2. $

  #block(breakable: false)[
    #example("6.10", title: "Can the point reach 6?", solution: [
      *Base case.* The initial position is $2<6$.

    *Step.* Assume $x_k<6$ for an arbitrary $k>=0$. The distance still to travel is positive. At the next step,
    $ 6-x_(k+1)=6-(x_k+6)/2=(6-x_k)/2>0. $
    Hence $x_(k+1)<6$. The point stays below 6 at every finite stage.
    ])[Prove that $x_n<6$ for every integer $n>=0$.]
  ]

  #block(breakable: false)[
    #activity([6.10])[Use the bound just proved to show that $x_(n+1)>x_n$ at every step. Why would a bound of $x_n<=6$ alone give a weaker conclusion?]
  ]

  Here the same quantity, $6-x_n$, controls both the distance left and the size of the next move. Looking for such a quantity can make an inductive step much shorter.

  #pagebreak(weak:true)
  #h2[Strong induction]

  To factor 35, you might use $35=5 times 7$. Knowing how to factor 34 seems of little help. What you want is access to the results for 5 and 7.

  #panel([Strong induction])[
    Prove $P(m)$. For an arbitrary $k>=m$, assume that $P(j)$ holds for *every* integer $j$ with $m<=j<=k$. Use these facts to prove $P(k+1)$. Then $P(n)$ holds for every integer $n>=m$.
  ]

  Ordinary induction can give the same result by applying it to the larger statement “all cases from $m$ through $k$ hold”. The name *strong* describes how much information is immediately available in the step.

  #block(breakable: false)[
    #example("6.11", title: "Factoring into primes", solution: [
      *Base case.* The integer 2 is itself prime.

    *Step.* Let $k>=2$. Assume every integer from 2 through $k$ is a product of primes. If $k+1$ is prime we already have a product with one factor.

    Otherwise $k+1=a b$ for integers $a,b>=2$. Each factor is strictly smaller than $k+1$, so both are between 2 and $k$. Apply the hypothesis to each. Multiplying the resulting prime products gives a prime product for $k+1$.

    Strong induction proves existence. Uniqueness of the factorisation would require a further argument.
    ])[Show that every integer $n>=2$ can be written as a product of primes. We allow a product with just one factor.]
  ]

  #block(breakable: false)[
    #activity([6.11])[At the step for 84, use $84=7 times 12$. Which earlier statements can you invoke, and what prime product results? Why would $84=1 times 84$ fail as a proof step?]
  ]

  #pagebreak(weak:true)
  #h3[Breaking a problem into smaller pieces]

  Break a rectangular chocolate bar along a grid line into two rectangles. Each subsequent break acts on just one piece. You may choose any available grid line and may never stack pieces.

  #block(breakable: false)[
    #example("6.12", title: "Counting breaks", solution: [
      *Base case.* One square needs zero breaks.

    *Step.* Assume the result for all rectangular bars with 1 through $k$ squares. Take any bar of $k+1$ squares. The first break gives two rectangles containing $a$ and $b$ squares, where $a+b=k+1$ and $1<=a,b<=k$.

    By the hypothesis their remaining breaks number $a-1$ and $b-1$. Even if we alternate between pieces, each break belongs to just one of these two parts. The total is
    $ 1+(a-1)+(b-1)=a+b-1=k. $
    This is the required count for $k+1$ squares.
    ])[Show that every rectangular bar of $n$ unit squares takes exactly $n-1$ breaks to separate into single squares, however the cuts are chosen.]
  ]

  #block(breakable: false)[
    #activity([6.12])[A student proves the result only for a first break that separates a single square. Explain the gap using a $2 times 3$ bar. Then give a direct proof by counting pieces.]
  ]

  The direct proof counts one change at a time. The strong induction proof follows the two smaller problems created by the first break. Both explain why the shape of the original bar does not affect the answer.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  Our first four pictures suggested a pattern. The border count gave us a reason that applies to every square, however large.

  #squares()

  #panel([A proof in three lines])[
    *Start.* One tile makes a square of area $1^2$.

    *Step.* If the first $k$ borders contain $k^2$ tiles, adding the next $2k+1$ tiles gives $k^2+2k+1=(k+1)^2$.

    *Conclusion.* By induction the first $n$ odd numbers sum to $n^2$ for every integer $n>=1$.
  ]

  When you plan an inductive proof, write the target $P(k+1)$ before you start to calculate. Compare it with the information you are allowed to use.

  - For a sum, separate the last term.
  - For an inequality, check that your new bound reaches the target.
  - For divisibility, expose the old multiple inside the new expression.
  - For a sequence, apply its recurrence before substituting the hypothesis.
  - For a problem that splits into smaller problems, use strong induction and verify that each index lies in the assumed range.

  Finally, trace the first few steps from your base cases. Can you reach every index you have claimed? In Code 6.1, the zero and successor branches account for all natural numbers.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 6]

  State the starting index, the hypothesis and the target in every induction proof. When reviewing a proposed argument, identify the first unsupported step.

  #block(breakable: false)[
    #prompt([6.1])[A sequence starts at $u_1=1$ and satisfies $u_(n+1)=u_n+3$. Write out $P(1)$ and $P(k+1)$ for the claim $P(n)$ that $u_n=3n-2$. Prove the claim.]
  ]

  #block(breakable: false)[
    #prompt([6.2])[A proof establishes $P(2)$ and $P(k) ==> P(k+3)$ for every $k>=2$. List the first four indices reached. Which extra starting cases suffice to cover every integer from 2 onwards?]
  ]

  #block(breakable: false)[
    #prompt([6.3])[Prove $sum_(j=1)^n (3j-1)=(n(3n+1))/2$ for $n>=1$.]
  ]

  #block(breakable: false)[
    #prompt([6.4])[Prove $1+3+3^2+dots+3^n=(3^(n+1)-1)/2$ for $n>=0$, with the sum at 0 understood to be 1.]
  ]

  #block(breakable: false)[
    #prompt([6.5])[Prove $2^n>=n+1$ for every integer $n>=0$. Where does the condition $k>=0$ enter the step?]
  ]

  #block(breakable: false)[
    #prompt([6.6])[Prove that $8 ∣ (3^(2n)-1)$ for every integer $n>=0$.]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Sequences, strong induction and proof analysis]

  #block(breakable: false)[
    #prompt([6.7])[Let $b_0=1$ and $b_(n+1)=3b_n+2$. Prove $b_n=2 times 3^n-1$ for every integer $n>=0$.]
  ]

  #block(breakable: false)[
    #prompt([6.8])[Suppose $y_0=1$ and $y_(n+1)=(y_n+8)/3$. Prove $0<y_n<4$ for $n>=0$. Deduce that the sequence is strictly increasing.]
  ]

  #block(breakable: false)[
    #prompt([6.9])[Let $f_0=0$, $f_1=1$ and $f_(n+2)=f_(n+1)+f_n$. Use strong induction to prove $f_n<=2^n$ for $n>=0$. Explain the need for two starting cases.]
  ]

  #block(breakable: false)[
    #prompt([6.10])[Prove by strong induction that every integer $n>=12$ is a sum of fours and fives. Start by representing 12, 13, 14 and 15.]
  ]

  #block(breakable: false)[
    #prompt([6.11])[A student claims all people in any finite group have the same birthday. A singleton works. In a group of $k+1$, the first $k$ and last $k$ each have a common birthday by hypothesis. The student says the groups overlap. Locate the error.]
  ]

  #block(breakable: false)[
    #prompt([6.12])[A pile of $n>=1$ stones is split into two nonempty piles repeatedly until only singletons remain. Each split of a pile into sizes $a,b$ scores $a b$. Prove by strong induction that the total score is $(n(n-1))/2$.]
  ]

]
