#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#let areas(a,b)=align(center,grid(columns:(a,b),rows:(a,b),align:center+horizon,stroke:0.6pt+ink,
  grid.cell(fill:pale)[$a^2$],grid.cell(fill:rgb("#fce2c7"))[$a b$],
  grid.cell(fill:rgb("#fce2c7"))[$a b$],grid.cell(fill:pale)[$b^2$]))
#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Direct Proof]

  In Section 1 we saw that the square of an odd integer is odd. Here is a more demanding claim. If $n$ is odd, then $n^2-1$ is divisible by 4. Knowing that $n^2$ is odd tells us that $n^2-1$ is even. Where could a second factor of 2 come from?

  #h2[The structure of a direct proof]

  #definition("Direct proof")[
    To prove an implication $P ==> Q$ directly, assume $P$ and deduce $Q$ using definitions and established results. For a universal claim, begin with an arbitrary object in the stated domain. Use only properties guaranteed by the assumptions.
  ]

  Before doing any algebra, write the hypothesis and the target in a form you can work with.

  #chart(2,[What is given?],[What must we produce?],
    [$n=2k+1$ for some $k in ZZ$],[$n^2-1=4t$ for some $t in ZZ$])

  #block(breakable: false)[
    #example("2.1", title: "Finding the missing factor", solution: [
      Let $n$ be an arbitrary odd integer. Then $n=2k+1$ for some integer $k$. Substituting and expanding gives
    $ n^2-1=(2k+1)^2-1=4k^2+4k=4(k^2+k). $
    Since $k^2+k$ is an integer, this is a multiple of 4, as required.
    ])[Prove that $4 ∣ (n^2-1)$ for every odd integer $n$.]
  ]

  #block(breakable: false)[
    #activity([2.1])[Keep the same hypothesis. Prove that $n^2+3$ is divisible by 4. Give the integer that plays the role of $t$. Can you reuse the result above?]
  ]

  #pagebreak(weak:true)
  #h3[Planning backwards and writing forwards]

  Suppose you want to prove that a number is a multiple of 12. Writing “I need $12t$ for some integer $t$” can guide your search. Writing “Let the number be $12t$” would already assume what you have to establish.

  #block(breakable: false)[
    #example("2.2", title: "A useful line of rough work", solution: [
      *Plan.* We want to find a factor of 12 in $a^2-b^2$. The identity $a^2-b^2=(a-b)(a+b)$ exposes the expression in the hypothesis.

    *Proof.* Since $12 ∣ (a-b)$, there is an integer $k$ such that $a-b=12k$. Hence
    $ a^2-b^2=(a-b)(a+b)=12(k(a+b)). $
    The number $k(a+b)$ is an integer. Therefore $12 ∣ (a^2-b^2)$.
    ])[For integers $a,b$, suppose that $12 ∣ (a-b)$. Prove that $12 ∣ (a^2-b^2)$. How might the conclusion suggest a first step?]
  ]

  #block(breakable: false)[
    #activity([2.2])[Suppose $a,b$ are integers and $5 ∣ (a+b)$. Write one sentence of planning, then a direct proof that $5 ∣ (a^2-b^2)$. Which factor supplies the multiple this time?]
  ]

  #panel([Why the method works])[
    Imagine a reader choosing any objects satisfying the hypotheses. Each justified step preserves truth for that choice. If the final statement is the required conclusion, the reader has no choice of admissible objects for which the argument fails.
  ]

  #pagebreak(weak:true)
  #h2[Proofs using elementary number properties]

  An integer is even if it has the form $2r$ and odd if it has the form $2r+1$, where $r$ is an integer. Separate objects usually need separate letters. This lets each object vary freely within its own restrictions.

  #block(breakable: false)[
    #example("2.3", title: "One even integer and one odd integer", solution: [
      Let $a=2r$ and $b=2s+1$ for integers $r,s$. The sum is
    $ a+b=2r+2s+1=2(r+s)+1. $
    Since $r+s$ is an integer, the sum is odd. For the product,
    $ a b=(2r)b=2(r b). $
    The multiplier $r b$ is an integer, so the product is even. This second argument works for every integer $b$.
    ])[Prove that their sum is odd and their product is even. How much of the hypothesis does each proof use?]
  ]

  #block(breakable: false)[
    #activity([2.3])[For odd integers $a,b$, prove that $a b$ is odd. Use this result to show that the product of three odd integers is odd without expanding three brackets.]
  ]

  Notice how a finished proof can suggest a stronger theorem. If a hypothesis did no work, remove it and read the proof again. Check especially the domain. The even-product argument still needs $b$ to be an integer. For example, $2 times 1/2=1$.

  #pagebreak(weak:true)
  #h3[Carrying a divisor through a calculation]

  For integers $a$ and $d$ with $d!=0$, the notation $d ∣ a$ means that $a=d r$ for some integer $r$. The divisor may be fixed while the multiplier changes.

  #block(breakable: false)[
    #example("2.4", title: "One proof for many expressions", solution: [
      Take arbitrary integers $u,v$. The hypotheses give integers $r,s$ with $a=d r$ and $b=d s$. Using distributivity,
    $ u a+v b=u d r+v d s=d(u r+v s). $
    Both products and their sum are integers. Thus $d ∣ (u a+v b)$.
    ])[Let $d$ be a non-zero integer dividing both $a$ and $b$. Prove that $d$ divides $u a+v b$ for all integers $u,v$.]
  ]

  An expression such as $u a+v b$ is called an *integer linear combination* of $a$ and $b$. Negative coefficients allow subtraction. For instance, taking $u=1$ and $v=-1$ gives $d ∣ (a-b)$.

  #block(breakable: false)[
    #activity([2.4])[Every positive common divisor of 35 and 22 divides 1. Prove this claim using the previous example. Compare the multiples $8 times 22$ and $5 times 35$.]
  ]

  #panel([A check on the last line])[
    Factoring out $d$ is only part of the task. Every real number can be written as $d$ times a real number when $d!=0$. What matters here is that the remaining factor is an integer.
  ]

  #pagebreak(weak:true)
  #h2[Algebraic proofs]

  An identity asserts that two expressions agree throughout a specified domain. One direct approach is to start with one expression and transform it into the other using equalities already known to hold.

  #areas(26mm,14mm)

  #block(breakable: false)[
    #example("2.5", title: "What does the picture assume?", solution: [
      For positive lengths, the four areas fill the square of side $a+b$. The two rectangles each contribute $a b$. For arbitrary real numbers, distributivity gives
    $ (a+b)^2=(a+b)(a+b)=a^2+a b+b a+b^2. $
    Since $a b=b a$, the middle terms sum to $2a b$. This argument also covers zero and negative inputs.
    ])[For real numbers $a,b$, prove that $(a+b)^2=a^2+2a b+b^2$. What part of this statement is explained by the diagram?]
  ]

  #block(breakable: false)[
    #activity([2.5])[Prove $(a+b)^2+(a-b)^2=2(a^2+b^2)$ for real $a,b$. Explain which two terms cancel. Is a separate proof required for $b<0$?]
  ]

  The picture suggests where the coefficient 2 comes from. The stated domain determines whether we can use the area argument on its own.

  #pagebreak(weak:true)
  #h3[Proving an inequality by studying the difference]

  To show that $L>=R$ for real expressions $L,R$, it suffices to show that $L-R>=0$. This shifts the search towards expressions whose sign we know, especially squares.

  #block(breakable: false)[
    #example("2.6", title: "How large can the product be?", solution: [
      The difference between the two sides is
    $ a^2+b^2-2a b=(a-b)^2. $
    Every real square is non-negative, so adding $2a b$ to both sides of $(a-b)^2>=0$ proves the claim. The difference is zero exactly when $a-b=0$, that is, when $a=b$.
    ])[Prove that $a^2+b^2>=2a b$ for all real $a,b$. Find exactly when equality holds.]
  ]

  #block(breakable: false)[
    #activity([2.6])[Prove that $x^2+6x+11>=2$ for every real $x$. Show that no larger constant can replace 2 while keeping the claim true for every $x$.]
  ]

  Equality often reveals something about the original question. Suppose $a+b=10$. Then
  $ 100=(a+b)^2=a^2+2a b+b^2>=4a b. $
  Consequently $a b<=25$. Equality requires $a=b$ and the sum is 10, so $a=b=5$ attains the bound. We have shown both that no product is larger and that 25 is possible.

  #pagebreak(weak:true)
  #h3[Keeping track of the domain]

  Dividing an inequality requires two checks. Is the divisor non-zero? If so, which sign does it have? A positive divisor preserves the direction. A negative divisor reverses it.

  #block(breakable: false)[
    #example("2.7", title: "A reciprocal inequality", solution: [
      Let $x>0$. Subtracting the proposed lower bound gives
    $ x+1/x-2=frac(x^2-2x+1,x)=frac((x-1)^2,x). $
    The numerator is non-negative and the denominator positive, so the fraction is non-negative. Equality holds at $x=1$. At zero the expression is undefined. At $x=-1$ its value is $-2$, so allowing all non-zero reals would give a false claim.
    ])[Prove that $x+1/x>=2$ for every positive real number $x$. Explain why the condition $x>0$ belongs in the statement.]
  ]

  #block(breakable: false)[
    #activity([2.7])[For positive real numbers $a,b$, prove $a/b+b/a>=2$. Identify where positivity is used and find the equality condition.]
  ]

  #panel([A restriction can survive simplification])[
    For $x!=1$, factoring gives $(x^2-1)/(x-1)=x+1$. The simplified expression has a value at 1, but the original quotient still has none. Keep the restriction beside the equality throughout the proof.
  ]

  #pagebreak(weak:true)
  #h2[Proofs involving sets]

  For a divisibility claim we looked for an integer multiplier. For an inclusion we have a different target. We must show that membership of one set forces membership of another.

  #definition("Proving inclusion")[
    To prove $S subset.eq T$, let $x$ be an arbitrary element of $S$. Use the meaning of $x in S$ to deduce $x in T$. The implication must hold for every $x$ in the universe under discussion.
  ]

  #block(breakable: false)[
    #example("2.8", title: "Intersecting with a fixed set", solution: [
      Let $x in A inter C$. By definition, $x in A$ and $x in C$. The hypothesis $A subset.eq B$ now gives $x in B$. Keeping the other fact, $x in C$, we obtain $x in B inter C$. Since $x$ was arbitrary, the inclusion follows.
    ])[Suppose $A subset.eq B$ and let $C$ be any set. Prove that $A inter C subset.eq B inter C$.]
  ]

  The proof used two pieces of information about $x$. One changed through the hypothesis. The other stayed available until we needed to put the two pieces together.

  #block(breakable: false)[
    #activity([2.8])[Suppose $A subset.eq B$ and $C subset.eq D$. Prove $A inter C subset.eq B inter D$. What happens if $A inter C$ is empty?]
  ]

  An arbitrary-element proof makes a conditional statement about any candidate $x$. It does not require us to produce an element of the starting set.

  #pagebreak(weak:true)
  #h3[Two inclusions for one equality]

  Two sets are equal when they have precisely the same elements. A useful way to organise the proof is to write two short arguments, reversing the roles of the sets in the second.

  #chart(2,[Membership],[Logical reading],
    [$x in A inter B$],[$x in A$ and $x in B$],
    [$x in A union B$],[$x in A$ or $x in B$],
    [$x in A without B$],[$x in A$ and $x in.not B$])

  #block(breakable: false)[
    #example("2.9", title: "Removing a union", solution: [
      *First inclusion.* Let $x in A without (B union C)$. Then $x in A$ and $x$ belongs to neither $B$ nor $C$. Thus $x in A without B$ and $x in A without C$, giving membership of the right side.

    *Reverse inclusion.* Let $x$ belong to the right side. Membership of $A without B$ gives $x in A$ and $x in.not B$. Membership of $A without C$ gives $x in.not C$ as well. Thus $x in.not (B union C)$, and $x in A without (B union C)$. The two inclusions establish equality.
    ])[Prove $A without (B union C)=(A without B) inter (A without C)$.]
  ]

  #block(breakable: false)[
    #activity([2.9])[Prove $(A inter B) without C=A inter (B without C)$ by mutual inclusion. Which three facts about an element occur on both sides?]
  ]

  In the example the logical step was the same one we used in Unit 1. To say that an element is outside a union is to say that it is outside each of the two sets.

  #pagebreak(weak:true)
  #h2[Proofs involving functions]

  Consider a machine that takes a non-negative real number $x$, squares it and adds 1. Given only the output, could we recover the input? There are two separate questions. Could two inputs produce the same output? Can every proposed output actually occur?

  #definition("Injectivity")[
    A function $f:A arrow.r B$ is injective if for all $u,v in A$, the equality $f(u)=f(v)$ implies $u=v$.
  ]

  #block(breakable: false)[
    #example("2.10", title: "Can two inputs agree in output?", solution: [
      For every allowed input $x$, $x^2+1>=1$, so the output lies in the stated codomain. Take $u,v>=0$ and suppose $f(u)=f(v)$. Subtracting 1 gives $u^2=v^2$. Taking non-negative square roots gives $|u|=|v|$. Both inputs are non-negative, so $u=v$. This proves injectivity.
    ])[Prove that $f:[0,infinity) arrow.r [1,infinity)$ given by $f(x)=x^2+1$ is injective.]
  ]

  #block(breakable: false)[
    #activity([2.10])[Change the domain to all real numbers while keeping the same formula and codomain. Show that the new function fails to be injective. Which line of the proof can no longer be justified?]
  ]

  #panel([Start with the right equality])[
    If you begin by assuming $u=v$, then $f(u)=f(v)$ follows for every function. Injectivity asks for the reverse implication. Begin with equal outputs and account for any ambiguity when recovering the inputs.
  ]

  #pagebreak(weak:true)
  #h3[Reaching every target and checking an inverse]

  #definition("Surjectivity")[
    A function $f:A arrow.r B$ is surjective if for each $y in B$ there exists an $x in A$ with $f(x)=y$. The element $x$ is called a preimage of $y$.
  ]

  Return to $f:[0,infinity) arrow.r [1,infinity)$ with $f(x)=x^2+1$. To discover a possible input, solve $x^2+1=y$ with $x>=0$. This suggests $x=sqrt(y-1)$. We must still show that this choice works for every target in the codomain.

  #block(breakable: false)[
    #example("2.11", title: "Does the reverse machine work?", solution: [
      Let $y>=1$. Then $y-1>=0$, so $g(y)$ exists and belongs to $[0,infinity)$. We have
    $ f(g(y))=(sqrt(y-1))^2+1=y. $
    Thus every target has a preimage. In the other direction, for $x>=0$,
    $ g(f(x))=sqrt(x^2+1-1)=|x|=x. $
    Both compositions return their starting values on the required domains, proving the inverse relationship.
    ])[Prove that $f$ is surjective and that $g(y)=sqrt(y-1)$ defines its inverse on $[1,infinity)$.]
  ]

  #block(breakable: false)[
    #activity([2.11])[Let $h:RR arrow.r [1,infinity)$ have the same formula $h(x)=x^2+1$. Does $h(g(y))=y$ still hold? Calculate $g(h(-2))$. Explain why checking just one composition can mislead us.]
  ]

  #pagebreak(weak:true)
  #h3[Proving that a function is increasing]

  A graph can suggest that a function rises throughout an interval. A direct proof must compare two arbitrary inputs, including pairs very close together and pairs beyond the edge of the graph.

  #definition("Strict increase")[
    A real-valued function $f$ is strictly increasing on an interval $I$ if for every $u,v in I$ with $u<v$, we have $f(u)<f(v)$.
  ]

  #block(breakable: false)[
    #example("2.12", title: "Comparing two outputs", solution: [
      Let $0<=u<v$. Consider the difference
    $ f(v)-f(u)=v^2-u^2=(v-u)(v+u). $
    The first factor is positive because $v>u$. The second is positive because $v>0$ and $u>=0$. Their product is positive, giving $f(v)>f(u)$. When $u=0$, both factors equal the positive number $v$.
    ])[Prove that $f(x)=x^2+1$ is strictly increasing on $[0,infinity)$. Explain why the proof still works when the smaller input is zero.]
  ]

  #block(breakable: false)[
    #activity([2.12])[Let $h(x)=1/(x+1)$ on $[0,infinity)$. Prove that $h$ is strictly decreasing. Start with $0<=u<v$ and determine the sign of $h(v)-h(u)$.]
  ]

  Recall the factorisation in the proof about divisibility by 12. Here the same identity lets us read off a sign. In both proofs, the choice to factor came from asking which information the hypotheses supplied and how the conclusion could use it.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 2]

  A direct proof begins with the given hypotheses and derives the conclusion for arbitrary admissible objects. During planning, inspect the conclusion to see what form of evidence will establish it.

  #chart(2,[Goal],[What to establish],
    [$d ∣ m$],[$m=d k$ for an integer $k$],
    [$L>=R$],[$L-R>=0$],
    [$S subset.eq T$],[Every element of $S$ belongs to $T$],
    [$S=T$],[Both inclusions],
    [Injectivity],[Equal outputs force equal inputs],
    [Surjectivity],[Each target has an allowed preimage],
    [Inverse functions],[Both compositions act as identities],
    [Strict increase],[$u<v$ implies $f(u)<f(v)$])

  *Use the definitions.* Give independent objects their own names. When expressing two arbitrary odd integers, use $2r+1$ and $2s+1$. The letters may have equal values, but nothing forces them to agree.

  *Justify each transformation.* Keep track of signs when handling inequalities and preserve restrictions when cancelling factors. State why an expression is an integer or why a proposed input lies in the required domain.

  *Read the final line against the original claim.* Make sure the argument has proved the correct implication, reached every required target and used only the available assumptions.

  #panel([Where a proof can split])[
    For odd $n$ we proved that $4 ∣ (n^2-1)$. For even $n=2k$, we have $n^2=4k^2$. Together these facts show that every integer square leaves remainder 0 or 1 on division by 4. Section 3 examines how to split a problem into cases and show that together they cover every possibility.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 2]

  Write complete proofs. For each claim, make clear where you use the hypotheses and why your last step establishes the conclusion.

  #block(breakable: false)[
    #prompt([2.1])[Prove that if $n$ is an odd integer, then $n^2+7$ is divisible by 8. You may use the result from Section 1 that the product of consecutive integers is even.]
  ]

  #block(breakable: false)[
    #prompt([2.2])[Prove that the sum of any three consecutive odd integers is three times an odd integer. Identify that integer.]
  ]

  #block(breakable: false)[
    #prompt([2.3])[Suppose $a,b,c$ are non-zero integers with $a ∣ b$ and $b ∣ c$. Prove $a ∣ c$. Which of the three integers is the divisor in the conclusion?]
  ]

  #block(breakable: false)[
    #prompt([2.4])[For integers $a,b$, suppose 7 divides $2a+b$ and $a-3b$. Prove that 7 divides $5a+6b$. Check your choice of coefficients carefully.]
  ]

  #block(breakable: false)[
    #prompt([2.5])[Prove $(a+b)^2-(a-b)^2=4a b$ for all real numbers $a,b$. Give a second proof using the difference of two squares.]
  ]

  #block(breakable: false)[
    #prompt([2.6])[Show that $x(8-x)<=16$ for all real $x$. Determine all inputs at which the upper bound is attained.]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Sets, functions and domains]

  #block(breakable: false)[
    #prompt([2.7])[Let $A subset.eq B$ and let $C$ be any set. Prove $C without B subset.eq C without A$. Explain why the order of $A$ and $B$ changes.]
  ]

  #block(breakable: false)[
    #prompt([2.8])[Prove $A inter (B inter C)=(A inter B) inter C$ by mutual inclusion. Write out the membership details in both directions.]
  ]

  #block(breakable: false)[
    #prompt([2.9])[Prove that $f:RR arrow.r RR$, $f(x)=3x-5$, is injective and surjective. Give an inverse and check both compositions.]
  ]

  #block(breakable: false)[
    #prompt([2.10])[Consider $g:ZZ arrow.r ZZ$, $g(n)=3n-5$. Does the same injectivity argument work? Decide whether $g$ is surjective. Identify the exact line of the previous proof that needs reconsideration.]
  ]

  #block(breakable: false)[
    #prompt([2.11])[Prove that $p(x)=x^2+2x$ is strictly increasing on $[-1,infinity)$. Explain why the second factor of the difference is strictly positive even when the first input is $-1$.]
  ]

  #block(breakable: false)[
    #prompt([2.12])[Let $f:A arrow.r B$ and $g:B arrow.r C$ be injective. Prove directly that the function $h:A arrow.r C$ defined by $h(x)=g(f(x))$ is injective. In which order do you use the two hypotheses?]
  ]

]
