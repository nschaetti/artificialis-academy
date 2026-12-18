#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#import "../sticks.typ": sticks, row, bend, square, diagrams
#let cells(w,h) = range(h).map(y=>row(w).map(p=>(p.first(),y))).join()
#let rust=rgb("#a44922")
#let links(points,edges)=block(width:44mm,height:24mm,{
  for (i,j) in edges {
    place(top+left,line(start:points.at(i),end:points.at(j),stroke:1pt+ink))
  }
  for (i,(x,y)) in points.enumerate() {
    place(top+left,dx:x - 3mm,dy:y - 3mm,circle(radius:3mm,fill:pale,stroke:0.7pt+ink,
      align(center+horizon,text(size:9pt,str(i+1)))))
  }
})
#let chain=((0,1),(1,2),(2,3))
#let straight=((4mm,12mm),(16mm,12mm),(28mm,12mm),(40mm,12mm))
#let bent=((10mm,5mm),(10mm,19mm),(24mm,19mm),(38mm,19mm))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Abstraction and Generalisation]

  In Section 2, a grid of matches and a search for prime numbers led us to the same observation. Look at the two calculations below. Can you spot the part of the reasoning we could use twice?

  $ 2 times 7 times 8 = 112 quad quad 7^2+7+11=67 $

  #h2[From particular cases to general objects]

  The first number counts matches in a seven-by-seven grid. The second is a value of the expression we tested for primality. Rewrite the second calculation as $7 times 8+11$. Both now contain the product of two consecutive integers.

  #definition("An arbitrary choice")[
    To take an arbitrary element of a domain is to choose one without imposing any further condition. If an argument uses only properties shared by every allowed choice, its conclusion applies throughout that domain.
  ]

  #block(breakable: false)[
    #example("3.1", title: "What can replace seven?", solution: [
      Either $n$ is even or $n+1$ is even. Hence $n(n+1)=2k$ for some integer $k$. The expressions become $4k$ and $2k+11$. The first is divisible by 4 and the second is odd. We used neither the size nor the primality of 7.
    ])[Explain why $2n(n+1)$ is divisible by 4 and $n^2+n+11$ is odd for every integer $n$. Which features of 7 did you need?]
  ]

  #block(breakable: false)[
    #activity([3.1])[Test the same argument at $n=-3$ and $n=0$. Which conclusions still make sense? Which of the two inputs can represent the side of a nonempty square grid?]
  ]

  #pagebreak(weak:true)
  #h3[Keeping the relationship between quantities]

  Suppose we replace 7 by $a$ and 8 by $b$. We can still write the product as $a b$. What have we lost? Nothing in these two letters tells us that the second integer is one more than the first.

  #chart(3,[*Expression*],[*Allowed choices*],[*Always even?*],
    [$7 times 8$],[One fixed pair],[Yes],
    [$a(a+1)$],[Any integer $a$],[Yes],
    [$a b$],[Any integers $a,b$],[No])

  #block(breakable: false)[
    #example("3.2", title: "Is a gap of one essential?", solution: [
      At $n=1$ the first product is 3. For the second product, adding 3 changes parity. One factor must be even. The argument only needs a difference that is odd, so a gap of one is more restrictive than necessary.
    ])[Compare $n(n+2)$ and $n(n+3)$ for integer $n$. Which product is always even?]
  ]

  #block(breakable: false)[
    #activity([3.2])[For a fixed integer $d$, find a condition on $d$ that is necessary and sufficient for $n(n+d)$ to be even for every integer $n$. Explain both directions.]
  ]

  Notice how the role of a letter changes. In the first direction $n$ was arbitrary. In the second direction we chose $n=1$ deliberately. A statement about every integer gives us permission to use whichever particular integer makes its consequences easiest to see.

  #panel([Check the variables])[
    When replacing numbers by letters, ask which quantities can vary independently. Write down any relationship that your reasoning still needs.
  ]

  #pagebreak(weak:true)
  #h2[Understanding mathematical abstraction]

  A builder places square pens in a row. Each side takes one fence panel and adjacent pens share a panel. A technician buys one connector for the whole installation and three metres of cable per sensor. The connector costs one unit and cable costs one unit per metre.

  #definition("Abstraction")[
    To abstract is to retain the features that matter for a particular question and set aside others. Different situations may then admit the same mathematical description.
  ]

  #block(breakable: false)[
    #example("3.3", title: "One function, two interpretations", solution: [
      The pens need $2n$ horizontal panels and $n+1$ uprights. The installation costs 1 for the common connector and $3n$ for cable. Both totals are given by $f(n)=3n+1$ for positive integers $n$. Each extra pen or sensor increases its total by 3.
    ])[Compare the number of panels for $n$ pens with the cost of connecting $n$ sensors using one common connector. How much does each total increase when $n$ rises by one?]
  ]

  #chart(5,[$n$],[1],[2],[3],[4],
    [*Panels*],[4],[7],[10],[13],
    [*Cost in units*],[4],[7],[10],[13])

  #block(breakable: false)[
    #activity([3.3])[A builder uses no panels when there are no pens. The technician buys the connector before any sensors arrive. Extend both models to $n=0$. Does one formula still work for both?]
  ]

  A function records which output goes with each input. It cannot tell us whether the extra unit stands for an upright or a connector. If our question concerns the material to order, we need to restore that information.

  #pagebreak(weak:true)
  #h3[From a shape to a diagram of neighbours]

  Here are two shapes from Section 1. Number the cells along the row from left to right. In the bend, start at the top and follow the cells round the corner.

  #diagrams((sticks(row(4),shared:true),[Row]),(sticks(bend,shared:true),[Bend]))

  Replace each cell by a point and join two points when the cells share a side. Such a diagram is called a *graph*. The points are its vertices and the links are its edges. Here the lengths of the links carry no information.

  #diagrams((links(straight,chain),[Row]),(links(bent,chain),[Bend]))

  #block(breakable: false)[
    #example("3.4", title: "What does the graph remember?", solution: [
      Both graphs have four vertices and three edges. Four separate cells require sixteen matches and each edge records one saving. Both counts are $16-3=13$. The links are the same pairs in both graphs. Straightness cannot be recovered from these pairs.
    ])[Could you work out the match count from either graph without seeing the original shape? Could you tell whether all the cells lie in one row?]
  ]

  #block(breakable: false)[
    #activity([3.4])[Draw the neighbour graph of a two-by-two block. Count its links and recover the match count. Which simple feature distinguishes this graph from the two above?]
  ]

  #pagebreak(weak:true)
  #h2[Mathematical structures]

  Look again at the row and the bend. Once we record the labels and the pairs that are linked, we have a description that makes sense even if the objects are no longer cells.

  #definition("Mathematical structure")[
    A mathematical structure consists of a collection of objects together with specified relations or operations on them. A relation tells us which objects are related. A binary operation on a set takes two members of the set and returns a member of that set.
  ]

  #block(breakable: false)[
    #example("3.5", title: "A route through four rooms", solution: [
      Match $A,B,C,D$ with $1,2,3,4$ in order. Each door corresponds to a link and every link to a door. The route $A,B,C,D$ crosses three doors. Each step changes the number by one, so fewer than three steps cannot take us from 1 to 4.
    ])[Four rooms $A,B,C,D$ have doors between $A$ and $B$, $B$ and $C$, and $C$ and $D$. Can we use the cell diagrams to find the fewest doors one must pass through from $A$ to $D$?]
  ]

  #block(breakable: false)[
    #activity([3.5])[The rooms now have a fourth door directly connecting $A$ and $D$. Which cell arrangement from the preceding page has the same neighbour relation? What is the greatest number of doors needed for a shortest route between any two rooms?]
  ]

  #panel([What transfers?])[
    A question about the fewest links can pass from one setting to the other because the correspondence preserves neighbours in both directions. To find the shortest walking distance in metres, we would need more information.
  ]

  #pagebreak(weak:true)
  #h3[Which operations stay inside the set?]

  Adding two integers always returns an integer. Dividing two nonzero integers can take us outside the integers. A set is *closed* under an operation when every allowed pair produces a result in the set.

  #block(breakable: false)[
    #example("3.6", title: "Addition on two sets", solution: [
      Two even integers have the form $2r$ and $2s$. Their sum is $2(r+s)$, another even integer. Two odd integers have sum $(2r+1)+(2s+1)=2(r+s+1)$, which is even. Thus the even integers are closed under addition and the odd integers are not.
    ])[Compare the even integers with the odd integers under ordinary addition. Which set is closed?]
  ]

  #block(breakable: false)[
    #activity([3.6])[Test the positive integers under addition, subtraction and multiplication. For each operation that fails, give one pair of inputs showing why.]
  ]

  Once we know an operation stays inside a set, we can ask which familiar laws it obeys. For integer addition, swapping the inputs leaves the result unchanged. This is *commutativity*. Regrouping three inputs also leaves the result unchanged. This is *associativity*.

  #chart(2,[*Law*],[*Integer addition*],
    [Commutativity],[$a+b=b+a$],
    [Associativity],[$(a+b)+c=a+(b+c)$],
    [Identity element],[$a+0=0+a=a$])

  The last row singles out a special member of the set. Adding zero leaves every input unchanged. Even integers still contain this identity element. Positive integers are closed under addition but have no additive identity because zero is missing.

  #pagebreak(weak:true)
  #h3[Adding movements]

  Suppose you can move a counter on an unlimited square grid. Record a movement by an ordered pair of integers. The first number is the horizontal change and the second is the vertical change. Positive means right or up.

  #align(center,block(width:76mm,height:40mm,{
    for i in range(8) {
      place(top+left,dx:i*10mm,dy:4mm,line(end:(0pt,30mm),stroke:0.4pt+rgb("#c9d9d1")))
    }
    for j in range(4) {
      place(top+left,dy:(4 + j*10)*1mm,line(length:70mm,stroke:0.4pt+rgb("#c9d9d1")))
    }
    for (a,b,col) in (((0mm,34mm),(40mm,24mm),ink),((40mm,24mm),(60mm,4mm),ink),
                      ((0mm,34mm),(20mm,14mm),rust),((20mm,14mm),(60mm,4mm),rust)) {
      place(top+left,line(start:a,end:b,stroke:1.5pt+col))
      place(top+left,dx:b.first() - 1mm,dy:b.last() - 1mm,circle(radius:1mm,fill:col))
    }
    place(top+left,dx:-11mm,dy:32mm,[Start])
    place(top+left,dx:63mm,dy:0mm,[Finish])
  }))

  #block(breakable: false)[
    #example("3.7", title: "Two routes to one point", solution: [
      The green route gives $(4+2,1+2)=(6,3)$. The orange route gives $(2+4,2+1)=(6,3)$. The intermediate points differ. The final point agrees because ordinary integer addition commutes in each coordinate.
    ])[Take the green route, first $(4,1)$ and then $(2,2)$. What happens if we take the same movements in the opposite order?]
  ]

  In general, define $(a,b)+(c,d)=(a+c,b+d)$. This operation is closed on integer pairs. Associativity follows by regrouping the three horizontal changes and the three vertical changes independently.

  #block(breakable: false)[
    #activity([3.7])[Find the identity movement. Find a movement undoing $(3,-5)$ and a general movement undoing $(a,b)$. Check by addition.]
  ]

  The objects have changed from numbers to movements. The familiar laws survive because we can explain each coordinate using the corresponding law for integers.

  #pagebreak(weak:true)
  #h2[Generalisation and specialisation]

  In Section 1 we counted sixteen sides for four separate cells, then subtracted one for each shared side. Which part of that argument depended on having four cells?

  #definition("Two directions of reasoning")[
    To *generalise* a result is to extend it to a wider class of cases. To *specialise* a result is to impose further conditions or choose particular values. A proposed generalisation needs justification on its enlarged domain.
  ]

  #block(breakable: false)[
    #example("3.8", title: "A rule for any finite arrangement", solution: [
      Each cell contributes four sides to a first count. A shared side occurs twice, and every other required side occurs once. No grid edge belongs to more than two cells. Subtracting $s$ corrects the count regardless of whether all the cells are connected.
    ])[Let $n$ be the number of distinct cells on a square grid and $s$ the number of pairs sharing a side. Must the cells be connected for the match count $M=4n-s$ to hold?]
  ]

  #diagrams((sticks(row(3),shared:true),[Two shared sides]),
    (sticks(((0,0),(1,0),(2,1)),shared:true),[One shared side]),
    (sticks(((0,0),(1,1),(2,0)),shared:true),[No shared sides]))

  #block(breakable: false)[
    #activity([3.8])[Find the match counts in the three drawings. Then specialise the general formula to a row of $n>=1$ cells. Why is a corner contact irrelevant?]
  ]

  The neighbour graph gives exactly the two numbers the rule needs. Count its vertices for $n$ and its edges for $s$. The arrangement itself may be impossible to reconstruct, yet its match count is determined.

  #pagebreak(weak:true)
  #h3[Stronger and weaker claims]

  Consider three claims about finite arrangements of unit cells. In each case $n$ is a positive integer and $M$ counts all the matches required.

  #chart(2,[*Claim*],[*Statement*],
    [A],[Every row satisfies $M=3n+1$.],
    [B],[Every connected shape satisfies $M=3n+1$.],
    [C],[Every connected shape satisfies $M<=3n+1$.])

  A statement is *at least as strong* as another when it implies the other. Claim B would give A by restricting attention to rows. It would also give C by weakening the equality. A stronger conjecture can be easier to refute.

  #block(breakable: false)[
    #example("3.9", title: "What survives the extension?", solution: [
      The block uses twelve matches, whereas $3(4)+1=13$. This refutes B. To check C, start with one cell and repeatedly choose an unplaced cell sharing a side with the part already built. Such a cell exists while any remain, since a path to a remaining cell must leave the built part somewhere. Each addition costs at most three matches. The total is at most $4+3(n-1)=3n+1$.
    ])[Test B on a two-by-two block. Explain why C does hold for every connected shape.]
  ]

  #block(breakable: false)[
    #activity([3.9])[Give a connected shape that reaches the bound without being a row. Then drop the connectedness assumption. Does the same upper bound hold? Give a bound valid for all arrangements.]
  ]

  The failed claim suggested a useful repair. A new cell can share several sides, so “adds three” was too strong. “Adds at most three” captures exactly what the construction guarantees.

  #pagebreak(weak:true)
  #h2[Invariants]

  Imagine picking up the four-cell bend, rotating it on the grid and placing it elsewhere. The positions of the cells have changed. What could you have recorded before the move that you know will still be correct afterwards?

  #diagrams((sticks(bend,shared:true),[Before]),
    (sticks(bend.map(p=>(1 - p.last(),p.first())),shared:true),[After a quarter turn]))

  #definition("Invariant")[
    An invariant is a quantity or property that stays unchanged under every allowed transformation. Identifying the allowed transformations is part of specifying the problem.
  ]

  #block(breakable: false)[
    #example("3.10", title: "Which measurements survive?", solution: [
      The bend changes from three cells wide to two, so width fails. Each move carries cells to cells and shared sides to shared sides. Both $n$ and $s$ stay fixed. Hence the area in unit cells and the match count $4n-s$ are invariant.
    ])[For a grid shape allow translations by whole cells, quarter turns and reflections in grid lines. Test the width, area and match count of the bend as possible invariants.]
  ]

  #block(breakable: false)[
    #activity([3.10])[Can the allowed moves turn the bend into a straight row of four cells? Compare their match counts and find a geometric property that settles the question.]
  ]

  #panel([What an invariant can decide])[
    If the starting and target values differ, no sequence of allowed moves can work. Equal values leave the question open. You may need a second invariant or an explicit sequence of moves.
  ]

  #pagebreak(weak:true)
  #h3[Parity in a switching puzzle]

  Five lamps are arranged in a row. A move changes the state of two neighbouring lamps. Each lit lamp in the chosen pair goes out and each unlit one lights up. Starting with all lamps off, can you finish with just the middle lamp lit?

  #let lamps(states) = grid(columns:5,column-gutter:3mm,
    ..states.map(on=>circle(radius:3.1mm,stroke:0.85pt+ink,fill:if on==1 {ink} else {white})))
  #diagrams((lamps((0,0,0,0,0)),[Start]),(lamps((0,0,1,0,0)),[Target]))

  A filled circle represents a lit lamp. Rather than list sequences of moves, look at what one move can do to the number of lit lamps.

  #chart(3,[*Chosen pair before*],[*After*],[*Change in lit count*],
    [Both off],[Both on],[$+2$],
    [One on],[One on],[$0$],
    [Both on],[Both off],[$-2$])

  #block(breakable: false)[
    #example("3.11", title: "Ruling out a target", solution: [
      The count can change, but every change is even. Its parity is invariant. The count starts at zero and so stays even after every move. The proposed target has odd count 1 and cannot be reached.
    ])[Which feature of the lit count stays fixed? Use it to decide whether the target is possible.]
  ]

  #block(breakable: false)[
    #activity([3.11])[Starting again with all lamps off, light only the two end lamps. Give a sequence of moves. Explain why the parity check alone would be insufficient as a solution.]
  ]

  If the rules change, check the invariant again. Allowing even one move that switches a single lamp would invalidate the parity argument.

  #pagebreak(weak:true)
  #h3[Finding an invariant by combining quantities]

  Two boxes contain counters. A move removes one counter from the left box and puts two new counters in the right box. The reverse move is also allowed whenever two counters are available on the right. Record the state as $(x,y)$, left count first.

  #chart(5,[*State*],[$(4,0)$],[$(3,2)$],[$(2,4)$],[$(1,6)$],
    [$x+y$],[4],[5],[6],[7],
    [$2x+y$],[8],[8],[8],[8])

  #block(breakable: false)[
    #example("3.12", title: "Why double the first count?", solution: [
      In the forward move the change is $-a+2$. Making this zero gives $a=2$. The reverse move then changes the weighted sum by $2-2=0$ too. The initial value is 8, but the target gives $2(1)+4=6$. It cannot be reached.
    ])[Find a weight $a$ so that $a x+y$ stays unchanged under both moves. Use it to test whether $(4,0)$ can reach $(1,4)$.]
  ]

  #block(breakable: false)[
    #activity([3.12])[List all non-negative integer states satisfying $2x+y=8$. Starting at $(4,0)$, can you reach every state on your list? Give a reason specific to these moves.]
  ]

  For this puzzle the invariant and the construction together give a complete answer. The invariant excludes every state outside the list. The sequence of moves includes every state on it.

  #panel([A way to start])[
    If an ordinary total changes, record how much each part changes. Can you multiply one of the changes by a suitable weight so that the changes cancel? Test your candidate on every kind of move.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  *From a case to a claim.* Replacing numbers by letters is useful when you preserve the relationships needed for the argument. The product $7 times 8$ suggested consecutive integers. A second look showed that an odd gap suffices for an even product.

  *Abstraction.* Choose the information to keep in the light of the question. A neighbour graph remembers which cells share a side. That information determines the match count, even though it may leave the shape undetermined.

  #chart(2,[*Representation*],[*A question it can answer*],
    [Function $f(n)=3n+1$],[What is the output for a given input?],
    [Neighbour graph],[Which cells share a side?],
    [Movement $(a,b)$],[How far did each coordinate change?])

  *Structure.* Specify the objects and the relations or operations. Check closure before assuming that an operation can be repeated within a set. For movements, familiar laws of addition follow from the laws for each coordinate.

  *Generalisation and specialisation.* A formula for all finite arrangements should recover a row when $s=n-1$. If a wider claim fails, examine the step that depended on the narrower assumptions. An equality may survive as a bound.

  *Invariants.* State the allowed moves. Find a quantity that survives each one. Different values rule out a proposed transformation. When the values agree, look for a construction or another obstruction.

  #panel([Looking ahead])[
    The row and the bend shared a match count. The block showed where an equality broke down. In Section 4 we will choose examples and counterexamples deliberately, so that each one answers a particular mathematical question.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 3]

  Explain what your representation preserves and justify each general claim.

  #block(breakable: false)[
    #prompt([3.1])[A student replaces $8 times 9$ by $2k(2k+1)$. Which consecutive integer pairs does this cover? Give a formula that covers the missing pairs and show why both products are even.]
  ]

  #block(breakable: false)[
    #prompt([3.2])[For integers $n$ and $d$, consider $n+(n+d)$. Find exactly those $d$ for which the sum is odd for every $n$.]
  ]

  #block(breakable: false)[
    #prompt([3.3])[A club charges a joining fee of 5 and 2 per visit. A tank initially holds 5 litres and receives 2 litres per minute. Give a common function and explain one difference between the input domains.]
  ]

  #block(breakable: false)[
    #prompt([3.4])[A row of four cells and a T made from three cells in a row with one below the middle use the same number of matches. Draw their neighbour graphs. How can you distinguish them without measuring lengths?]
  ]

  #block(breakable: false)[
    #prompt([3.5])[Are the multiples of 3 closed under addition and subtraction? Do they contain an identity for ordinary multiplication?]
  ]

  #block(breakable: false)[
    #prompt([3.6])[A counter moves by $(2,-3)$, then $(-5,1)$, then $(4,4)$. Find one move that returns it to the starting point. Would reordering the original moves affect your answer?]
  ]

  #block(breakable: false)[
    #prompt([3.7])[A complete rectangular grid has $w$ columns and $h$ rows. Count the shared sides in both directions and use $4n-s$ to recover the rectangular match formula.]
  ]

  #block(breakable: false)[
    #prompt([3.8])[Which is stronger for connected shapes, $M<=3n+1$ or $M<=4n$? Show that the two bounds agree at one positive input and compare them elsewhere.]
  ]

  #block(breakable: false)[
    #prompt([3.9])[Can a two-by-three block be turned into a row of six cells by translations, quarter turns and reflections? Give two quantities that agree and one invariant that settles the question.]
  ]

  #block(breakable: false)[
    #prompt([3.10])[Six lamps start off. Each move switches two neighbours. Can you light exactly lamps 2 and 5? What about lamps 1, 3 and 6?]
  ]

  #block(breakable: false)[
    #prompt([3.11])[An integer starts at 2. A move adds 6 or subtracts 4. Can you reach 15? Can you reach 16? Justify each answer.]
  ]

  #block(breakable: false)[
    #prompt([3.12])[One left counter can be exchanged for three right counters or vice versa. Starting at $(3,1)$, find an invariant and list every reachable state. Explain why the list is complete.]
  ]

]
