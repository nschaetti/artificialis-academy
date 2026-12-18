#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#let rust=rgb("#a44922")

// Read a two-row board from left to right. V occupies one column,
// H is a pair of horizontal dominoes occupying two, and . is unfilled.
#let strip(word, s: 7mm) = {
  let width = word.len() + word.matches("H").len()
  block(width:width*s,height:2*s,{
    let x=0
    for token in word.clusters() {
      let w=if token=="H" {2} else {1}
      let h=if token=="V" {2} else {1}
      for y in range(0,2,step:h) {
        place(top+left,dx:x*s,dy:y*s,rect(width:w*s,height:h*s,
          stroke:if token=="." {0.4pt+gray} else {0.9pt+ink},
          fill:if token=="." {white} else if token=="V" {pale} else {rgb("#f8e3cf")}))
      }
      x+=w
    }
  })
}
#let boards(..items)=align(center,grid(columns:items.pos().len(),align:center+horizon,
  column-gutter:6mm,row-gutter:2mm,..items.pos().map(t=>strip(t)),..items.pos().map(t=>raw(t))))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Mathematical Problem-Solving Strategies]

  In Section 4 a single drawing settled whether a board could be tiled. Now take a board two cells high and five cells wide. How many different ways can you cover it with dominoes? Try drawing a few. What would convince you that you had found them all?

  #align(center,grid(columns:3,gutter:6mm,strip("....."),strip("VVVVV"),strip("HVH")))

  #h2[Understanding the problem]

  Before starting a list, compare your drawings with a partner's. If one of you turns the page round, do you count the resulting pattern again? The answer depends on what the question means by “different”.

  #definition("A solution and a counting convention")[
    Each domino covers two cells sharing a side. A tiling covers every cell exactly once. Keep the board fixed. Two tilings are different if at least one cell has a different partner. The order of placement and the colours of the pieces do not matter.
  ]

  #block(breakable: false)[
    #example("5.1", title: "What does the area tell us?", solution: [
      Each domino covers two cells, so every tiling needs $10/2=5$ dominoes. This fixes the number of pieces in each solution. We still need to count the possible arrangements of those pieces.
    ])[A student answers “five” because the board has ten cells. Which question has the student answered?]
  ]

  #block(breakable: false)[
    #activity([5.1])[Imagine painting one domino blue and the others white. Could the blue domino change the answer under our convention? What if the question asks for different coloured arrangements instead?]
  ]

  #pagebreak(weak:true)
  #h3[Writing down the task]

  A second problem will run alongside the tiling problem. A school has 24 metres of fencing in one-metre panels. It wants a rectangular garden with at least 32 square metres of area. The panels are green. All panels must be used, with no gaps, overlaps or cuts. Which dimensions are possible?

  #chart(2,[*Question*],[*Garden*],
    [What is fixed?],[Perimeter 24 m],
    [What can vary?],[Two positive integer side lengths],
    [What must we test?],[Area at least 32 square metres],
    [What must we report?],[All possible pairs of dimensions])

  #block(breakable: false)[
    #example("5.2", title: "Which details matter?", solution: [
      Whole panels require integral lengths in metres. Colour affects neither length nor area. Let $x$ be the shorter side and $y$ the longer, allowing equality. Requiring $x<=y$ records 4 by 8 and 8 by 4 just once.
    ])[Explain why “one-metre panels” matters and “green” does not. State a convention that prevents counting the same garden twice.]
  ]

  #block(breakable: false)[
    #activity([5.2])[A student offers a garden measuring 5 m by 7 m. Verify every requirement. Describe what remains to be done if the question asks for all possible dimensions. How would the goal change if the school wanted the largest area?]
  ]

  #panel([A useful first line])[
    Before doing any calculations, write a sentence beginning “I have finished when …”. For the dominoes you need a count with no omissions or repetitions. For the garden you need a complete list of pairs that meet both restrictions.
  ]

  #pagebreak(weak:true)
  #h2[Choosing useful representations]

  A diagram makes a proposed tiling easy to inspect. A whole page of similar diagrams makes duplicates hard to spot. We can write shorter records by describing what fills the left edge of the board.

  #definition("A code for a two-row board")[
    Write #raw("V") for one vertical domino filling a column. Write #raw("H") for a block of two horizontal dominoes, one above the other. Read the blocks from left to right.
  ]

  #boards("V","H","VHV","HVV")

  #block(breakable: false)[
    #example("5.3", title: "Why can we always use this code?", solution: [
      No. A vertical domino there would overlap the occupied top cell. The bottom left cell must pair with the cell to its right. Together the two dominoes make an H block. If the first domino is vertical we have a V block. Removing either block leaves another two-row rectangle, so we can repeat the argument.
    ])[Could a horizontal domino in the top left corner have a vertical domino immediately below its left end?]
  ]

  #block(breakable: false)[
    #activity([5.3])[Draw the tilings encoded by #raw("VHH") and #raw("HHV"). Are they different under our convention? How many columns and how many dominoes does each use?]
  ]

  Each tiling gives exactly one code because the leftmost available cell determines the next block. Conversely, every sequence of these blocks having total width five gives a tiling. We can count codes with confidence once both directions have been checked.

  #pagebreak(weak:true)
  #h3[An equation, a table and a graph]

  For the garden, measure lengths in metres. The perimeter equation $2x+2y=24$ gives $y=12-x$. The convention $x<=y$ now gives $x<=6$. We can replace a search over pairs by a search over six choices of $x$.

  #chart(7,[$x$],[1],[2],[3],[4],[5],[6],
    [$y$],[11],[10],[9],[8],[7],[6],
    [$x y$],[11],[20],[27],[32],[35],[36])

  #align(center,block(width:110mm,height:49mm,{
    let X(x)=11mm+14mm*x
    let Y(y)=41mm - y*0.9mm
    let seg(a,b,col)=place(top+left,line(start:a,end:b,stroke:0.7pt+col))
    for y in (0,10,20,30,40) {
      seg((X(0),Y(y)),(X(6.4),Y(y)),rgb("#d6ddd9"))
      place(top+left,dy:Y(y) - 2mm,block(width:9mm,align(right,text(size:9pt,str(y)))))
    }
    seg((X(0),Y(0)),(X(0),Y(42)),ink)
    seg((X(0),Y(0)),(X(6.4),Y(0)),ink)
    seg((X(0),Y(32)),(X(6.4),Y(32)),rust)
    place(top+left,dx:X(6.5),dy:Y(32) - 2mm,text(fill:rust,size:9pt,[32]))
    for x in range(1,7) {
      let a=x*(12 - x)
      place(top+left,dx:X(x) - 1.1mm,dy:Y(a) - 1.1mm,circle(radius:1.1mm,fill:if a>=32 {ink} else {gray}))
      place(top+left,dx:X(x) - 1mm,dy:43mm,text(size:9pt,str(x)))
    }
    place(top+left,dx:X(6.5),dy:42mm,[$x$])
    place(top+left,dx:15mm,dy:0mm,[Area in $upright("m")^2$])
  }))

  #block(breakable: false)[
    #example("5.4", title: "Reading the threshold", solution: [
      The point at $x=4$ lies on the threshold and those at 5 and 6 lie above it. Only whole panels are allowed. The possible pairs are $(4,8)$, $(5,7)$ and $(6,6)$, in metres.
    ])[Which points meet the area requirement? Why are the points separate?]
  ]

  #block(breakable: false)[
    #activity([5.4])[Write the admissible shorter lengths as a set using the conditions on $x$. If “at least 32” becomes “more than 32”, which point disappears?]
  ]

  #pagebreak(weak:true)
  #h2[Decomposing problems]

  Instead of listing all the tilings of the five-column board at once, sort them by their first block. This creates two smaller problems of exactly the same kind.

  #align(center,grid(columns:2,align:center+horizon,gutter:4mm,
    strip("V....",s:9mm),strip("H...",s:9mm),
    [Four columns left],[Three columns left]))

  #definition("Splitting into cases")[
    Cases are *exhaustive* if every solution falls into at least one case. They are *disjoint* if none belongs to two cases. When both conditions hold, add the separate counts to obtain the total.
  ]

  #block(breakable: false)[
    #example("5.5", title: "A smaller board first", solution: [
      Starting with V leaves two columns. We can use VV or H there. Starting with H leaves one column, which must take V. The three complete codes are VVV, VH and HV.
    ])[How many tilings are there for a board with three columns? Start with the first block.]
  ]

  #boards("VVV","VH","HV")

  #block(breakable: false)[
    #activity([5.5])[Split the four-column board by its first block. Use the result for three columns and the two tilings of a two-column board. List the four-column codes to check your count.]
  ]

  The two partial counts are useful quantities in their own right. When you recognise a smaller problem whose answer you already know, record that answer before returning to the original question.

  #pagebreak(weak:true)
  #h3[Combining the partial results]

  Let $T_n$ denote the number of tilings of a two-row board of width $n$. A first V leaves width $n-1$ and a first H leaves width $n-2$. For $n>=3$ this gives
  $ T_n=T_(n-1)+T_(n-2). $

  Each tiling of the smaller rectangle gives exactly one tiling in the corresponding case by putting the removed block back. This explains why the two terms count precisely the objects we need.

  #block(breakable: false)[
    #example("5.6", title: "Returning to five columns", solution: [
      There are $T_4=5$ ways to finish after V and $T_3=3$ ways to finish after H. Thus $T_5=5+3=8$. Removing the first letter of each code must recover one of the five four-column codes or one of the three three-column codes.
    ])[Use the case split to answer the opening question. Give a check on the two groups without drawing all the boards.]
  ]

  #chart(8,[$n$],[1],[2],[3],[4],[5],[6],[7],
    [$T_n$],[1],[2],[3],[5],[8],[?],[?])

  #block(breakable: false)[
    #activity([5.6])[Complete the table. Then count seven-column tilings that start and end with V. Explain why you can remove both end blocks without imposing any further condition on what remains.]
  ]

  #panel([What happens at width zero?])[
    A board with no cells can be completed in exactly one way, by placing nothing. This convention gives $T_0=1$. At width 2 the formula now gives $T_1+T_0=2$. The second term counts the single way to finish after an H has already filled the board.
  ]

  #pagebreak(weak:true)
  #h2[Working forwards and backwards]

  When a problem gives a starting position and a target, you have a choice. What can I reach from the start? What must have happened just before I reached the target? The most useful direction often depends on how many choices you face at each step.

  #definition("Two directions of search")[
    Working *forwards* means deriving consequences from the given information. Working *backwards* means asking which intermediate conditions would be needed to reach the goal. A route found backwards must still work in the original direction.
  ]

  Start at 3. A move either doubles the current integer or adds 5. Can you reach 21 in exactly three moves? The first move gives two possible results, 6 and 8. What can we say about the last move?

  #block(breakable: false)[
    #example("5.7", title: "Meeting in the middle", solution: [
      A double is even, so the last move must add 5. After two moves we need 16. Its possible predecessors are 8 by doubling and 11 by addition. Only 8 occurs among the first moves. The forward check is
    $ 3 → 8 → 16 → 21. $
    We add 5, double and add 5. Each move is permitted.
    ])[Use the parity of 21 to find a required intermediate value. Then connect it to a number reachable after one move.]
  ]

  #block(breakable: false)[
    #activity([5.7])[With the same starting number and rules, can you reach 20 in exactly three moves? List the possible values after two moves from each direction.]
  ]

  The word “exactly” matters. We can compare two sets only if they refer to the same point in the journey. A list of numbers reachable in one move cannot stand in for a list of numbers reachable in two.

  #pagebreak(weak:true)
  #h3[Which steps can be reversed?]

  Suppose a machine takes a real input, subtracts 3 and squares the result. The display shows 16. A student takes the square root, adds 3 and reports 7. The answer passes a forward check. Is the search complete?

  #chart(3,[*Input*],[*After subtracting 3*],[*After squaring*],
    [$7$],[$4$],[$16$],
    [$-1$],[$-4$],[$16$])

  #block(breakable: false)[
    #example("5.8", title: "Recovering every input", solution: [
      The equation $(x-3)^2=16$ requires $x-3=4$ or $x-3=-4$. Adding 3 gives $x=7$ or $x=-1$. Both work. The square root symbol $sqrt(16)$ denotes 4, but two real numbers have square 16.
    ])[Find the complete set of inputs. Where did the student's procedure lose a possibility?]
  ]

  #block(breakable: false)[
    #activity([5.8])[A second machine doubles its real input, adds 1 and takes the absolute value. Find all inputs giving 5. How many inputs give 0? Can the display ever show $-1$?]
  ]

  There is a direct connection with functions in Unit 1. Searching backwards from an output asks for its preimage. Depending on the rule and the allowed inputs, that set may have no members, one member or several members.

  #panel([Checking the direction])[
    A forward check confirms that a candidate works. Completeness asks a separate question. If another solution existed, would it necessarily occur in one of the branches we examined?
  ]

  #pagebreak(weak:true)
  #h2[Exploring mathematical possibilities]

  We have counted eight tilings of the five-column board. Can we list them in a way that would make a missing one easy to detect? Instead of looking at the first block, sort the codes by the number of H blocks.

  #definition("Systematic enumeration")[
    A systematic enumeration lists candidates according to a rule that lets us check coverage and detect repetitions. It helps to choose a quantity with few possible values and settle each value separately.
  ]

  #block(breakable: false)[
    #example("5.9", title: "How many horizontal pairs?", solution: [
      The equation is $v+2h=5$. Since $v>=0$, we need $h=0,1$ or 2. With no H there is only one order. With one H we choose its position among four blocks. With two Hs we choose the position of the single V among three blocks.
    ])[Let $v$ and $h$ count V and H blocks. Find all non-negative integer solutions of the width equation. For each pair, count the possible orders.]
  ]

  #chart(4,[$h$],[$v$],[*Codes*],[*Count*],
    [0],[5],[#raw("VVVVV")],[1],
    [1],[3],[#raw("HVVV  VHVV  VVHV  VVVH")],[4],
    [2],[1],[#raw("VHH  HVH  HHV")],[3])

  The total $1+4+3=8$ agrees with the first-block calculation. Notice that an H occupies two columns but only one position in a code.

  #block(breakable: false)[
    #activity([5.9])[How many tilings of a six-column board have exactly two horizontal dominoes? How many have exactly two H blocks? List the codes for the second question.]
  ]

  #pagebreak(weak:true)
  #h3[Using a trial to choose the next trial]

  A complete square grid of side $n$ cells uses $M_n=2n(n+1)$ matches. You have 1000 matches and want the largest complete square grid you can build. You need not use every match. Drawing every stage would take a long time.

  Try $n=20$. The count is 840. Try $n=25$. The count is 1300. Each trial supplies a bound because the counts increase strictly. From Section 2, moving from $n$ to $n+1$ adds $4(n+1)$ matches.

  #chart(3,[*Trial side*],[*Matches*],[*What remains possible*],
    [20],[840],[$n>=20$ for the best side],
    [25],[1300],[$20<=n<=24$],
    [22],[1012],[$20<=n<=21$],
    [21],[924],[$n=21$])

  #block(breakable: false)[
    #example("5.10", title: "Why can we stop?", solution: [
      Stage 22 needs 1012, which exceeds the supply. Every larger stage needs even more. Stage 21 fits and leaves $1000-924=76$ matches. These two consecutive trials settle the question.
    ])[A student has found a grid using 924 matches. Explain why checking the next side length is sufficient to establish the maximum. How many matches remain?]
  ]

  #block(breakable: false)[
    #activity([5.10])[You now have 1500 matches. Reuse a previous trial to start the search. Find the largest possible side and the unused count. Could an exact use of 1500 matches be achieved by a complete square grid?]
  ]

  #panel([When is elimination safe?])[
    A failed trial rules out all larger inputs here because the count increases. If the quantity can fall again, rejecting every larger input on the evidence of one trial could discard a solution.
  ]

  #pagebreak(weak:true)
  #h2[Reviewing and improving solutions]

  Return to the garden. The table gave three possible designs. Can we find them by working backwards from the area requirement? A different representation will also explain why the square has the largest area.

  Since the two sides add to 12, their average is 6. Let $d$ be the distance of the shorter side from 6. The side lengths must then be $6-d$ and $6+d$, with $d$ a non-negative integer less than 6.

  #block(breakable: false)[
    #example("5.11", title: "A shorter route to the list", solution: [
      The area in square metres is
    $ (6-d)(6+d)=36-d^2. $
    We need $36-d^2>=32$, or $d^2<=4$. Thus $d=0,1,2$. The dimensions are 6 by 6, 5 by 7 and 4 by 8. Each has perimeter 24 and meets the area requirement. Every admissible pair has one of these deviations.
    ])[Use the difference of two squares to find all gardens with area at least 32 square metres.]
  ]

  #block(breakable: false)[
    #activity([5.11])[A classmate says that $d^2<=4$ allows $d=-2$ and $d=-1$ too. What would these choices represent? Would they add any gardens?]
  ]

  The table is convenient when we want the area of each design. The second method shows what happens to the area as the sides move away from equality. The area lost from the maximum is exactly $d^2$ square metres.

  #panel([A useful check])[
    Verify the candidates in the original problem. Then trace any solution back through your reasoning. A correct list needs both checks, especially after changing variables or introducing a convention.
  ]

  #pagebreak(weak:true)
  #h3[Which method travels further?]

  Suppose the school has 26 panels instead of 24. The sides now add to 13, so a square would require half panels. Does the argument based on distance from the average still work?

  #align(center,grid(columns:2,gutter:6mm,align:center+horizon,
    ..((5,8),(6,7)).map(pair=>{
      let (a,b)=pair
      rect(width:b*6mm,height:a*6mm,stroke:0.9pt+ink,fill:pale,
        align(center+horizon,[$#a times #b$]))
    }),
    [40 square metres],[42 square metres]))

  #block(breakable: false)[
    #example("5.12", title: "When the average is a half-integer", solution: [
      Write the lengths as $6.5-d$ and $6.5+d$. Their product is $6.5^2-d^2$. The smallest allowed distance from 6.5 for an integer side is 0.5. This gives 6 and 7, with area 42. A square of side 7 would require 28 panels.
    ])[Find the largest possible area using all 26 panels. Explain why rounding both sides to 7 would fail.]
  ]

  #block(breakable: false)[
    #activity([5.12])[A rectangle uses $2s$ one-metre panels, where $s>=2$ is an integer. Give the best dimensions when $s=2k$ and when $s=2k+1$. Justify both answers by the same reasoning.]
  ]

  The general result is easy to state in words. With a fixed even number of whole panels, choose the two side lengths as close together as possible. The half-integer case shows why saying “always build a square” would miss an important constraint.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  *Understand the goal.* Decide whether you need one construction, a complete list, a count or an optimum. Record the domain and the convention for treating two answers as the same.

  *Choose a representation.* The domino code recorded the order of blocks. The garden equation removed one unknown. The graph showed the effect of including the boundary value 32.

  *Decompose the problem.* Cover all cases and check that they do not overlap before adding counts. In the tiling problem the first block left a smaller board. Recording the smaller answers gave a recurrence.

  *Work in either direction.* A target can rule out a last move. A backward step can have several possible predecessors. Keep every admissible branch and check the resulting candidates forwards.

  *Organise trials.* A table is useful if each row tells you what to try next or what you can rule out. State the reason for eliminating a whole range of possibilities.

  *Review the answer.* Ask whether every reported solution works and every valid solution has been included. Compare methods by the information they give and the effort needed to adapt them.

  #panel([Two checks on the same count])[
    Sorting the five-column tilings by their first block gives $5+3$. Sorting them by the number of horizontal pairs gives $1+4+3$. Both count eight tilings. The first method extends readily to larger boards. The second tells us how many tilings use each possible number of horizontal dominoes.
  ]

  In Section 6 we will examine how to turn a successful search into a mathematical argument that another reader can check, one inference at a time.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 5]

  State your method and explain why it gives a complete answer. Use the same tiling convention as in Section 5.1.

  #block(breakable: false)[
    #prompt([5.1])[A student has ten dominoes and a two-by-six board. Restate the difference between “are there enough pieces?” and “can every piece be used?” Answer both questions.]
  ]

  #block(breakable: false)[
    #prompt([5.2])[A board has two rows and seven columns. Find every possible pair $(v,h)$ of counts of V and H blocks. Can a tiling use exactly three horizontal dominoes?]
  ]

  #block(breakable: false)[
    #prompt([5.3])[Use the first-block split to count tilings of a two-by-eight board. How many begin with H and end with V?]
  ]

  #block(breakable: false)[
    #prompt([5.4])[Count the tilings of a two-by-six board by grouping them according to the number of H blocks. Check against the recurrence.]
  ]

  #block(breakable: false)[
    #prompt([5.5])[Start at 4. At each move either add 3 or double. Find every way of reaching 20 in exactly three moves.]
  ]

  #block(breakable: false)[
    #prompt([5.6])[A machine squares a real input, subtracts 4 and takes the absolute value. Find every input giving 5. Which backward branch fails?]
  ]

  #block(breakable: false)[
    #prompt([5.7])[Find every unordered pair of positive integers with sum 14 and product at least 45. Use a distance from the average.]
  ]

  #block(breakable: false)[
    #prompt([5.8])[Give the greatest rectangular area obtainable with 30 whole one-metre panels. Explain why the nearest competing dimensions give less area.]
  ]

  #block(breakable: false)[
    #prompt([5.9])[A student has 600 matches. Find the largest complete square grid possible. How many extra matches would be needed for the next stage?]
  ]

  #block(breakable: false)[
    #prompt([5.10])[A student rejects all integers above 2 as solutions of $(n-5)^2<=4$ because 2 fails. Diagnose the error and give the full solution set.]
  ]

  #block(breakable: false)[
    #prompt([5.11])[A staircase can be climbed one or two steps at a time. How many ordered ways reach the top of five steps? Explain the connection with tilings.]
  ]

  #block(breakable: false)[
    #prompt([5.12])[For a two-by-five board a student counts tilings beginning with V and tilings ending with V, then adds the counts. Find the number with at least one of these properties and explain the correction.]
  ]

]
