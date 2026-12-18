#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#import "../sticks.typ": sticks, row, bend, square, diagrams
#let cells(w,h) = range(h).map(y=>row(w).map(p=>(p.first(),y))).join()
#let rust=rgb("#a44922")
#let tee = row(3) + ((1,1),)
#let tilepic(pairs) = block(width:40mm,height:22mm,{
  for (i,(x,y,wide)) in pairs.enumerate() {
    place(top+left,dx:x*10mm,dy:y*10mm,rect(
      width:if wide {20mm} else {10mm},height:if wide {10mm} else {20mm},
      stroke:0.8pt+ink,fill:if calc.even(i) {pale} else {rgb("#85bcaa")}))
  }
})
#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Examples and Counterexamples]

  Take two dominoes. Each covers two cells sharing a side. You may turn a domino, but you must cover the shape exactly, with no gaps or overlaps. Which of these four shapes can you cover?

  #diagrams((sticks(row(4),side:8mm),[A]),(sticks(bend,side:8mm),[B]),
    (sticks(square,side:8mm),[C]),(sticks(tee,side:8mm),[D]))

  #h2[The role of mathematical examples]

  In Section 3 we counted matches. A, B and D all need thirteen matches. Does that similarity help us decide which shapes admit a domino tiling? Sketch a dividing line between the two dominoes in each shape where you think it can be done.

  #definition("Example")[
    An example of a mathematical object satisfies all the conditions in its definition. An example of a behaviour shows that the behaviour can occur under the stated assumptions.
  ]

  #block(breakable: false)[
    #example("4.1", title: "Which way must the dominoes point?", solution: [
      The top cell has just one neighbour. Its domino must be vertical. The two remaining cells sit side by side and take a horizontal domino. Thus perpendicular dominoes work and parallel ones cannot work.
    ])[Can the two dominoes point in different directions in a tiling of B? Can they point in the same direction?]
  ]

  #diagrams((tilepic(((0,0,true),(2,0,true))),[A]),(tilepic(((0,0,false),(1,1,true))),[B]))

  #block(breakable: false)[
    #activity([4.1])[Find two different tilings of C. Count two tilings as different if a cell has a different partner. Explain why there are no more.]
  ]

  #pagebreak(weak:true)
  #h3[Choosing examples that reveal a difference]

  If we drew only rows of even length, we might start to think every shape with an even number of cells could be tiled. The T shape D gives us a reason to pause. Which cell could share a domino with the tip of each arm?

  #diagrams((sticks(bend,checked:true),[B]),(sticks(tee,checked:true),[D]))

  #block(breakable: false)[
    #example("4.2", title: "A case that changes the question", solution: [
      In D each of the three outer cells has the centre as its only neighbour. A domino can pair the centre with just one of them. The other two cannot be paired. In B the two end cells have different neighbours, and these two pairs cover the shape.
    ])[Why can we tile B but not D, even though both are connected and each has four cells?]
  ]

  The chequered colouring gives another explanation. Every domino covers one cell of each colour. Shape D has three cells of one colour and one of the other. In any tiling with $k$ dominoes there must be exactly $k$ cells of each colour. This argument applies to a shape of any size.

  #block(breakable: false)[
    #activity([4.2])[For a two-by-three rectangle, give a tiling with three parallel dominoes and another with both orientations. Which statement does the second tiling settle about what is possible?]
  ]

  A familiar example can make a definition easy to recognise. A less familiar one can separate two properties that appeared to go together. When the question concerns all possible shapes, look for a reason that covers them all.

  #pagebreak(weak:true)
  #h2[Constructing examples]

  Imagine being asked for a positive integer that leaves remainder 2 on division by 5 and is divisible by 3. You could test consecutive integers. You can shorten the search by building the first property into your choice.

  #definition("Construction")[
    To construct an example, produce an object and verify every requirement. A useful starting point is a description that guarantees one of the conditions while leaving a choice to make.
  ]

  #block(breakable: false)[
    #example("4.3", title: "Two conditions on one number", solution: [
      Numbers of the form $5k+2$ with $k=0,1,2,dots$ give $2,7,12,17,22,27,dots$ The first two multiples of 3 here are 12 and 27. Adding 15 preserves both conditions, since 15 is a multiple of both 3 and 5.
    ])[Find two different positive integers satisfying the conditions above. Explain how to produce more.]
  ]

  #chart(6,[$k$],[0],[1],[2],[3],[4],
    [$5k+2$],[2],[7],[12],[17],[22],
    [*Remainder on division by 3*],[2],[1],[0],[2],[1])

  #block(breakable: false)[
    #activity([4.3])[Construct a positive integer below 50 that is odd, is a multiple of 7 and has digit sum 8. Is your answer unique?]
  ]

  #panel([What did the question ask for?])[
    If the question asks for one number, stop once you have verified one. If it asks for the smallest, you must exclude smaller candidates. If it asks for all, you must explain why your search cannot miss one.
  ]

  #pagebreak(weak:true)
  #h3[Building from the desired properties]

  Suppose you want a quadratic function whose graph meets the horizontal axis at $-1$ and 3. Choosing three coefficients in $a x^2+b x+c$ leaves two root conditions to check. In factored form we can give each root its own factor.

  #block(breakable: false)[
    #example("4.4", title: "Leave one parameter free", solution: [
      Start with $f(x)=a(x+1)(x-3)$, where $a!=0$. Substitution gives $f(0)=-3a$, so we need $a=-2$. Both factors give the required zeros and $-2(1)(-3)=6$. The leading coefficient is nonzero, confirming that the function is quadratic.
    ])[Construct a quadratic with those roots whose graph also passes through $(0,6)$.]
  ]

  Geometry offers a similar choice. For a triangle of area 6 with base 4, we need a perpendicular height of 3. Once the base lies on the horizontal axis, we can vary the horizontal position of the third vertex without changing the height.

  #align(center,block(width:84mm,height:41mm,{
    let a=(8mm,35mm)
    let b=(48mm,35mm)
    place(top+left,line(start:(1mm,5mm),end:(82mm,5mm),stroke:(paint:ink,thickness:0.6pt,dash:"dashed")))
    place(top+left,line(start:a,end:b,stroke:1pt+ink))
    for (x,col,t) in ((28mm,ink,[$C$]),(68mm,rust,[$D$])) {
      for p in (a,b) {place(top+left,line(start:p,end:(x,5mm),stroke:1pt+col))}
      place(top+left,dx:x - 1mm,dy:-1mm,t)
    }
    place(top+left,dx:6mm,dy:36mm,[$A$])
    place(top+left,dx:46mm,dy:36mm,[$B$])
  }))

  #block(breakable: false)[
    #activity([4.4])[Take $A=(0,0)$ and $B=(4,0)$. Choose $C$ to make an isosceles triangle of area 6 and $D$ to make a scalene triangle of the same area. Verify both the areas and the side conditions.]
  ]

  #pagebreak(weak:true)
  #h2[Non-examples and boundary cases]

  A definition involving several conditions is easiest to understand when we can see what each condition contributes. A carefully chosen object that misses just one condition can be particularly useful.

  #definition("Non-example")[
    A non-example of a concept is an object that fails at least one defining condition. To explain why it fails, name the condition and show exactly where it breaks down.
  ]

  Let $A=\{a,b,c\}$ and $B=\{1,2\}$. For a relation from $A$ to $B$ to be a function, each input must have at least one output and at most one output.

  #chart(3,[*Input*],[*Outputs in $R$*],[*Outputs in $S$*],
    [$a$],[$\{1\}$],[$\{1\}$],
    [$b$],[$emptyset$],[$\{1,2\}$],
    [$c$],[$\{2\}$],[$\{2\}$])

  #block(breakable: false)[
    #example("4.5", title: "Two different failures", solution: [
      In $R$ the input $b$ lacks an output. Add $(b,1)$. In $S$ the input $b$ has two outputs. Delete $(b,2)$. Both changes give the same function. The repeated output 1 is allowed.
    ])[Explain why neither relation is a function. Repair each by changing one ordered pair through an addition or a deletion.]
  ]

  #block(breakable: false)[
    #activity([4.5])[On $\{1,2,3\}$ construct a symmetric relation that fails reflexivity at just one element. Repair it without losing symmetry.]
  ]

  A non-example answers a question about membership in a class. To use one to challenge a claim, you must also check that the claim actually applies to it.

  #pagebreak(weak:true)
  #h3[Zero, negative inputs and empty domains]

  The words “positive”, “non-negative” and “nonzero” admit different inputs. A useful set of test values is $-1,0,1$. Each pair of conditions below can be distinguished by at least one of these values.

  #chart(4,[$x$],[$x>0$],[$x>=0$],[$x!=0$],
    [$-1$],[F],[F],[T],[0],[F],[T],[F],[1],[T],[T],[T])

  #block(breakable: false)[
    #example("4.6", title: "How many arrows are needed?", solution: [
      From $emptyset$ there is no input missing an output or having two outputs. The empty relation therefore meets the definition. From $B$ to $emptyset$, the input 1 already has no possible output. No function in that direction exists.
    ])[Let $B=\{1,2\}$. Is the empty relation a function from $emptyset$ to $B$? What happens if we reverse the source and target?]
  ]

  #block(breakable: false)[
    #activity([4.6])[For each of the sets $emptyset$, $\{0\}$ and $\{-1,0\}$, decide whether every member is non-negative and whether some member is positive. Justify the two answers for the empty set.]
  ]

  #panel([A boundary is part of the problem])[
    When asked whether every non-negative number has a reciprocal, check zero. When asked the same question about positive numbers, zero lies outside the domain. The same proposed objection changes status when one word changes.
  ]

  #pagebreak(weak:true)
  #h3[When a triangle flattens]

  Can three segments of lengths 2, 3 and 5 form a triangle? Imagine joining the shorter pieces end to end and trying to span a base of length 5. To reach the far endpoint you must lay the two pieces along a straight line.

  #let frame(w,h,x) = block(width:53mm,height:26mm,{
    let a=(1mm,23mm)
    let b=(1mm+w,23mm)
    let c=(1mm+x,23mm - h)
    place(top+left,line(start:a,end:b,stroke:0.7pt+ink))
    for p in (a,b) {place(top+left,line(start:p,end:c,stroke:1.3pt+rust))}
    for p in (a,b,c) {place(top+left,dx:p.first() - 1mm,dy:p.last() - 1mm,circle(radius:1mm,fill:ink))}
  })
  #diagrams((frame(40mm,14.52369mm,13.75mm),[Base 4]),(frame(50mm,0mm,20mm),[Base 5]))

  #definition("Degenerate case")[
    A geometric configuration is called degenerate when it loses a feature normally required of it. Three collinear vertices give a triangle of area zero in this extended sense. Here an ordinary triangle must have three non-collinear vertices.
  ]

  #block(breakable: false)[
    #example("4.7", title: "Exactly where does the construction fail?", solution: [
      The triangle inequalities require $t<2+3$, $2+t>3$ and $3+t>2$. With $t>0$ these reduce to $1<t<5$. At either endpoint one length equals the sum of the other two. The vertices are collinear.
    ])[For side lengths 2, 3 and $t$, find the interval of values of $t$ giving an ordinary triangle.]
  ]

  #block(breakable: false)[
    #activity([4.7])[Compare $t=4.99$, $t=5$ and $t=5.01$. Classify the three cases. Could a measurement rounded to the nearest tenth distinguish them?]
  ]

  #pagebreak(weak:true)
  #h2[Understanding counterexamples]

  A student makes a claim about dominoes. “Every connected shape with an even number of cells admits a domino tiling.” A classmate offers a row of three cells as an objection. The classmate is right about the difficulty of covering three cells. Has the claim been refuted?

  #definition("Counterexample")[
    A counterexample to $∀ x in D, (P(x) → Q(x))$ is an object $a$ in $D$ for which $P(a)$ is true and $Q(a)$ is false. It establishes the negation of the universal claim.
  ]

  #block(breakable: false)[
    #example("4.8", title: "Three proposed objections", solution: [
      The row has odd size. The separate cells form a disconnected shape. Both fail a hypothesis. The T has four cells, is connected and cannot be tiled, as we saw in Example 4.2. This single admissible failure settles the matter.
    ])[Consider a row of three cells, two separated cells and the four-cell T. Decide which qualify as counterexamples to the student's claim.]
  ]

  #chart(4,[*Shape*],[*Connected?*],[*Even size?*],[*Can tile?*],
    [Row of three],[Yes],[No],[No],
    [Separated pair],[No],[Yes],[No],
    [Four-cell T],[Yes],[Yes],[No])

  #block(breakable: false)[
    #activity([4.8])[A student says “every connected four-cell shape needing thirteen matches can be tiled”. Test the two-by-two block and the T. Explain the role of the match count in each case.]
  ]

  Even a thousand successfully tiled shapes would leave the T untouched. A universal claim commits us to every admissible case, including the one we would least expect.

  #pagebreak(weak:true)
  #h3[Testing the converse]

  Every domino covers two cells. It follows that a shape admitting a domino tiling has an even number of cells. The student in Example 4.8 tried to reverse this implication for connected shapes. The failed converse leaves the original implication intact.

  #block(breakable: false)[
    #example("4.9", title: "A different converse", solution: [
      Choose vertices $(3,0)$, $(0,1)$, $(-3,0)$ and $(0,-1)$ in that order. Its diagonals lie on the coordinate axes, so they are perpendicular. Their lengths are 6 and 2. A square has equal diagonals, so this quadrilateral cannot be a square.
    ])[Every square has perpendicular diagonals. Does every quadrilateral with perpendicular diagonals have to be a square?]
  ]

  #align(center,block(width:82mm,height:35mm,{
    let vertices=((77mm,17mm),(41mm,5mm),(5mm,17mm),(41mm,29mm))
    for (i,p) in vertices.enumerate() {
      place(top+left,line(start:p,end:vertices.at(calc.rem(i+1,4)),stroke:1pt+ink))
    }
    for i in (0,1) {place(top+left,line(start:vertices.at(i),end:vertices.at(i+2),stroke:(paint:rust,thickness:0.8pt,dash:"dashed")))}
    place(top+left,dx:38mm,dy:0pt,[$(0,1)$])
    place(top+left,dx:36mm,dy:30mm,[$(0,-1)$])
    place(top+left,dx:79mm,dy:15mm,[$(3,0)$])
    place(top+left,dx:-10mm,dy:15mm,[$(-3,0)$])
  }))

  #block(breakable: false)[
    #activity([4.9])[Every multiple of 12 is divisible by 6. Write its converse and give a positive counterexample. How can you produce infinitely many positive counterexamples?]
  ]

  A useful way to attack a converse is to ask what information the original conclusion leaves out. Perpendicularity records the angle between the diagonals but leaves their lengths open.

  #pagebreak(weak:true)
  #h2[Strategies for finding counterexamples]

  Someone suggests the identity $(a+b)^2=a^2+b^2$ for all real $a$ and $b$. Trying zero for either letter makes the two sides agree. Why do these convenient tests hide the problem?

  #definition("Identity")[
    An identity is an equality that holds for every allowed choice of its variables. To disprove one, find a choice in its domain for which both sides are defined and have different values.
  ]

  #block(breakable: false)[
    #example("4.10", title: "What does the proposed identity miss?", solution: [
      The difference between the left and right sides is $2a b$. To make it nonzero, take $a=b=1$. The sides are 4 and 2. Over the reals the difference vanishes precisely when at least one input is zero. Our first tests removed the very term we needed to see.
    ])[Use expansion to choose values that expose the error. Decide exactly when the equality does hold.]
  ]

  #chart(4,[$a$],[$b$],[$(a+b)^2$],[$a^2+b^2$],
    [0],[1],[1],[1],
    [1],[1],[4],[2],
    [1],[$-1$],[0],[2])

  #block(breakable: false)[
    #activity([4.10])[Test $sqrt(x^2)=x$ on $RR$. Identify a counterexample, give the correct identity on all of $RR$ and describe the largest domain where the original equality holds.]
  ]

  If a test gives agreement, ask whether it would also have given agreement after a plausible mistake. Zero can eliminate a term, 1 can hide an incorrect exponent and equal inputs can hide an accidental interchange of variables.

  #pagebreak(weak:true)
  #h3[Testing equality and checking the domain]

  Strict inequalities deserve a search for equality. For example, a student who has checked $x^2+1>2x$ at several values may have missed the only point where the two sides meet. Subtract the right side to obtain $(x-1)^2$. It vanishes at 1, giving a counterexample. The corrected inequality is $x^2+1>=2x$.

  #block(breakable: false)[
    #example("4.11", title: "A tempting zero", solution: [
      No. The claim explicitly excludes 1. For every allowed input the numerator factors as $(x-1)(x+1)$ and the nonzero factor cancels. The formula is correct on its stated domain. The two expressions have different natural domains, so replacing one by the other requires keeping that restriction.
    ])[Consider the claim “for every real $x!=1$, $(x^2-1)/(x-1)=x+1$”. A student objects that the fraction is undefined at 1. Does the objection work?]
  ]

  #block(breakable: false)[
    #activity([4.11])[Is $x+1/x>2$ true for all positive real $x$? Test an equality case and explain why it is the only failure on that domain. What happens if negative inputs are allowed?]
  ]

  #panel([Change the domain deliberately])[
    The claim $x^2>=x$ holds for integers. For real inputs, factor the difference as $x(x-1)$. Between 0 and 1 the factors have opposite signs. A search confined to whole numbers would never find this interval of failures.
  ]

  #pagebreak(weak:true)
  #h3[Building a counterexample to order]

  We know that a chequered shape needs equal numbers of light and dark cells to admit a domino tiling. Could equal counts together with connectedness be sufficient? We need a shape that passes the colour test while retaining a local obstruction.

  #block(breakable: false)[
    #example("4.12", title: "Joining two T shapes", solution: [
      Place the two Ts side by side, joining the ends of their top rows. The second copy is shifted by three cells, so the colours swap. The combined shape has four cells of each colour. Inspect the leftmost cell and the cell underneath the second column. Both can pair only with the second cell in the top row. No tiling is possible.
    ])[Start with two copies of the T. Arrange them so that their colour imbalances cancel and the resulting shape is connected. Can you keep two cells that both need the same partner?]
  ]

  #let double-t = row(6) + ((1,1),(4,1))
  #diagrams((sticks(tee,checked:true),[One T]),(sticks(double-t,checked:true),[Two joined Ts]))

  #block(breakable: false)[
    #activity([4.12])[Move the two lower cells to the first and sixth columns, keeping the six cells across the top. Verify that both colours still occur equally often. Construct a tiling. What do the two shapes demonstrate together?]
  ]

  The construction separated two questions. The colour count checks the shape as a whole. An individual cell may still have no available partner. A successful counterexample often comes from arranging for one test to pass and another to fail.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 4]

  Decide what job the example has to do before choosing it.

  #chart(2,[*Aim*],[*Evidence to provide*],
    [Illustrate a definition],[Check each defining condition.],
    [Show existence],[Produce and verify a witness.],
    [Give a non-example],[Identify a failed condition.],
    [Refute a universal claim],[Meet all assumptions and #linebreak() falsify the conclusion.])

  *Build in the conditions.* A factor can impose a root. Coordinates can fix a base and height. A remainder condition can determine the form of the number you seek. Use the remaining freedom to meet the other requirements.

  *Check the boundaries.* Try zero, one, negative inputs, equality, empty sets and limiting shapes where appropriate. Check that your choice belongs to the domain before treating it as a counterexample.

  *Ask what the proposed rule overlooks.* Expand a suspected identity, compare a statement with its converse or find two objects with the same recorded property but different behaviour.

  #panel([Back to the dominoes])[
    A single tiling establishes that a shape can be covered. The four-cell T refutes the idea that even size suffices. The two joined Ts go further. Even when a connected shape has equal numbers of dark and light cells, two cells may still compete for the same partner.

    Neither failure changes the necessary condition. Every successful tiling still covers equal numbers of dark and light cells.
  ]

  In Section 5 we will bring these techniques together with other problem-solving strategies. One useful starting move is to ask what a solution would have to look like before trying to find it.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 4]

  Verify each construction. For a counterexample, state which hypotheses hold and which conclusion fails.

  #block(breakable: false)[
    #prompt([4.1])[Give two different rectangles of perimeter 20 with integer side lengths. Use them to test the claim that the perimeter determines the area.]
  ]

  #block(breakable: false)[
    #prompt([4.2])[Find the smallest positive multiple of 4 that leaves remainder 1 on division by 7. Explain why it is the smallest.]
  ]

  #block(breakable: false)[
    #prompt([4.3])[Construct a quadratic with roots 2 and 5 whose value at 1 is 12. Check all three requirements.]
  ]

  #block(breakable: false)[
    #prompt([4.4])[Choose a third point to make a triangle of area 10 with $A=(1,2)$ and $B=(6,2)$. Give a second choice on the other side of the base line.]
  ]

  #block(breakable: false)[
    #prompt([4.5])[Give a relation on $\{1,2\}$ that is reflexive but fails symmetry. Identify the missing pair and add it.]
  ]

  #block(breakable: false)[
    #prompt([4.6])[A student says “every subset of $\{1,2\}$ has a smallest member”. Find a counterexample and repair the claim.]
  ]

  #block(breakable: false)[
    #prompt([4.7])[For side lengths 4, 7 and $t$, give one value of $t$ producing an ordinary triangle, two producing degenerate cases and one positive value making closure impossible.]
  ]

  #block(breakable: false)[
    #prompt([4.8])[Test the converse of “if an integer is divisible by 10, its square is divisible by 10”. Is 5 a counterexample? Examine the last digit of the square.]
  ]

  #block(breakable: false)[
    #prompt([4.9])[Refute $abs(a+b)=abs(a)+abs(b)$ for real inputs. Explain why testing only positive inputs would miss the failure.]
  ]

  #block(breakable: false)[
    #prompt([4.10])[A student gives $x=0$ to refute “for every $x>0$, $1/x>x$”. Assess the objection and find an admissible counterexample.]
  ]

  #block(breakable: false)[
    #prompt([4.11])[Find two different real numbers with equal squares. State a restriction on both numbers that makes equality of their squares imply equality of the numbers. Justify it.]
  ]

  #block(breakable: false)[
    #prompt([4.12])[Below a row of six cells, attach one cell under column 2 and another under column 3. A student claims that every tiling must use a vertical domino. Test the claim, then find a tiling that does use vertical dominoes or prove that none exists.]
  ]

]
