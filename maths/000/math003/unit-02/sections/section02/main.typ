#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#import "../sticks.typ": sticks, row, bend, square, diagrams
#let cells(w,h) = range(h).map(y=>row(w).map(p=>(p.first(),y))).join()
#let board(n, layer:false) = block(width:n*8mm,height:n*8mm,{
  for (x,y) in cells(n,n) {
    let dark = if layer {calc.max(x,y)==n - 1} else {calc.even(x+y)}
    place(top+left,dx:x*8mm,dy:y*8mm,rect(width:8mm,height:8mm,
      stroke:0.45pt+ink,fill:if dark {rgb("#77b69b")} else {pale}))
  }
})

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Patterns, Structures and Conjectures]

  A student has written three numbers in the margin of a page about matches.
  $ 4, quad 12, quad 24 $
  A classmate suggests 40 for the next number. Can you see why? What would you need to know before you could say that 40 was the right answer?

  #h2[Recognising numerical patterns]

  A useful first move is to write down what changes between neighbouring terms. For the three numbers above the increases are 8 and 12. If the next increase is four larger again, we get $24+16=40$. That little word “if” carries the whole prediction.

  #definition("Two simple patterns")[
    In an *arithmetic* sequence we add a fixed difference to each term. In a *geometric* sequence we multiply each term by a fixed factor. For nonzero terms we can test the second pattern by dividing each term by its predecessor.
  ]

  #block(breakable: false)[
    #example("2.1", title: "Two ways to grow", solution: [
      The first list has successive differences of 3, giving 16 next. The second has successive ratios of 2, giving 64 next. In the margin list the differences are 8 and 12, and the ratios are 3 and 2. Neither quantity stays fixed.
    ])[Compare the lists $4,7,10,13$ and $4,8,16,32$. Suggest a continuation of each and explain why neither rule fits $4,12,24$.]
  ]

  #block(breakable: false)[
    #activity([2.1])[Starting at 6, one sequence adds 3 and another multiplies by $3/2$. Find the first four terms of each. At which term can you first distinguish the rules?]
  ]

  #pagebreak(weak:true)
  #h3[Looking at what stays the same]

  The numbers in the margin grow, yet all three leave remainder zero when divided by 4. A pattern can concern a property of each term even when the sizes of the terms change rapidly.

  Consider powers of 3. Computing the entire value of $3^100$ would be an unnecessarily long way to find its final digit.

  #chart(7,[$n$],[0],[1],[2],[3],[4],[5],
    [$3^n$],[1],[3],[9],[27],[81],[243],
    [*Last digit*],[1],[3],[9],[7],[1],[3])

  #block(breakable: false)[
    #example("2.2", title: "Why does the cycle repeat?", solution: [
      A number ending in $d$ has the form $10k+d$. Multiplication by 3 gives $30k+3d$, so the new final digit depends only on $d$. Starting at 1 we obtain 3, 9, 7 and then 1 again. The same steps now repeat. Since $100=4 times 25$, the final digit is 1.
    ])[Find the final digit of $3^100$ and explain why the pattern must continue.]
  ]

  #block(breakable: false)[
    #activity([2.2])[Find the final digits of $2^1$ through $2^6$. Use them to decide whether $2^37+3^37$ is even or odd and whether it is divisible by 5. Explain why you start the cycle at exponent 1.]
  ]

  #panel([Choosing a useful observation])[
    For parity, keep just the remainder on division by 2. For a final decimal digit, keep the remainder on division by 10. The starting position of a cycle matters as much as its length.
  ]

  #pagebreak(weak:true)
  #h2[Recognising geometric patterns]

  The student now shows us the drawings that went with the margin notes. Each figure is a complete square grid. Every unit edge uses one match, including the internal edges.

  #diagrams(..range(1,5).map(n=>(sticks(cells(n,n),side:7mm),[Stage #n])))

  The stage number gives the number of cells along one side. At first glance several quantities seem to grow together. Count the cells, the matches along the outside and the matches in the whole grid separately.

  #chart(5,[*Stage*],[1],[2],[3],[4],
    [*Cells*],[1],[4],[9],[16],
    [*Outside matches*],[4],[8],[12],[16],
    [*All matches*],[4],[12],[24],[40])

  #block(breakable: false)[
    #example("2.3", title: "Counting in two directions", solution: [
      There are five horizontal lines with four matches on each. A quarter turn takes the horizontal lines to the vertical lines, giving another twenty matches. Every match has one of these two directions, so the total is forty.
    ])[Check the fourth entry in the last row without counting forty individual matches.]
  ]

  #block(breakable: false)[
    #activity([2.3])[Draw a grid three cells wide and two cells high. Count the horizontal and vertical matches separately. Does the quarter-turn shortcut still work? Which reflections preserve the grid?]
  ]

  The drawings explain why doubling a count worked for the square. Before using symmetry, name the transformation and check that it matches the two groups you want to count.

  #pagebreak(weak:true)
  #h3[Repeated tiles and growing layers]

  Imagine replacing the matches by square tiles. To move from one stage to the next, leave the old square in the upper left corner. The darker tiles show what you add.

  #diagrams(..range(2,5).map(n=>(board(n,layer:true),[Stage #n])))

  #block(breakable: false)[
    #example("2.4", title: "Counting a corner once", solution: [
      The bottom row contributes $n$ tiles. Above the corner, the new right column contributes $n-1$ more. This gives $2n-1$. At stages 2, 3 and 4 the totals are 3, 5 and 7. Counting two full sides would count the corner twice.
    ])[Why do the new layers contain 3, 5 and 7 tiles? How many tiles form the layer at stage $n$ for $n>=2$?]
  ]

  A *tiling* covers a region without gaps or overlaps. Let a domino cover two neighbouring cells sharing a side. On a chequered board each domino must cover one dark cell and one light cell.

  #diagrams((board(3),[Nine cells]),(board(4),[Sixteen cells]))

  #block(breakable: false)[
    #activity([2.4])[Explain why the three-by-three board cannot be tiled with dominoes. Give a construction for the four-by-four board. Would the same construction work for any even side length?]
  ]

  A count of colours can rule out a tiling. In the successful case the repeated pair of cells gives a construction that tells us exactly where each domino goes.

  #pagebreak(weak:true)
  #h2[Describing patterns mathematically]

  A diagram tells you which objects to count. A table makes changes visible. A formula can answer a question about a stage too large to draw. To move between these representations, first say what the index measures.

  #definition("Explicit formula")[
    An explicit formula gives a term directly from its index. Here $M_n$ is the total number of matches in a complete square grid of side $n$ cells, where $n$ is a positive integer.
  ]

  #block(breakable: false)[
    #example("2.5", title: "From a sentence to a formula", solution: [
      There are $n+1$ horizontal lines of $n$ matches each, and as many vertical matches. Hence
    $ M_n=2n(n+1). $
    Substituting 50 gives $2 times 50 times 51=5100$. No earlier stage is needed.
    ])[Translate “one more line than there are cells along a side, with one match per cell along each line, in two directions” into a formula. Find the count at stage 50.]
  ]

  #block(breakable: false)[
    #activity([2.5])[Let $H(w,h)$ count all matches in a complete rectangle $w$ cells wide and $h$ cells high. Derive an expression. Check it on the three-by-two rectangle and on a single row.]
  ]

  Setting $w=h=n$ in the rectangular formula gives $2n^2+2n$. Factoring out $2n$ recovers the square formula. The two expressions look different because one groups matches by direction while the other separates the terms by powers of $n$.

  #pagebreak(weak:true)
  #h3[Describing the change instead]

  Suppose you have already built a large square grid. The practical question might be how many *extra* matches to take from the box. Subtracting one total from the next reveals a simple rule.

  #chart(6,[$n$],[1],[2],[3],[4],[5],
    [$M_n$],[4],[12],[24],[40],[60],
    [*Added since last stage*],[–],[8],[12],[16],[20])

  #definition("Recursive description")[
    A recursive description gives starting values and a rule for obtaining later terms from earlier ones. For these grids we can use
    $ M_1=4, quad M_n=M_(n-1)+4n quad (n>=2). $
  ]

  #block(breakable: false)[
    #example("2.6", title: "Which index belongs in the rule?", solution: [
      Subtracting the totals gives
    $ M_n-M_(n-1)=2n(n+1)-2(n-1)n=4n. $
    The move from $n$ to $n+1$ therefore adds $4(n+1)$. For instance, moving from stage 3 to 4 adds 16, not 12.
    ])[Explain the increase $4n$ from the formula for $M_n$. How would you write the rule starting from the current stage $n$ and moving to the next one?]
  ]

  #block(breakable: false)[
    #activity([2.6])[Let $C_n$ count the cells at stage $n$. Give an explicit formula and a recursive description based on the darker layers. Verify that both give the same fifth term.]
  ]

  #panel([Why give a starting value?])[
    Imagine recording the matches in the grid together with two unused spares. The increases would be identical, yet every total would be two higher. A rule for changes alone leaves the starting level undetermined.
  ]

  #pagebreak(weak:true)
  #h2[Formulating conjectures]

  “The numbers are always divisible by four.” A reader looking at our table might ask which numbers. The claim fails for the count of cells at stage 3, yet it holds for the outside matches and looks promising for the total.

  #definition("A testable conjecture")[
    A conjecture is a claim proposed for investigation. Specify the objects, the conditions on them and the property you expect. A universal conjecture should make it possible to say precisely what would count as a counterexample.
  ]

  #block(breakable: false)[
    #example("2.7", title: "Making “always” precise", solution: [
      For every positive integer $n$, the total number of matches in a complete $n$ by $n$ grid is divisible by 4. In symbols,
    $ ∀ n in \{1,2,3,dots\}, quad 4 ∣ M_n, $
    where $4 ∣ M_n$ means that 4 divides $M_n$. A single allowed stage with a nonzero remainder on division by 4 would refute the claim.
    ])[State the conjecture about the total match count in words and symbols. What would refute it?]
  ]

  A search for such a stage might take a long time. Instead look at the factors in $2n(n+1)$. One of the consecutive integers $n$ and $n+1$ is even. Together with the factor 2 at the front, this gives a factor of 4. Our conjecture is now established for the entire stated domain.

  #block(breakable: false)[
    #activity([2.7])[A student extends the claim to every complete rectangular grid. Find a small counterexample. Then identify a different family of rectangles for which the claim holds by using the row formula $3w+1$.]
  ]

  #pagebreak(weak:true)
  #h3[Deciding what to count]

  How many squares can you see in a two-by-two grid? Earlier we counted only unit cells. This time count every square whose entire boundary follows grid lines. The outer frame now counts as well.

  #diagrams((sticks(square),[Four small and one large]),(sticks(cells(3,3)),[How many of each size?]))

  #block(breakable: false)[
    #example("2.8", title: "Naming the choices", solution: [
      The left edge can start in the first or second column of cells. The top edge can start in the first or second row. Each of the $2 times 2=4$ choices determines one square. With nine unit squares and one full frame the total is fourteen.
    ])[In the three-by-three grid, how many squares have side length 2? Use the position of the top left corner to avoid counting a square twice.]
  ]

  #block(breakable: false)[
    #activity([2.8])[Let $n$ be the grid width and $k$ the side length of a square to be counted. Propose a formula for the number of positions. State the allowed values of $k$ and check both extremes.]
  ]

  For a four-by-four grid, counting by increasing side length now gives
  $ 4^2+3^2+2^2+1^2=30. $
  The same reasoning gives a general description. For each positive integer $n$ the number of squares with boundaries along the grid is
  $ S_n=1^2+2^2+dots+n^2. $
  Each square has exactly one side length and one top left corner. These two facts explain why the count includes every square once.

  #pagebreak(weak:true)
  #h2[Investigating and refining conjectures]

  The first few terms of a pattern are often the easiest to obtain. The most informative test may lie elsewhere. Try to find a case where the feature you rely on changes or disappears.

  #block(breakable: false)[
    #example("2.9", title: "An outer ring of cells", solution: [
      At stage 2 all four cells touch the outside and the formula gives 4. At stage 1 the only cell touches the outside, but the formula gives 0. The proposed domain includes a counterexample.
    ])[A student counts the cells touching the outside of a square grid. For sides 3, 4 and 5 the counts are 8, 12 and 16. The student suggests $B_n=4n-4$ for every positive integer $n$. Test the smallest stages.]
  ]

  #diagrams(..range(1,5).map(n=>(
    block(width:n*7mm,height:n*7mm,{
      for (x,y) in cells(n,n) {
        let rim = x==0 or y==0 or x==n - 1 or y==n - 1
        place(top+left,dx:x*7mm,dy:y*7mm,rect(width:7mm,height:7mm,stroke:0.45pt+ink,fill:if rim {rgb("#77b69b")} else {white}))
      }
    }),[Stage #n])))

  #block(breakable: false)[
    #activity([2.9])[Explain why the formula works for every $n>=2$ by counting the top and bottom rows first. Give a corrected rule including stage 1.]
  ]

  At stage 1 the top and bottom rows coincide. We now know exactly which step failed. That information is more useful than a list of successful tests up to stage 100.

  #pagebreak(weak:true)
  #h3[Choosing a test that can fail]

  Let $F(n)=n^2+n+11$ for non-negative integers $n$. The first few values suggest that $F(n)$ might always be prime. A prime is an integer greater than 1 whose only positive divisors are 1 and itself.

  #chart(7,[$n$],[0],[1],[2],[3],[4],[5],
    [$F(n)$],[11],[13],[17],[23],[31],[41])

  #block(breakable: false)[
    #example("2.10", title: "Making a factor appear", solution: [
      Choose $n=10$ so that $n+1=11$. Then $F(10)=10 times 11+11=121=11^2$. The factor 11 is strictly between 1 and 121. The claim fails. At $n=0$ divisibility by 11 alone would have told us nothing against primality, since the output is 11 itself.
    ])[Use $F(n)=n(n+1)+11$ to choose a positive input where 11 divides the output. Why would that settle the conjecture?]
  ]

  #block(breakable: false)[
    #activity([2.10])[Find a whole family of positive inputs for which $F(n)$ is composite. Then investigate whether the weaker claim “$F(n)$ is always odd” holds on the original domain.]
  ]

  #panel([What survived the failed conjecture?])[
    The observed values were all odd primes. Separating “odd” from “prime” gave us two claims to investigate. One admits an entire family of counterexamples. The other follows from the parity of consecutive integers.
  ]

  #pagebreak(weak:true)
  #h3[Several rules can fit the same observations]

  Return to the margin notes $4,12,24$. We know why the grid gives 40 next. Suppose the drawings had been lost. Could another simple construction give a different continuation?

  #block(breakable: false)[
    #example("2.11", title: "Repeating the increases", solution: [
      The alternating rule gives $4,12,24,32,44$. The grid gives $4,12,24,40,60$. Both match the notes exactly. The fourth term is the first one that distinguishes these two rules.
    ])[Begin with 4. Add 8, then 12, then 8, then 12, alternating for as long as needed. Compare the first five terms with the grid counts.]
  ]

  There is also a way to construct alternatives algebraically. Begin with the grid rule and add a term that vanishes at each observed index.
  $ G_n=2n(n+1)+(n-1)(n-2)(n-3). $
  At $n=1,2,3$ one factor is zero. At $n=4$ the extra term is $3 times 2 times 1=6$. Thus a third candidate for the next number is 46.

  #block(breakable: false)[
    #activity([2.11])[Suppose we also observe the fourth value 40. Modify the extra term to keep all four observations but change the fifth term. What fifth value does your formula predict?]
  ]

  The drawings give evidence of a different kind. Counting lines in an arbitrary complete square grid forces the formula $2n(n+1)$. We can now reject the alternative formulas as counts for those grids because we understand what the numbers measure.

  #pagebreak(weak:true)
  #h3[Testing a proposed explanation]

  Two students compare the outside matches of a square grid with the increase in the total match count. Both quantities give 8 at stage 2, 12 at stage 3 and 16 at stage 4. One student says, “That makes sense. All the new matches lie on the outside.” Does the explanation survive a drawing?

  #let growth(n) = block(width:n*10mm,height:n*10mm,{
    for i in range(n+1) {
      for j in range(n) {
        let colour = if i==n or j==n - 1 {rgb("#b55423")} else {ink}
        for flat in (true,false) {
          let x = if flat {j} else {i}
          let y = if flat {i} else {j}
          place(top+left,dx:x*10mm,dy:y*10mm,line(
            end:if flat {(10mm,0pt)} else {(0pt,10mm)},stroke:1.8pt+colour))
        }
      }
    }
  })
  #diagrams((growth(2),[Stage 2]),(growth(3),[Stage 3]),(growth(4),[Stage 4]))

  The old grid stays in the upper left corner. Green segments were already present and orange segments are new.

  #block(breakable: false)[
    #example("2.12", title: "Right number, wrong explanation", solution: [
      The divider between the first two cells in the new bottom row is new and internal. The first match on the top edge is old. The new bottom and right edges give six boundary matches. The extensions of the top and left edges give two more. Four new internal matches bring the total to twelve.
    ])[At stage 3, find a new internal match and an old boundary match. Count how many new matches are on the boundary and how many are inside.]
  ]

  #block(breakable: false)[
    #activity([2.12])[For $n>=2$, count the new boundary matches and the new internal matches separately. Does their sum agree with the outside perimeter in match units?]
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 2]

  A list of numbers can suggest a pattern. To investigate it, examine differences, ratios, parity or remainders. State the rule behind your prediction so that someone else can test it.

  *Choose what to count.* In a square grid, cells, boundary matches and total matches follow different rules. Symmetry lets you count one group and transfer the result to another. Check that the symmetry really preserves the figure.

  #chart(3,[*At stage $n$*],[*Direct count*],[*Increase from stage $n-1$*],
    [Cells],[$n^2$],[$2n-1$],
    [Boundary matches],[$4n$],[4],
    [All matches],[$2n(n+1)$],[$4n$])

  The direct counts start at $n=1$. The increases apply for $n>=2$. To use the final column recursively, supply the starting values 1, 4 and 4 respectively.

  *State a conjecture precisely.* Give the domain, construction and property. Seek a counterexample where a feature of the argument changes. The smallest grid defeated the outer ring formula because its top and bottom rows coincided.

  *Separate the claim from its explanation.* The new matches and the perimeter have equal counts, yet the two collections differ. A correct prediction can come with an incorrect explanation.

  #panel([Looking ahead])[
    We used the same fact about consecutive integers to explain a multiple of four in a grid and an odd output in a polynomial. Section 3 explores how recognising a common structure can help us carry an argument from one problem to another.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 2]

  Give a reason for each answer. If a continuation depends on a choice of rule, state your choice.

  #block(breakable: false)[
    #prompt([2.1])[Continue $18,12,8$ with a constant ratio. Continue $18,12,6$ with a constant difference. Give two more terms in each case.]
  ]

  #block(breakable: false)[
    #prompt([2.2])[Find the last digit of $7^53$. Explain why the digits repeat. Is $7^53+3^53$ divisible by 10?]
  ]

  #block(breakable: false)[
    #prompt([2.3])[A rectangle of cells has width $n$ and height 2. Draw the first three stages and give the total match counts. Find a direct rule and a recursive rule.]
  ]

  #block(breakable: false)[
    #prompt([2.4])[A four-by-four chequered board loses two diagonally opposite corner cells. Can the remaining cells be tiled with dominoes? Explain why counting the total area alone is inconclusive.]
  ]

  #block(breakable: false)[
    #prompt([2.5])[A staircase has rows of 1, 2, up to $n$ cells, aligned on the left. Give a recursive count. Rotate a copy through a half turn and fit the two together to find an explicit count.]
  ]

  #block(breakable: false)[
    #prompt([2.6])[How many squares of side 3 have boundaries on a five-by-five grid? How many squares are there altogether under this convention?]
  ]

  #block(breakable: false)[
    #prompt([2.7])[A student claims that all square grids have an even number of cells. State a corrected conjecture giving exactly the side lengths for which this holds. Justify it.]
  ]

  #block(breakable: false)[
    #prompt([2.8])[A rectangular grid is $w$ cells wide and $h$ high. Find the number of cells touching the outside for $w,h>=2$. Test your formula at $w=1$, $h=5$ and repair it for a single column.]
  ]

  #block(breakable: false)[
    #prompt([2.9])[Test the conjecture that $n^2+n+17$ is prime for every non-negative integer $n$. Choose a case using a factor of the expression.]
  ]

  #block(breakable: false)[
    #prompt([2.10])[Give two formulas for the observations $1,4,9,16$ at indices 1 to 4 that differ at index 5. Explain how each fits the data.]
  ]

  #block(breakable: false)[
    #prompt([2.11])[Can a complete square grid use exactly 84 matches? Can it use exactly 100? Explain why divisibility by 4 alone cannot decide both questions.]
  ]

  #block(breakable: false)[
    #prompt([2.12])[A student claims that every square grid has more internal matches than boundary matches. Find the first stage where this holds and show that it continues.]
  ]

]
