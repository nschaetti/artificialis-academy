#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Existence, Uniqueness and Equivalence]

  I am thinking of a natural number. If I add it to itself, I get ten. You probably know my number already. How much of the puzzle have you solved by writing $5+5=10$?

  You have shown that I could have chosen 5. If you want to say that I *must* have chosen 5, you owe the reader a second argument. Keep these two questions separate as you work through this section.

  #h2[Proving existence]

  #panel([A witness])[
    The statement $exists x in S, P(x)$ says that at least one member of $S$ has property $P$. A *witness* is a particular member that has this property. A constructive proof gives a way to produce such a member and verifies that it works.
  ]

  #block(breakable: false)[
    #example("5.1", title: "The missing number", solution: [
      Choose $n=5$. We have $5 in NN$ and $5+5=10$. Thus $exists n in NN, n+n=10$.
    ])[Prove that there exists a natural number whose double is ten.]
  ]

  Working backwards from $2n=10$ helped us *find* the witness. The proof itself runs forwards from our choice. Even a lucky guess is acceptable once we have checked it.

  #block(breakable: false)[
    #activity([5.1])[Find two different witnesses for “There exists an integer whose square is 25.” How many of them would you need to prove the statement?]
  ]

  #pagebreak(weak:true)
  #h3[Giving a witness in Lean 4]

  Here is the entire argument in Example 5.1 as a formal proof. Read the statement first. Which word in the puzzle tells us what type to use for $n$?

  #code-listing("5.1", title: "Giving a witness", ```lean
  example : ∃ n : Nat, n + n = 10 := by
    exact ⟨5, rfl⟩
  ```)

  #code-line("5.1", 1) declares the goal. The symbol $exists$ means “there exists”, and #raw("Nat") restricts the search to natural numbers. The expression after the comma gives the test our number must pass.

  #code-line("5.1", 2) supplies two pieces of information inside the angle brackets. The first is the number 5. Once Lean has this number, it knows precisely which equality the second piece must prove.

  #chart(2,[Choice of witness],[Required equality],
    [$5$],[$5+5=10$],
    [$4$],[$4+4=10$])

  The proof #raw("rfl") works in the first row because both sides compute to the same natural number. In the second row the left side computes to 8. The same proof would fail. Lean checks our proposed witness here. We chose the number ourselves.

  #block(breakable: false)[
    #activity([5.2])[A reader crosses out “there exists” in Example 5.1 and writes “there exists exactly one”. Which part of the argument remains valid? State the extra claim in words.]
  ]

  #pagebreak(weak:true)
  #h3[A witness that depends on the input]

  If someone hands you two different numbers and asks for a third number between them, you need to see the endpoints before you can make a reliable choice.

  #block(breakable: false)[
    #example("5.2", title: "Between two rational numbers", solution: [
      Take $c=(a+b)/2$. The sum is rational and dividing by 2 preserves rationality. To check the two strict inequalities, calculate the gaps on either side of $c$.
    $ c-a=(b-a)/2, quad b-c=(b-a)/2. $
    Both gaps are positive because $b>a$. Hence $a<c<b$, as required.
    ])[For all rational numbers $a,b$ with $a<b$, prove that there exists a rational $c$ with $a<c<b$.]
  ]

  The same rule works for every pair of endpoints. Its output changes with the input. For example, the pair $0,1$ gives $1/2$, whereas $2,3$ gives $5/2$. No single number lies in both open intervals.

  #block(breakable: false)[
    #activity([5.3])[For each integer $k$, construct an even integer strictly greater than $k$. A friend suggests $2k$. Test this suggestion at $k=-3$ before giving a rule that always works.]
  ]

  Notice what happened to the unsuccessful suggestion. We discarded one rule and found a better one. To prove impossibility we would have to rule out every admissible choice.

  #pagebreak(weak:true)
  #h2[Non-existence and impossibility]

  Change ten in the opening puzzle to eleven. We can try 5, then 6. Their doubles fall on opposite sides of eleven. What lets us stop searching?

  #block(breakable: false)[
    #example("5.3", title: "An impossible double", solution: [
      If such an integer existed, then $11=2n$ would be even. But $11=2 times 5+1$ is odd, a contradiction. Over the rationals, $11/2$ is an admissible witness since $11/2+11/2=11$.
    ])[Prove that no integer $n$ satisfies $n+n=11$. Give a reason why the same conclusion fails over the rationals.]
  ]

  Being even is a *necessary condition* for an integer to be the double of an integer. Checking this one condition rules out every candidate at once. Sometimes the domain is small enough to inspect directly.

  #block(breakable: false)[
    #example("5.4", title: "Two dice and a product", solution: [
      The positive factor pairs of 14, ignoring order, are $(1,14)$ and $(2,7)$. These exhaust the possibilities because the smaller factor is at most $sqrt(14)<4$ and 3 does not divide 14. In each pair one entry exceeds 6. Neither order can give a legal roll.
    ])[Can two ordinary six-sided dice show a product of 14?]
  ]

  #block(breakable: false)[
    #activity([5.4])[Can two ordinary six-sided dice show a product of 20? What about 22? For each answer decide whether one pair is enough evidence.]
  ]

  #pagebreak(weak:true)
  #h3[When a construction fails]

  Imagine fixing the ends of two hinged rods of lengths 2 and 3 to points $A$ and $B$. How far apart can the fixed points be if the free ends must meet at $C$?

  #block(breakable: false)[
    #example("5.5", title: "The limiting position", solution: [
      Suppose $A C=2$, $C B=3$ and $A B=5$. The strict triangle inequality for a non-degenerate triangle gives
    $ 5=A B < A C + C B = 2+3=5, $
    which is impossible. Equality places $C$ on the segment from $A$ to $B$. The three points then enclose no area.
    ])[Can a non-degenerate triangle have sides of lengths 2, 3 and 5?]
  ]

  #align(center,block(width:90mm,height:24mm,{
    place(top+left,line(start:(5mm,10mm),end:(85mm,10mm),stroke:1pt+ink))
    for (x,t) in ((5,[A]),(37,[C]),(85,[B])) {
      place(top+left,dx:x*1mm-1mm,dy:9mm,circle(radius:1mm,fill:ink))
      place(top+left,dx:x*1mm-1.4mm,dy:13mm,t)
    }
    place(top+left,dx:20mm,dy:3mm,[2])
    place(top+left,dx:60mm,dy:3mm,[3])
  }))

  #block(breakable: false)[
    #activity([5.5])[Two rods have lengths 4 and 7. Explain why fixed points 12 units apart are impossible and why a separation of 11 units still fails to give a non-degenerate triangle.]
  ]

  A failed drawing might be the result of an inaccurate ruler. The inequality explains why even a perfectly accurate construction would fail.

  #pagebreak(weak:true)
  #h2[Proving uniqueness]

  The symbol $exists! x in S, P(x)$ means that exactly one member of $S$ satisfies $P$. The exclamation mark adds a second obligation.

  #chart(3,[Number of solutions],[At least one],[At most one],
    [0],[No],[Yes],
    [1],[Yes],[Yes],
    [2 or more],[Yes],[No])

  Read the first row carefully. If there are no solutions, there certainly cannot be two different ones. A proof of “at most one” may therefore succeed even when the original problem has no solution.

  #block(breakable: false)[
    #example("5.6", title: "Finishing the opening puzzle", solution: [
      *Existence.* We have already checked that 5 works.

    *Uniqueness.* Suppose $u$ and $v$ are any two natural numbers satisfying the condition. Then
    $ 2u=10=2v. $
    Dividing by 2 gives $u=v$. Thus any two solutions coincide. Since 5 is a solution, it is the only one.
    ])[Prove that exactly one natural number has double ten.]
  ]

  The phrase “any two” allows $u$ and $v$ to be equal from the start. We give them different names so that we can reason about them independently.

  #block(breakable: false)[
    #activity([5.6])[Replace 10 by 11 in the uniqueness paragraph of Example 5.6. Which steps still work? Explain the result using the first row of the table.]
  ]

  #pagebreak(weak:true)
  #h3[Locating a point uniquely]

  There is another way to organise uniqueness. Once we have a witness, we can compare every candidate directly with it. The word “every” is doing essential work here.

  #block(breakable: false)[
    #example("5.7", title: "Equidistant from two endpoints", solution: [
      Measure distance along the segment from $A$, so that $A$ has coordinate 0 and $B$ has coordinate $L>0$.

    *Existence.* The point at $L/2$ lies on the segment. Its distances from the endpoints are $L/2$ and $L-L/2=L/2$.

    *Uniqueness.* Let any point on the segment have coordinate $t$. Its two distances are $t$ and $L-t$. If they are equal, $t=L-t$, so $t=L/2$. This is precisely the point already constructed.
    ])[Let $A$ and $B$ be distinct points in the plane. Prove that exactly one point *on the segment* $A B$ is equally distant from $A$ and $B$.]
  ]

  The condition that the point lies on the segment allowed us to write the two distances using just one coordinate.

  #block(breakable: false)[
    #activity([5.7])[Take $A=(-2,0)$ and $B=(2,0)$. Remove the words “on the segment” from the claim. Find two points that now qualify and explain which part of the claim survives.]
  ]

  #pagebreak(weak:true)
  #h2[Proving equivalences]

  Which integers can appear as the answer when we double an integer? In Example 5.3 we ruled out 11 because it is odd. Could there also be an even number that we cannot reach?

  #panel([Two directions])[
    $P <=> Q$ means “$P$ if and only if $Q$”. Prove $P ==> Q$ to show that $Q$ is necessary for $P$. Prove $Q ==> P$ to show that $Q$ is sufficient for $P$.
  ]

  #block(breakable: false)[
    #example("5.8", title: "Which targets can we reach?", solution: [
      *Forward.* Assume there is an integer solution $n$. Then $m=2n$, so $m$ is even.

    *Reverse.* Assume $m$ is even. By definition $m=2k$ for some integer $k$. Choose $n=k$. Then $n+n=2k=m$, which proves existence.
    ])[Let $m$ be an integer. Show that the equation $n+n=m$ has an integer solution if and only if $m$ is even.]
  ]

  In the forward direction we receive a witness. In the reverse direction we have to supply one. The same equality appears in both arguments, but the information we start with changes.

  #block(breakable: false)[
    #activity([5.8])[Strengthen Example 5.8 by replacing “an integer solution” with “exactly one integer solution”. What must be added, and in which direction?]
  ]

  #pagebreak(weak:true)
  #h3[Reusing a result in one direction]

  Sometimes one half of an equivalence is a result that you have already proved. Label the directions before deciding which one needs work.

  #block(breakable: false)[
    #example("5.9", title: "Reading parity from a square", solution: [
      *Forward.* If $n=2k$ with $k$ an integer, then $n^2=2(2k^2)$ is even.

    *Reverse.* By Example 4.3, if $n^2$ is even then $n$ is even. Recall the reason. An odd $n$ would have an odd square.

    The two implications establish the equivalence.
    ])[Show that for every integer $n$, $n$ is even if and only if $n^2$ is even.]
  ]

  #block(breakable: false)[
    #activity([5.9])[A student writes “$n$ is divisible by 4 if and only if $n^2$ is divisible by 4” and calculates $(4k)^2=4(4k^2)$. Which direction is complete? Settle the other direction.]
  ]

  #pagebreak(weak:true)
  #h3[An equivalence about sets]

  To prove a statement about all members of a set, choose an arbitrary member. When proving equality of sets, remember to account for membership in both directions.

  #block(breakable: false)[
    #example("5.10", title: "When does an intersection leave a set unchanged?", solution: [
      *Forward.* Assume $A inter B=A$. Take any $x in A$. By the equality, $x in A inter B$, so $x in B$. Thus $A subset.eq B$.

    *Reverse.* Assume $A subset.eq B$. Any member of $A inter B$ belongs to $A$. Conversely, any member of $A$ belongs to $B$ by the assumption, hence to $A inter B$. Both inclusions hold, giving $A inter B=A$.
    ])[For sets $A$ and $B$, prove $A inter B=A <=> A subset.eq B$.]
  ]

  There are two levels to this proof. The equivalence has two implications. Inside the second implication the set equality itself requires two inclusions.

  #block(breakable: false)[
    #activity([5.10])[For the same sets prove $A union B=B <=> A subset.eq B$. Identify the inclusion that holds without any assumption.]
  ]

  #pagebreak(weak:true)
  #h2[Disproving mathematical statements]

  Before looking for a counterexample, write down what failure would mean. In particular, “there is no solution” and “there is no unique solution” allow different possibilities.

  #chart(2,[Claim],[What would disprove it?],
    [$forall x in S, P(x)$],[One member failing $P$],
    [$exists x in S, P(x)$],[Every member failing $P$],
    [$exists! x in S, P(x)$],[Zero or at least two solutions],
    [$P ==> Q$],[$P$ true and $Q$ false])

  #block(breakable: false)[
    #example("5.11", title: "Two ways to lose a unique solution", solution: [
      Take $a=-1$. Every real square is non-negative, so there is no solution.

    Alternatively, take $a=1$. Both $1$ and $-1$ satisfy the equation and they are distinct. Either choice of $a$ refutes the universal claim.
    ])[Disprove “For every real $a$, there exists exactly one real $x$ with $x^2=a$” in two different ways.]
  ]

  At $a=0$ the equation really does have a unique real solution. The negation of “for every $a$” requires just one bad input.

  #block(breakable: false)[
    #activity([5.11])[Negate “For every integer $m$ there is an integer $n$ with $3n=m$.” Prove the negation. Would checking only $n=0$ and $n=1$ suffice without further reasoning?]
  ]

  #pagebreak(weak:true)
  #h3[A failed argument and a false claim]

  Suppose you find a mistake in a proof. You have learned something definite about that argument. To decide the truth of the statement, you may still need a different argument.

  #block(breakable: false)[
    #example("5.12", title: "Inspecting a proposed witness", solution: [
      For $x=1/2$ the choice gives $y=-1/2$, which is inadmissible. This disproves the assertion that the proposed rule always works.

    The original claim allows any suitable $y$. Choose $y=x/2$ instead. Since $x>0$, we have $0<x/2<x$. This proves the original claim for all positive $x$.
    ])[A student claims that for every positive real $x$ there is a positive real $y$ with $y<x$. The student chooses $y=x-1$. Does $x=1/2$ disprove the claim?]
  ]

  #block(breakable: false)[
    #activity([5.12])[Repeat the question over the positive integers. Find a counterexample to the statement itself. Explain why the repair in Example 5.12 cannot work for that input.]
  ]

  Compare the two failures. At $x=1/2$ the proposed rule failed but another choice was available. At the integer $x=1$ every admissible choice fails. That difference is exactly what the quantifiers express.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  Return to the opening puzzle. We can now answer a whole family of questions at once. For an integer target $m$, the equation
  $ n+n=m $
  has exactly one integer solution if and only if $m$ is even.

  #panel([Reconstructing the proof])[
    *Necessity.* If a solution exists, $m$ is twice an integer.

    *Existence.* If $m$ is even, write $m=2k$ for some integer $k$. The witness $n=k$ works.

    *Uniqueness.* Any other candidate $u$ must satisfy $2u=2k$, which forces $u=k$.
  ]

  Code 5.1 checks the existence step for the particular target 10. The full result also explains why 11 is impossible and why 10 permits no second answer.

  When reading a proof, ask what the author had to supply.

  - For *existence*, check the domain and every property of the proposed witness. The witness may depend on earlier choices.
  - For *non-existence*, check that the argument excludes all admissible objects.
  - For *unique existence*, look for both “at least one” and “at most one”.
  - For an *equivalence*, identify the hypothesis in each direction.
  - For a *disproof*, compare the evidence with the precise negation of the claim.

  A mistake in a proof leaves the claim unsettled by that proof. Look for a repair or an argument establishing the negation.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 5]

  Give reasons for each answer. Whenever you construct a witness, check explicitly that it belongs to the required domain.

  #block(breakable: false)[
    #prompt([5.1])[Find an integer $n$ with $-4<n<0$ and $n^2>5$. Does your witness establish uniqueness? Decide the uniqueness question separately.]
  ]

  #block(breakable: false)[
    #prompt([5.2])[Given any real $x>0$, construct a real $y$ with $x<y<2x$. Explain why a single fixed $y$ cannot work for all $x$.]
  ]

  #block(breakable: false)[
    #prompt([5.3])[Prove that no integer $k$ satisfies $6k+4=15$. Does the equation have a rational solution?]
  ]

  #block(breakable: false)[
    #prompt([5.4])[Can three sides of integer lengths form a non-degenerate triangle of perimeter 16 if the longest side is 8? Justify your answer.]
  ]

  #block(breakable: false)[
    #prompt([5.5])[Prove that for every real $b$ there is exactly one real $x$ satisfying $3x-2=b$. Label the two parts of the proof.]
  ]

  #block(breakable: false)[
    #prompt([5.6])[A student proves that any two solutions of $5n=2$ must agree and concludes that there is exactly one integer solution. Assess the reasoning.]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Equivalences and disproofs]

  #block(breakable: false)[
    #prompt([5.7])[Prove that an integer $n$ is odd if and only if $n+1$ is even. Indicate which direction shows that evenness of $n+1$ is sufficient for oddness of $n$.]
  ]

  #block(breakable: false)[
    #prompt([5.8])[For real $x$, a student claims $x^2=9 <=> x=3$. Decide each direction and repair the equivalence without changing the domain.]
  ]

  #block(breakable: false)[
    #prompt([5.9])[Let $A,B$ be sets. Prove that $A inter B$ is empty if and only if every member of $A$ lies outside $B$.]
  ]

  #block(breakable: false)[
    #prompt([5.10])[Negate “There is a real number smaller than every positive real number.” Is the negation true? Explain.]
  ]

  #block(breakable: false)[
    #prompt([5.11])[Disprove “If the product of two integers is divisible by 6, at least one factor is divisible by 6.” Then decide the converse.]
  ]

  #block(breakable: false)[
    #prompt([5.12])[For which real values of $a$ does $a x=a$ have exactly one real solution $x$? Prove your answer as an equivalence.]
  ]

]
