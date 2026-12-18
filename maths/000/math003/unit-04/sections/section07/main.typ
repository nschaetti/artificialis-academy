#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))

#let border()=align(center,block(width:115mm,height:49mm,{
  let gold=rgb("#ffdfb8")
  for (x,y,w,h,c) in ((7,5,36,12,gold),(7,17,24,24,pale),(31,17,12,24,gold),(52,17,36,12,gold),(88,17,24,12,gold)) {
    place(top+left,dx:x*1mm,dy:y*1mm,rect(width:w*1mm,height:h*1mm,fill:c,stroke:0.7pt+ink))
  }
  for (x,y,t) in ((24,0,[$a$]),(2,27,[$b$]),(17,27,[$b^2$]),(21,9,[I]),(35,27,[II]),(68,21,[I]),(98,21,[II]),(68,31,[$a$]),(99,31,[$b$]),(76,11,[$a-b$])) {
    place(top+left,dx:x*1mm,dy:y*1mm,t)
  }
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Constructing and Communicating Mathematical Proofs]

  The machine from the introduction is back. For a non-negative integer $n$ it returns
  $ f(n)=n^2+n+41. $
  Your friend has written two labels for the machine. One reads “Always prime” and the other “Always odd”. You have room for just one label. Which would you keep, and what would you write underneath to convince a visitor?

  #h2[Analysing the statement to be proved]

  Before calculating, separate the information you are given from the information you must supply. In particular, who gets to choose the input?

  #block(breakable: false)[
    #example("7.1", title: "Reading the two labels", solution: [
      Both claims concern *every* integer $n>=0$. The first says $f(n)$ is prime. We may choose one input to refute it. At $n=40$ we get $40 times 41+41=41^2$, a composite number.

    For the second claim, take an arbitrary allowed $n$. The definition of odd tells us the target. We must exhibit an integer $q$, possibly depending on $n$, such that $f(n)=2q+1$.
    ])[Express the two claims precisely. Decide what would count as evidence against the first and what would establish the second.]
  ]

  #block(breakable: false)[
    #activity([7.1])[A visitor interprets the second label as “There is one integer $q$ such that $f(n)=2q+1$ for every input $n$.” Use two inputs to refute that reading. State the correct order of the quantifiers.]
  ]

  #pagebreak(weak:true)
  #h2[Selecting a proof strategy]

  You could try induction because the inputs start at zero. You could also split the input into even and odd cases. Before doing either, look at what happens when you factor the part of the formula that depends on $n$.

  #block(breakable: false)[
    #example("7.2", title: "Writing the label", solution: [
      The expression $n^2+n$ factors as $n(n+1)$. One of two consecutive integers is even. Thus $n(n+1)=2r$ for some integer $r$, and
    $ f(n)=2r+41=2(r+20)+1. $
    The integer $r+20$ is the required witness.

    *For the visitor.* The machine multiplies two consecutive numbers, giving an even number. Adding 41 makes it odd.
    ])[Prove that the output is odd for every allowed input. Give a short explanation that fits below the label.]
  ]

  The short version works for a reader who already knows the parity rules. The longer version shows exactly how to build the witness requested in Example 7.1.

  #panel([Questions to ask before choosing a method])[
    Can I reach the definition directly? Do the assumptions split into a few cases? Would denying the conclusion give useful information for a contrapositive or a contradiction?

    If I need an object, can I construct it? If I know the answer at one index, can I obtain the next? If the claim looks doubtful, what would a counterexample have to satisfy?
  ]

  #block(breakable: false)[
    #activity([7.2])[Replace 41 by an arbitrary integer $c$. Find a necessary and sufficient condition on $c$ for every output to be odd. Which input makes necessity immediate?]
  ]

  #pagebreak(weak:true)
  #h2[Developing a proof]

  A second puzzle asks whether every odd integer greater than 1 is the difference of the squares of two consecutive positive integers. The definition of odd gives us a place to start. The phrase “consecutive positive integers” tells us what the answer must look like.

  #chart(3,[Target],[Difference],[Smaller integer],
    [$3$],[$2^2-1^2$],[$1$],
    [$5$],[$3^2-2^2$],[$2$],
    [$7$],[$4^2-3^2$],[$3$],
    [$9$],[$5^2-4^2$],[$4$])

  #block(breakable: false)[
    #example("7.3", title: "Working backwards on scrap paper", solution: [
      Call the smaller integer $t$. If the construction works, we must have
    $ m=(t+1)^2-t^2=2t+1. $
    Solving for $t$ suggests $t=(m-1)/2$. Oddness of $m$ should make this an integer. The restriction $m>1$ should make it positive. Finally, we must check that our proposed pair gives the required difference.
    ])[Given an odd integer $m>1$, find a candidate for the smaller integer. Identify the checks the proof must contain.]
  ]

  Notice the word “if” in the solution. We temporarily imagined that the task was complete in order to discover a candidate. In the written proof we will start with the given $m$ and actually construct the pair.

  #block(breakable: false)[
    #activity([7.3])[Try the same construction with $m=1$ and $m=8$. In each case identify the precise condition that fails. How could you change the problem to admit 1?]
  ]

  #pagebreak(weak:true)
  #h2[Writing a mathematical proof]

  Here is a line from a notebook.
  #panel([Draft])[
    “Take $k$. It gives $2k+1$ after expanding. This is odd, so it works.”
  ]

  What is $k$? Which expression was expanded? The last sentence might mean that every such difference is odd. Our puzzle asks for the reverse implication.

  #block(breakable: false)[
    #example("7.4", title: "From a calculation to a proof", solution: [
      Let $m$ be an arbitrary odd integer greater than 1. By the definition of odd, $m=2k+1$ for some integer $k$. Since $m>1$, we have $2k>0$, so $k$ is positive.

    Consider the consecutive positive integers $k$ and $k+1$. Their squares satisfy
    $ (k+1)^2-k^2=k^2+2k+1-k^2=2k+1=m. $
    Thus the required pair exists for every such $m$.
    ])[Prove that every odd integer greater than 1 is the difference of the squares of two consecutive positive integers.]
  ]

  The order of introduction matters. The reader supplies $m$. We choose $k$ in response. The equality at the end returns to the very number the reader supplied.

  #block(breakable: false)[
    #activity([7.4])[Add a paragraph proving uniqueness of the pair, with the smaller member listed first. Introduce a fresh letter for a possible second pair.]
  ]

  #pagebreak(weak:true)
  #h2[Reviewing mathematical proofs]

  Try to read a proof as a sceptical colleague. For each step, ask what makes it legal. A good place to pause is a line where a factor disappears.

  #block(breakable: false)[
    #example("7.5", title: "The missing case", solution: [
      Division requires $x!=0$. With $x=0$ and $y=3$ the premise holds and the conclusion fails.

    To keep all real inputs, factor instead. The equation is equivalent to $x(x-y)=0$. By the zero product property this holds exactly when $x=0$ or $x=y$. Conversely, either condition gives the original equality by substitution.
    ])[A student writes “Let $x,y$ be real. If $x^2=x y$, divide by $x$ to obtain $x=y$.” Decide whether the claim is true. Give a corrected statement that covers every case.]
  ]

  A reviewer can do more than point to a wrong answer. Naming the missing condition tells the writer where the argument can be repaired.

  #block(breakable: false)[
    #activity([7.5])[Review “For real $x,y$, if $x^2=y^2$ then taking square roots gives $x=y$.” State what taking square roots actually gives. Repair the implication by restricting the domain.]
  ]

  #panel([Reading a formal statement])[
    Imagine that Lean has checked the implication in Activity 7.5 for natural numbers. Would this settle the claim for all real numbers? The negative input in the counterexample is unavailable in the formal statement. Checking that the domains match remains the reader’s responsibility.
  ]

  #pagebreak(weak:true)
  #h3[Finding a circular argument]

  A calculation may be correct at every line and still leave the reader with no independent reason to accept its first line.

  #block(breakable: false)[
    #example("7.6", title: "Which result came first?", solution: [
      Call the two sums $O_n$ and $T_n$, respectively. Subtracting 1 from each of the $n$ even terms gives $O_n=2T_n-n$.

    The notes assumed $O_n=n^2$ to obtain $T_n=(n^2+n)/2$. Substituting this back into the relation recovers the assumption. We need an independent starting point.

    In Example 6.4 we proved the formula for $T_n$ by induction without using $O_n$. With that result we may conclude $O_n=2T_n-n=n^2+n-n=n^2$.
    ])[A writer wants to prove that the sum of the first $n$ positive odd numbers is $n^2$. They use the formula for $1+2+dots+n$. In their notes, that formula was obtained solely from the odd sum. Is this a proof?]
  ]

  #block(breakable: false)[
    #activity([7.6])[A shorter proof says “By Example 6.4, $O_n=n^2$.” Supply the essential missing link in one sentence. Which details of Example 6.4 may safely be omitted?]
  ]

  A useful citation identifies a result the reader can check and explains how it applies. Repeating the entire earlier proof would hide the new idea in this argument.

  #pagebreak(weak:true)
  #h2[Alternative proofs and mathematical elegance]

  Sometimes a diagram tells us where the factors in an identity come from. In the drawing, a square of side $b$ has been marked off inside a square of side $a$, with $a>b>0$. Move the two orange pieces to the right, turning piece II through a right angle.

  #border()

  #block(breakable: false)[
    #example("7.7", title: "Two readings of a difference of squares", solution: [
      *Geometry.* The orange area is $a^2-b^2$. Both strips have width $a-b$. Their lengths are $a$ and $b$, so together they form a rectangle of area $(a-b)(a+b)$. Moving the pieces preserves area.

    *Algebra.* Expanding gives $(a-b)(a+b)=a^2+a b-b a-b^2=a^2-b^2$. This calculation works for all real $a,b$, including negative values.
    ])[Prove $a^2-b^2=(a-b)(a+b)$ geometrically and algebraically. Which proof covers negative inputs directly?]
  ]

  #block(breakable: false)[
    #activity([7.7])[Set $a=k+1$ and $b=k$ for a positive integer $k$. Explain why the new rectangle is a strip of unit width. How does its length explain the odd numbers in Section 6?]
  ]

  #pagebreak(weak:true)
  #h3[Comparing a direct and an indirect proof]

  Does a shorter argument always explain more? That depends on the question you want the proof to answer.

  #block(breakable: false)[
    #example("7.8", title: "No last odd number", solution: [
      *Direct construction.* Let $m=2k+1$ be any positive odd integer. Then $m+2=2(k+1)+1$ is odd and greater than $m$. Every candidate can be exceeded.

    *Contradiction.* Suppose a greatest positive odd integer $M$ exists. Since $M$ is odd, so is $3M$. But $M>0$ implies $3M>M$, contradicting maximality.

    Both proofs supply a larger number. The first gives the very next odd integer, since $m+1$ is even. The second shows precisely where the assumption of a greatest element fails.
    ])[Prove in two ways that there is no greatest positive odd integer. Which proof would help someone who needs an odd number above a given positive odd integer?]
  ]

  #block(breakable: false)[
    #activity([7.8])[Now allow all odd integers, including negative ones. Which construction still exceeds every input? Does the contradiction proof still work if you justify the sign of a supposed greatest element?]
  ]

  When comparing proofs, try changing one assumption. The change often reveals which part of the argument carried the most information.

  #pagebreak(weak:true)
  #h2[Final mathematical investigations]

  In the following investigations, pause before reading the solution. Write a question with a precise domain, test a few cases and make a conjecture. Then look for a case that might break it. Keep the most informative calculation in your final account.

  #h3[Which integers are differences of squares?]

  Example 7.4 settled the odd case above 1. What changes if the two integers need no longer be consecutive and either may be zero?

  #block(breakable: false)[
    #example("7.9", title: "Investigating the even targets", solution: [
      We find $4=2^2-0^2$, $8=3^2-1^2$ and $12=4^2-2^2$. These suggest multiples of 4. Failure to find 2 or 6 still needs explaining.

    *Necessity.* If $a^2-b^2$ is even then $a,b$ have the same parity. Thus $a-b$ and $a+b$ are both even. Their product is divisible by 4.

    *Sufficiency.* For $m=4k$ with $k>=1$ an integer, choose $a=k+1$ and $b=k-1$. Then $a>b>=0$ and $(a-b)(a+b)=2 times 2k=m$. This proves the conjecture.
    ])[Which positive even integers can be written as $a^2-b^2$ for integers $a>b>=0$?]
  ]

  #block(breakable: false)[
    #activity([7.9])[Classify all positive integers representable in this way. Check 1 separately. Which positive integers are excluded?]
  ]

  #pagebreak(weak:true)
  #h3[When does a function repeat a value?]

  A graph can suggest a symmetry. A proof can tell us whether that symmetry accounts for every repeated output.

  #chart(8,[$x$],[$-1$],[0],[1],[2],[3],[4],[5],
    [$g(x)$],[9],[4],[1],[0],[1],[4],[9])

  #block(breakable: false)[
    #example("7.10", title: "Finding all collisions", solution: [
      The pairs $(-1,5)$, $(0,4)$ and $(1,3)$ all have sum 4. For arbitrary real inputs,
    $ g(u)-g(v) &=(u-2)^2-(v-2)^2 \ &=(u-v)(u+v-4). $
    If the outputs agree and $u!=v$, the first factor is nonzero, so $u+v=4$. Conversely, if the inputs sum to 4, the product vanishes and the outputs agree.

    Distinct inputs give the same output exactly when their midpoint is 2. This explains why the table reads the same in both directions.
    ])[Let $g(x)=(x-2)^2$ on the real line. Investigate when two distinct inputs $u,v$ give the same output.]
  ]

  #block(breakable: false)[
    #activity([7.10])[Restrict the inputs to $x>=2$. Prove that no two distinct inputs have the same output. Would the same conclusion hold for $x>1$?]
  ]

  #pagebreak(weak:true)
  #h3[Counting a choice in two ways]

  A club chooses a committee and then appoints one of its members as chair. Two committees with the same members but different chairs count as different outcomes.

  #block(breakable: false)[
    #example("7.11", title: "A finite set with a marked member", solution: [
      For three members, there are 3 choices with a one-person committee, 6 with two people and 3 with three people. The total is 12.

    *Chair first.* Choose one of $n$ people. Each remaining person is either in or out, so there are $n 2^(n-1)$ outcomes.

    *Committee first.* For size $k$, choose a subset of $k$ members in $binom(n,k)$ ways and choose one of its $k$ members. Each outcome has a unique size, so
    $ sum_(k=1)^n k binom(n,k)=n 2^(n-1). $
    Both counts describe precisely the same pairs consisting of a committee and its chair.
    ])[A club has $n>=1$ members. How many ways can it choose a nonempty committee of any size with one chair? Derive an identity by counting in two orders.]
  ]

  #block(breakable: false)[
    #activity([7.11])[Require a chair and a different secretary, both on the committee. For $n>=2$, count the outcomes in both orders and state the identity. Why does the order of the two officers matter?]
  ]

  #pagebreak(weak:true)
  #h3[A sequence of regions]

  Draw a circle and add straight chords one at a time. A chord joins two points on the circumference. Use distinct endpoints, make every pair of chords cross inside the circle and avoid a common crossing of three chords.
  #align(center,block(width:116mm,height:29mm,{
    for i in range(4) {
      let x=(14 + 29*i)*1mm
      let y=12mm
      place(top+left,dx:x - 11mm,dy:1mm,circle(radius:11mm,stroke:0.65pt+ink,fill:pale))
      let d=if i==2 {4mm} else {0mm}
      let h=calc.sqrt(121 - calc.pow(d/1mm,2))*1mm
      place(top+left,line(start:(x - 11mm,y),end:(x + 11mm,y),stroke:0.8pt+ink))
      if i>=1 {
        place(top+left,line(start:(x,y - 11mm),end:(x,y + 11mm),stroke:0.8pt+ink))
      }
      if i>=2 {
        let r=calc.sqrt(2)
        place(top+left,line(start:(x+(d - h)/r,y+(d+h)/r),end:(x+(d+h)/r,y+(d - h)/r),stroke:1.1pt+rgb("#a44922")))
      }
      place(top+left,dx:x - 14mm,dy:24mm,block(width:28mm,align(center,([One chord],[Two chords],[Three chords],[Three diameters]).at(i))))
    }
  }))

  #block(breakable: false)[
    #example("7.12", title: "How many regions appear?", solution: [
      The first totals are $1,2,4,7$. The increases are $1,2,3$. We conjecture that chord $k$ adds $k$ regions.

    Chord $k$ crosses each earlier chord once. The $k-1$ crossings are distinct, so they divide it into $k$ pieces. Each region is convex, since it is the part of the disc lying on specified sides of the earlier lines. Thus a chord cannot leave and re-enter the same region. Each piece cuts a different region in two.

    Hence $R_k=R_(k-1)+k$ for $k>=1$. Adding the increases and using Example 6.4 gives
    $ R_n=1+sum_(k=1)^n k=1+(n(n+1))/2. $
    ])[Starting with one region and no chords, investigate the number $R_n$ of regions after $n$ chords under these assumptions.]
  ]

  #block(breakable: false)[
    #activity([7.12])[Draw three distinct diameters of a circle. Count the regions. Identify the failed assumption and the exact sentence in the proof that no longer applies.]
  ]

  The example explains why the drawing instructions belong in the statement. A reader who omitted just one of them could produce a perfectly correct drawing with a different answer.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 7]

  The machine at the start of this unit produced forty primes in a row. A single factorisation settled the first question. A different factorisation settled the second.

  #chart(2,[Always prime?],[Always odd?],
    [$f(40)=41^2$],[$f(n)=n(n+1)+41$],
    [One input refutes the claim.],[The argument covers every input.])

  The choice of evidence followed from the question. Carry that habit into the next course. When a proof is difficult to start, write a sentence describing exactly what a finished proof would establish.

  #panel([Review your own investigation])[
    *Statement.* Can another reader identify the domain, the assumptions and the order of the quantifiers?

    *Exploration.* Which example suggested the conjecture? Which boundary case put it under the most pressure?

    *Argument.* Is each step justified by a definition, a hypothesis or an established result? Are all cases and both directions covered where necessary?

    *Conclusion.* Does the last sentence answer the original question? Would the argument survive a change of domain?
  ]

  The final exercises admit different approaches. A solution is complete when it establishes its precise claim for every allowed case, or refutes it with a verified counterexample. For a counting argument, explain why each outcome appears exactly once. For a construction, verify that the object satisfies every condition.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 7]

  Choose your own method. Give a complete argument in each case. For a false statement, explain which part fails and justify any correction you propose.

  #block(breakable: false)[
    #prompt([7.1])[A machine returns $n^2+3n+c$ for each integer $n>=0$, where $c$ is an integer. Determine all $c$ for which every output is even.]
  ]

  #block(breakable: false)[
    #prompt([7.2])[A writer claims “For every integer $n$ there is an integer $m$ with $m>n$” and begins “Choose $m=100$.” Repair the proof. State and settle the claim obtained by exchanging the two quantifiers.]
  ]

  #block(breakable: false)[
    #prompt([7.3])[Determine which integers are sums of three consecutive integers. Prove both directions of your characterisation and decide whether the increasing triple is unique.]
  ]

  #block(breakable: false)[
    #prompt([7.4])[A draft says “Since $x<y$, squaring gives $x^2<y^2$.” For real $x<y$, find an additional condition that is both necessary and sufficient for this step. Include the equality case in your analysis.]
  ]

  #block(breakable: false)[
    #prompt([7.5])[Let $A,B,C$ be sets. Does $A inter C=B inter C$ imply $A=B$? Decide whether the conclusion follows if we also know $A union C=B union C$.]
  ]

  #block(breakable: false)[
    #prompt([7.6])[A proof of $1+3+dots+(2n-1)=n^2$ checks $n=1$ and adds the next two odd terms to pass from $n$ to $n+2$. Complete the calculation and identify the missing check.]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Independent investigations]

  For each investigation, include a small example, a precise conjecture and a proof or disproof. Say where your argument uses the assumptions.

  #block(breakable: false)[
    #prompt([7.7])[Investigate the possible remainders of $n^2$ on division by 8 for integer $n$. Prove that your list is complete and show that each listed remainder occurs.]
  ]

  #block(breakable: false)[
    #prompt([7.8])[Let $h(x)=x+1/x$ for positive real $x$. Investigate which distinct inputs share an output. On which side of 1 can you place both inputs if they are distinct and their outputs agree?]
  ]

  #block(breakable: false)[
    #prompt([7.9])[Take a set of $n>=1$ elements. Are there more subsets of even size than of odd size? Include the empty subset and investigate what changes at $n=0$.]
  ]

  #block(breakable: false)[
    #prompt([7.10])[Join every pair of vertices of a convex polygon with $n>=3$ vertices and no three collinear. Find its number of diagonals. Give two counts and explain any division by 2.]
  ]

  #block(breakable: false)[
    #prompt([7.11])[A sequence has $a_0=0$ and $a_(n+1)=a_n+2n+3$. Conjecture and prove a formula for $a_n$. Explain how the square borders from Section 6 give a second proof.]
  ]

  #block(breakable: false)[
    #prompt([7.12])[A club with $n>=2$ members selects two delegates with equal status and any number of additional observers from the remaining members. Count the outcomes by starting with the delegates and then by starting with the whole group. State the identity obtained.]
  ]

]
