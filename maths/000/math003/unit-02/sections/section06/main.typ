#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#let rust=rgb("#a44922")
#import "../sticks.typ": sticks, row, diagrams
#let double-t = row(6) + ((1,1),(4,1))
#let tee = row(3) + ((1,1),)
#let rule = rgb("#a44922")

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Mathematical Arguments and Common Errors]

  A student looks at a board with eight cells and announces, “Four dominoes will cover it.” Another replies, “If you can cover it, you will certainly use four dominoes.” Do they agree? Which student would have to look at the shape of the board?

  #h2[Constructing chains of reasoning]

  On a square grid, a domino covers two cells sharing a side. Colour the grid like a chessboard. Each domino then covers one dark cell and one light cell. Let us record precisely what this tells us.

  #definition("Chain of reasoning")[
    A mathematical argument starts from stated assumptions and uses justified steps to reach a conclusion. An intermediate result is a conclusion of one step that becomes a premise for a later step.
  ]

  #block(breakable: false)[
    #example("6.1", title: "Counting from a tiling", solution: [
      Let $k$ be the number of dominoes in a tiling. Each covers two cells and every cell is covered exactly once, so $2k=8$. Dividing by 2 gives $k=4$. Each domino covers one dark cell, so there are four dark cells. The assumption that a tiling exists allowed us to start counting its pieces.
    ])[Suppose a board with eight cells admits a domino tiling. How many dark cells must there be? Identify the reason for each step.]
  ]

  #block(breakable: false)[
    #activity([6.1])[For a board with $2m$ cells, a student writes “there are $m$ dark cells”. Supply a missing assumption that would justify this conclusion. Give a four-cell shape showing why the count alone is insufficient.]
  ]

  The second student has given a conditional conclusion. The first has also claimed existence. To decide whether that extra claim holds, we need information about the arrangement.

  #pagebreak(weak:true)
  #h3[Proof check in Lean 4 — Following a chain]

  Fix a finite board on a chequered grid. Let $P$ mean “the board admits a domino tiling”, $Q$ mean “the two colours occur equally often” and $R$ mean “the total number of cells is even”.

  #block(breakable: false)[
    #example("6.2", title: "What connects the two steps?", solution: [
      Assume $P$. Each domino covers one cell of each colour, giving $Q$. If there are $k$ cells of each colour, there are $2k$ cells altogether, giving $R$. The conclusion of the first step supplies exactly the premise of the second.
    ])[Assume $P → Q$ and $Q → R$. How can we obtain $P → R$?]
  ]

  In Unit 1 we extracted part of an assumption. Here we use an assumption to produce a new fact, give that fact a name and use it again.

  #code-listing("6.1", title: "Following a chain of implications", ```lean
  example (P Q R : Prop) (f : P → Q) (g : Q → R) : P → R := by
    intro hP
    have hQ : Q := f hP
    exact g hQ
  ```)

  #code-line("6.1", 1) declares three propositions and two given implications. The goal is $P → R$. The letters stand for arbitrary propositions.

  #code-line("6.1", 2) names our evidence for $P$ #raw("hP"). The goal becomes $R$.

  #code-line("6.1", 3) applies #raw("f") to #raw("hP"). The expression #raw("f hP") proves $Q$. The word #raw("have") lets us keep this intermediate proof as #raw("hQ").

  #code-line("6.1", 4) applies #raw("g") to #raw("hQ"). The result proves $R$, so #raw("exact") closes the goal. The two facts about boards still need the mathematical justifications given above.

  What if we skipped the middle step? Lean rejects #raw("g hP") on line 4. The implication #raw("g") needs evidence for $Q$, while #raw("hP") proves $P$. The error tells us precisely which link is missing.

  #block(breakable: false)[
    #activity([6.2])[On paper, replace the three propositions by “$n$ is divisible by 12”, “$n$ is divisible by 6” and “$n$ is even”. Justify each arrow for integers $n$.]
  ]

  #pagebreak(weak:true)
  #h2[Recognising valid arguments]

  Compare the two statements “I have tiled the board” and “I counted five dark cells and three light cells”. Both let us use the same rule about tilings, but in different ways.

  #definition("Two valid inference rules")[
    *Modus ponens.* Given $P → Q$ and $P$, conclude $Q$.

    *Modus tollens.* Given $P → Q$ and $¬Q$, conclude $¬P$.
  ]

  #diagrams((sticks(row(4),checked:true),[A row]),(sticks(tee,checked:true),[A T shape]))

  #block(breakable: false)[
    #example("6.3", title: "Which rule applies?", solution: [
      For the row we have $P$, so modus ponens gives $Q$. For the T we have $¬Q$, so modus tollens gives $¬P$. A tiling of the T would force equal counts, contradicting what we see.
    ])[The row can be tiled by two horizontal dominoes. What follows about its colours? The T has unequal colour counts. What follows about its tilings?]
  ]

  #block(breakable: false)[
    #activity([6.3])[Use “if $n$ is divisible by 8, then $n$ is divisible by 4”. Apply modus ponens to 40 and modus tollens to 14. What can this rule alone tell you about divisibility by 8 for a number known to be divisible by 4?]
  ]

  The second rule uses the contrapositive from Unit 1. In a truth table, once $Q$ is false, the only way for $P → Q$ to remain true is for $P$ to be false as well.

  #pagebreak(weak:true)
  #h3[Joining rules and eliminating cases]

  In Code 6.1 we joined two implications with a matching middle statement. This is *transitive reasoning*. From $P → Q$ and $Q → R$ we get $P → R$. We can combine this with an elimination argument when the problem gives a complete list of possibilities.

  #definition("Elimination")[
    From $A ∨ B$ and $¬A$ we may conclude $B$. For a longer list we may eliminate all but one case, provided the original list covers every possibility.
  ]

  #block(breakable: false)[
    #example("6.4", title: "Which block comes first?", solution: [
      Section 5 gave two possible first blocks, V and H. A V would pair the top cell within its column, so it is excluded. The first block is H. Its lower domino must join the first two cells in the bottom row.
    ])[A two-by-five board is tiled. The top cell of the first column is paired with a cell outside its column. What must cover the bottom cell of the first column?]
  ]

  #block(breakable: false)[
    #activity([6.4])[A positive integer is one of 18, 24 or 30. Its square is not divisible by 16. Use a chain of implications to eliminate a candidate. If the integer is also divisible by 5, which one remains?]
  ]

  #panel([Check the list before eliminating])[
    If we had known only that the integer was positive, eliminating 18 and 24 would leave infinitely many candidates. The word “one of” in the activity supplies an essential premise.
  ]

  #pagebreak(weak:true)
  #h2[Recognising invalid arguments]

  The two boards below each contain four cells of each colour. Suppose you know only this count. Can you deduce that a tiling exists?

  #diagrams((sticks(row(8),side:7mm,checked:true),[A]),(sticks(double-t,side:7mm,checked:true),[B]))

  #definition("Two invalid inference patterns")[
    *Affirming the consequent* starts from $P → Q$ and $Q$ and claims $P$.

    *Denying the antecedent* starts from $P → Q$ and $¬P$ and claims $¬Q$.
  ]

  #block(breakable: false)[
    #example("6.5", title: "One board exposes both errors", solution: [
      Board B has equal counts but no tiling. The leftmost cell and the cell below the second column both need the same partner. Here $P$ is false and $Q$ is true. Starting with $Q$ would lead to the wrong conclusion $P$. Starting with $¬P$ would lead to the wrong conclusion $¬Q$.
    ])[Take $P$ to mean that the board can be tiled and $Q$ to mean that the colours occur equally often. Which board shows that both patterns can fail?]
  ]

  #block(breakable: false)[
    #activity([6.5])[Use “if a number is a multiple of 10, it is even”. Write an argument of each invalid form about the number 6. State which conclusion is false in each case.]
  ]

  A reliable check is to look for the case where $P$ is false and $Q$ is true. This case is permitted by the implication and defeats both invalid patterns.

  #pagebreak(weak:true)
  #h3[When the conclusion returns as a premise]

  A student wants to show that the base angles of an isosceles triangle are equal. “The line from the top vertex to the midpoint divides the triangle into two matching halves because the base angles are equal. Hence the base angles are equal.” Where did the first equality come from?

  #definition("Circular reasoning")[
    An argument is circular when a step relies on the conclusion it is meant to establish, either directly or through another claim that depends on it.
  ]

  #align(center,block(width:72mm,height:39mm,{
    let a=(36mm,6mm)
    for x in (6mm,36mm,66mm) {
      place(top+left,line(start:a,end:(x,32mm),stroke:if x==36mm {0.7pt+rule} else {1pt+ink}))
    }
    place(top+left,line(start:(6mm,32mm),end:(66mm,32mm),stroke:1pt+ink))
    for x in (21mm,51mm) {
      place(top+left,line(start:(x - 1mm,30mm),end:(x + 1mm,34mm),stroke:0.8pt+ink))
    }
    place(top+left,dx:35mm,[$A$])
    for (x,t) in ((5mm,[$B$]),(34mm,[$M$]),(65mm,[$C$])) {place(top+left,dx:x,dy:34mm,t)}
  }))

  #block(breakable: false)[
    #example("6.6", title: "Replacing the circular step", solution: [
      We have $A B=A C$ by assumption, $B M=M C$ by the midpoint definition and $A M=A M$ because this side is shared. The triangles are congruent by side–side–side. Their corresponding angles at $B$ and $C$ are equal.
    ])[Suppose $A B=A C$ and $M$ is the midpoint of $B C$. Give a reason for congruence that does not use the base angles.]
  ]

  #block(breakable: false)[
    #activity([6.6])[To show that a positive integer $n$ is even, someone starts “write $n=2k$ for an integer $k$”. Why does this need justification? Give an assumption about divisibility that would justify it.]
  ]

  #pagebreak(weak:true)
  #h3[From observations to an unwarranted rule]

  In a practice session a tutor records the number of problems attempted and the number solved correctly. Consider this small invented data set.

  #chart(5,[*Student*],[A],[B],[C],[D],
    [*Attempted*],[4],[6],[8],[10],
    [*Correct*],[3],[5],[7],[6])

  There is an overall tendency for the two counts to rise together. Such an association is often called a *correlation*. It need not give a rule holding for every pair of observations. Also, the table does not tell us what would happen to the same student if they attempted extra problems.

  #block(breakable: false)[
    #example("6.7", title: "Three claims from one table", solution: [
      B, C and D meet the first threshold and all three meet the second. This proves the first statement for these records. A student outside the table could attempt six and solve four, so the wider generalisation lacks support. D attempted more than C but solved fewer, refuting the final claim even within the table.
    ])[Assess “Everyone shown who attempted at least six problems solved at least five”, “Everyone who attempts at least six will solve at least five” and “More attempts always mean more correct answers”.]
  ]

  #block(breakable: false)[
    #activity([6.7])[A student observes that $n^2+n+11$ is prime for $n=0,1,2,3$. Explain the difference between “these four outputs are prime” and “all outputs for non-negative integers are prime”. Find a failure of the second claim.]
  ]

  #panel([Ask which set was covered])[
    Checking every student shown can settle a claim about this table. Extending the domain to other students requires new evidence. In mathematics a general argument must account for the whole stated domain.
  ]

  #pagebreak(weak:true)
  #h2[Errors involving mathematical operations]

  A familiar operation may carry a condition that was easy to overlook. For real numbers, dividing by the same nonzero number on both sides of an equality preserves it. What if the divisor contains an unknown?

  #definition("Cancellation")[
    From $a b=a c$ we may infer $b=c$ when $a!=0$. If $a=0$, the original equality reduces to $0=0$, whatever the values of $b$ and $c$.
  ]

  #block(breakable: false)[
    #example("6.8", title: "A factor that can vanish", solution: [
      The division treats the case $x!=0$. In that case $x+2=5$, giving 3. The excluded case $x=0$ also satisfies the original equation. Alternatively, factor $x(x-3)=0$ to find both roots, 0 and 3.
    ])[A student divides $x(x+2)=5x$ by $x$ and obtains $x=3$. Identify what this calculation establishes and complete the solution.]
  ]

  The same condition applies to fractions. A second question is whether the term you want to cancel is actually a factor of the *whole* numerator. Compare the following expressions for $x!=0$.
  $ (x^2+3x)/x=(x(x+3))/x=x+3 $
  $ (x^2+3)/x=x+3/x $

  #block(breakable: false)[
    #activity([6.8])[Someone replaces $(x^2+3)/x$ by $x+3$. Give an input where this mistake goes unnoticed and another where it is exposed. State the original domain.]
  ]

  A useful habit is to write the condition for a division beside the line where it is performed. At the end, check whether the excluded case was impossible from the start or needs its own solution.

  #pagebreak(weak:true)
  #h3[Square roots and the direction of an arrow]

  The expression $sqrt(9)$ denotes one number, 3. The equation $x^2=9$ has two real solutions. Confusing these facts can remove a solution when taking a root or introduce a candidate when squaring.

  #block(breakable: false)[
    #example("6.9", title: "The cost of forgetting a sign", solution: [
      The root requires $2x+3>=0$ and its value is non-negative, so a solution must have $x>=0$. Squaring gives $2x+3=x^2$, or $(x-3)(x+1)=0$. At 3 both sides of the original are 3. At $-1$ the root equals 1, so the equality fails. Squaring alone gives only a forward implication. With $x>=0$ retained, both directions hold.
    ])[Solve $sqrt(2x+3)=x$ over the reals. Identify the exact point where an implication could be mistaken for an equivalence.]
  ]

  #chart(4,[*Candidate*],[$2x+3=x^2$],[$x>=0$],[$sqrt(2x+3)=x$],
    [$-1$],[T],[F],[F],
    [3],[T],[T],[T])

  #block(breakable: false)[
    #activity([6.9])[A student writes $sqrt((x-2)^2)=x-2$ for all real $x$. Give the correct expression and solve $sqrt((x-2)^2)=3$. Which answer would the student miss?]
  ]

  #panel([Check what the step preserves])[
    A forward implication keeps every original solution but may add candidates. Testing the candidates in the original equation removes extras. That check cannot recover a solution already lost through division by a vanishing factor.
  ]

  #pagebreak(weak:true)
  #h3[Keeping the original domain]

  Consider the expressions
  $ f(x)=(x^2-4)/(x-2) quad "and" quad g(x)=x+2. $
  On the common domain they have identical values. If each is given its largest real domain, do they define the same function?

  #let plot(open-point) = block(width:52mm,height:43mm,{
    let seg(a,b,col)=place(top+left,line(start:a,end:b,stroke:0.7pt+col))
    seg((1mm,36mm),(50mm,36mm),gray)
    seg((18mm,40mm),(18mm,1mm),gray)
    place(top+left,line(start:(6mm,36mm),end:(42mm,0mm),stroke:1.1pt+ink))
    place(top+left,line(start:(30mm,12mm),end:(30mm,36mm),stroke:(paint:gray,thickness:0.5pt,dash:"dashed")))
    place(top+left,dx:28.4mm,dy:10.4mm,circle(radius:1.6mm,stroke:1pt+rule,fill:if open-point {white} else {rule}))
    place(top+left,dx:28.8mm,dy:37mm,[$2$])
    place(top+left,dx:33mm,dy:11mm,[$(2,4)$])
    place(top+left,dx:48mm,dy:31mm,[$x$])
    place(top+left,dx:13mm,[$y$])
  })
  #diagrams((plot(true),[$f$]),(plot(false),[$g$]))

  #block(breakable: false)[
    #example("6.10", title: "The missing point", solution: [
      For $x!=2$, factoring gives $f(x)=((x-2)(x+2))/(x-2)=x+2$. The only candidate for $x+2=4$ is 2. This solves the equation for $g$ but is excluded for $f$. The open circle marks a missing point. The domains differ, so the functions differ.
    ])[Solve $f(x)=4$ and $g(x)=4$. Why do the answers differ?]
  ]

  #block(breakable: false)[
    #activity([6.10])[Solve $(x^2-1)/(x+1)=x-1$ over the reals. What is wrong with the conclusion “every real number is a solution” after cancellation?]
  ]

  #pagebreak(weak:true)
  #h2[Analysing incorrect mathematical demonstrations]

  When an argument produces a surprising conclusion, work from the top. At each line ask what operation was used and whether its conditions have been met. Stop at the first step that lacks a justification. Later steps may be perfectly valid consequences of a false intermediate claim.

  #block(breakable: false)[
    #example("6.11", title: "A demonstration that two equals one", solution: [
      Line 1 follows by multiplying $a=b$ by $a$. Line 2 subtracts $b^2$ and line 3 factors both sides. To reach line 4 we would have to cancel $a-b$. This is zero by the original assumption. Line 3 says only $0=0$. The first unjustified step is the move from line 3 to line 4.
    ])[Let $a=b=1$. Find the first invalid step in the following argument.
    #chart(2,[*Line*],[*Claim*],
      [1],[$a^2=a b$],
      [2],[$a^2-b^2=a b-b^2$],
      [3],[$(a-b)(a+b)=b(a-b)$],
      [4],[$a+b=b$],
      [5],[$2=1$])]
  ]

  #block(breakable: false)[
    #activity([6.11])[A student tries to save the argument by starting with $a=2$ and $b=1$. Is cancellation now permitted? Which line first fails, and why does this change fail to repair the argument?]
  ]

  #panel([How to report an error])[
    Name the two lines, state the rule used, give its condition and show why the condition fails here. “The answer looks wrong” is a reason to investigate. The explanation above identifies exactly where the reasoning breaks.
  ]

  #pagebreak(weak:true)
  #h3[When the conclusion is true]

  A student claims that the sum of the first $n$ positive odd integers is $n^2$. The student checks $1=1^2$, $1+3=2^2$ and $1+3+5=3^2$, then writes “the pattern is clear, so the formula is true for every positive integer”.

  #block(breakable: false)[
    #example("6.12", title: "Repairing the argument", solution: [
      The three calculations are correct. The jump to every positive integer is unsupported. Draw an arbitrary $n$ by $n$ square of cells. Starting at the top left, divide it into successive square layers. Layer $k$ has a row of $k$ cells and a column of $k-1$ more. Thus it contains $2k-1$ cells. Every cell lies in exactly one layer, so the odd numbers sum to the area $n^2$.
    ])[Which step needs repair? Can the growing squares from Section 2 supply a general reason?]
  ]

  #let layers(n)=block(width:n*7mm,height:n*7mm,{
    let shades=(ink,rgb("#92c7ae"),rgb("#f6d8b8"),rgb("#cb804a"),pale)
    for i in range(n) {
      for j in range(n) {
        place(top+left,dx:i*7mm,dy:j*7mm,rect(width:7mm,height:7mm,
          stroke:0.4pt+white,fill:shades.at(calc.max(i,j))))
      }
    }
  })
  #diagrams((layers(2),[$1+3$]),(layers(3),[$1+3+5$]),(layers(4),[$1+3+5+7$]))

  #block(breakable: false)[
    #activity([6.12])[A student claims that the sum of any three consecutive integers is divisible by 3, citing $4+5+6=15$. Supply a general argument. Does it cover triples containing negative numbers or zero?]
  ]

  The examples helped us discover the formula. The layer count explains why it holds for every permitted size. A true conclusion can be worth keeping even when its first justification fails.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  *Build the chain.* State the assumptions and the goal. At each step identify the fact you have, the rule you are using and the new fact it gives you. In Code 6.1 the intermediate proof #raw("hQ") connects two implications.

  #chart(3,[*Given*],[*Also given*],[*What follows?*],
    [$P → Q$],[$P$],[$Q$ by modus ponens],
    [$P → Q$],[$¬Q$],[$¬P$ by modus tollens],
    [$P → Q$],[$Q$],[$P$ remains undecided.],
    [$P → Q$],[$¬P$],[$Q$ remains undecided.])

  *Check the starting point.* A premise may be an assumption, a definition or a previously established fact. Be suspicious if its only justification depends on the conclusion. When eliminating cases, explain why your original list was complete.

  *Watch the domain.* Before cancelling, identify the whole factor and establish that it is nonzero. Keep the original restrictions after simplifying. Over the reals $sqrt(x^2)=abs(x)$. Squaring can introduce candidates and division can discard solutions.

  *Separate discovery from justification.* A few observations can suggest a claim. To establish it, cover every case in its domain or give an argument for an arbitrary case.

  #panel([Checking somebody else's solution])[
    Start with the assumptions. Locate the first step that does not follow, explain the missing condition and decide what can be saved. If the result is false, a counterexample may settle it. If it is true, find a valid route to it.
  ]

  In Section 7 we will apply these questions to mathematical models. Even a flawless deduction depends on the assumptions used to describe the original situation.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 6]

  Work on paper. For an invalid argument, identify the faulty inference and explain how you know it fails.

  #block(breakable: false)[
    #prompt([6.1])[For an integer $n$, show that $18 ∣ n$ implies $3 ∣ n$ by passing through the intermediate fact $6 ∣ n$. Justify both steps.]
  ]

  #block(breakable: false)[
    #prompt([6.2])[A board has 11 dark cells and 9 light cells. A domino covers two adjacent cells of opposite colours. Use modus tollens to decide whether the board admits a domino tiling.]
  ]

  #block(breakable: false)[
    #prompt([6.3])[An integer belongs to $\{12,15,18,21\}$. It is odd and its square ends in 5. Eliminate candidates, giving a reason at each step.]
  ]

  #block(breakable: false)[
    #prompt([6.4])[“If $x=5$, then $x^2=25$. We know $x^2=25$, so $x=5$.” Name the error over $RR$. Add a restriction that makes the conclusion valid.]
  ]

  #block(breakable: false)[
    #prompt([6.5])[“Every square is a rectangle. This figure is not a square. Therefore it is not a rectangle.” Identify the error and give a figure exposing it.]
  ]

  #block(breakable: false)[
    #prompt([6.6])[To show that an integer $m$ is divisible by 3, a student writes $m=3k$ for an integer $k$. Explain the problem. Repair the argument if $m$ is the sum of three consecutive integers.]
  ]

  #block(breakable: false)[
    #prompt([6.7])[A sample of ten rectangles has the property that larger perimeters always accompany larger areas. Refute the general claim with two rectangles.]
  ]

  #block(breakable: false)[
    #prompt([6.8])[A student cancels $x-1$ in $(x-1)(x+4)=2(x-1)$. Identify the lost solution and give the complete solution set.]
  ]

  #block(breakable: false)[
    #prompt([6.9])[A student simplifies $(t^2+4)/t$ to $t+4$. Correct the calculation and give the exact set of real inputs where the student's expression happens to agree.]
  ]

  #block(breakable: false)[
    #prompt([6.10])[Solve $sqrt(x+2)=x$ over the reals. Show which candidate is introduced by squaring and explain why it fails.]
  ]

  #block(breakable: false)[
    #prompt([6.11])[Someone claims that $(x^2-9)/(x-3)=6$ has solution 3 because the left side simplifies to $x+3$. Find the first missing condition and solve the equation.]
  ]

  #block(breakable: false)[
    #prompt([6.12])[A student checks $1+2=3$, $2+3=5$ and $3+4=7$, then claims that every sum of two consecutive integers is prime. Give a counterexample and prove a related statement about parity.]
  ]

]
