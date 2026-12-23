#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let readings(n, ..cells) = align(center, table(columns:n, align:center, stroke:none,
  inset:5pt, fill:(x,y)=>if y==0 or x==0 {rgb("#e4eff9")}, ..cells.pos()))
#let pair(a,b,left,right) = block(breakable:false)[
  #grid(columns:(1fr,1fr),gutter:7pt,
    image("figures/"+a+".svg",width:100%),image("figures/"+b+".svg",width:100%),
    align(center,left),align(center,right))
]

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[From Geometric Area to the~Definite~Integral]
  #h2[Areas under curves]

  A glazier has to cut a window from a rectangular sheet. The bottom edge is two metres long. The left edge is one metre high and the right edge is five metres high. The top follows the curve $y=1+x^2$, where both coordinates are measured in metres. How much glass will the finished window contain?

  #pair("region","uniform",[The finished window],[A first estimate using strips])

  To specify the region, move a vertical ruler along the bottom edge. At position $x$ the glass extends from $y=0$ to $y=1+x^2$. Thus every point in the glass satisfies both
  $ 0 <= x <= 2 quad "and" quad 0 <= y <= 1+x^2. $

  #example("2.1",title:"Replacing the curve by a straight cut",solution:[
    The straight cut joins $(0,1)$ to $(2,5)$ and has equation $y=1+2x$. The resulting trapezium has area $2(1+5)/2=6$ square metres. At any position the extra height is $2x-x^2=x(2-x)$. This is positive between 0 and 2. The straight cut leaves extra glass all along the interior.
  ])[Would the trapezium formed by joining the two top corners give an underestimate or an overestimate?]

  #activity([2.1])[Draw the horizontal line $y=1$. What area can you account for immediately? Now replace the top by two straight segments passing through $(0,1)$, $(1,2)$ and $(2,5)$. Find the new estimate. Check which side of the curve the second segment lies on.]

  #pagebreak(weak:true)
  #h2[Partitions of intervals]

  The straight cuts gave us a useful check. Rectangular strips offer a different advantage. The same calculation works for every strip, however complicated the top edge becomes. First we must decide where each strip begins and ends.

  A *partition* $P$ of $[a,b]$ is a finite ordered list of points
  $ a=x_0 < x_1 < dots < x_n=b. $
  The first index is zero, so $n+1$ points give $n$ subintervals. Strip $i$ runs from $x_(i-1)$ to $x_i$ and has width $Delta x_i=x_i-x_(i-1)$. Adding the widths cancels all the interior coordinates, leaving $b-a$.

  #example("2.2",title:"Reading coordinates as widths",solution:[
    Subtract neighbouring coordinates, working from left to right.
    #readings(4,[$i$],[Left edge],[Right edge],[$Delta x_i$],
      [1],[0],[0.5],[0.5],[2],[0.5],[1],[0.5],[3],[1],[2],[1])
    The widths add to 2 metres. The last strip is as wide as the first two together.
  ])[For the window, place cuts at 0, 0.5, 1 and 2 metres. Find the three widths and check their sum.]

  #h3[The widest interval]

  A *uniform partition* divides the length equally, so every width is $(b-a)/n$ and $x_i=a+i(b-a)/n$. The partition in Example 2.2 is *non-uniform*. To describe how coarse a partition can be anywhere along the window, we use its *mesh*, the greatest width:
  $ norm(P)= max_(1 <= i <= n) Delta x_i. $
  Here $norm(P)=1$ metre, although the average width is only $2/3$ metre. A large error in the last strip cannot be ruled out by the narrowness of the first two.

  #activity([2.2])[Insert one new cut at 0.25 m. Find the mesh. Start again from Example 2.2 and place just one cut so that the mesh becomes as small as possible. Explain your choice.]

  #pagebreak(weak:true)
  #h2[Constructing Riemann sums]

  Keep the cuts at $0,0.5,1,2$. In each strip choose a position where you will measure the height. A dot on the curve marks each measurement below. Before calculating, identify the strip in which the choice makes the greatest difference.

  #pair("left","right",[Measure at the left edge],[Measure at the right edge])

  #example("2.3",title:"Same cuts, different estimates",solution:[
    At the four cuts the heights are $1,1.25,2,5$. Use each width twice, once with the height at either end.
    #readings(4,[Width],[Left area],[Right area],[Difference],
      [0.5],[0.5],[0.625],[0.125],
      [0.5],[0.625],[1],[0.375],
      [1],[2],[5],[3],
      [Total],[3.125],[6.625],[3.5])
    The curve rises throughout. Every left rectangle fits inside the window and every right rectangle covers its strip. The area in square metres therefore lies between 3.125 and 6.625. The last strip alone accounts for 3 of the 3.5 square metres of uncertainty.
  ])[Calculate the left and right endpoint sums. Which strip contributes most to the gap?]

  #activity([2.3])[Use the same cuts for the decreasing function $g(x)=5-x^2$. Find both endpoint sums. Which one is larger? Check your arithmetic by adding the two left sums for $f(x)=1+x^2$ and $g(x)$. What shape explains the result?]

  #pagebreak(weak:true)
  #h3[Measuring inside a strip]

  At the midpoint of the final strip the window is $1+1.5^2=3.25$ metres high. Compare this with the mean of the two end heights, $(2+5)/2=3.5$. Averaging the positions and then evaluating the function can give a different answer from averaging the heights.

  #align(center,image("figures/middle.svg",width:51%))

  #example("2.4",title:"Midpoints on an uneven partition",solution:[
    The midpoint of $[u,v]$ is $(u+v)/2$. Here the sample positions are $0.25,0.75,1.5$. The heights are $1.0625,1.5625,3.25$. Keeping each width beside its own height gives
    $ M &= 0.5(1.0625)+0.5(1.5625)+1(3.25) \
        &= 4.5625. $
    The estimate lies between the endpoint sums, as it must for this increasing function.
  ])[Estimate the window area using the midpoint of each strip.]

  #activity([2.4])[Average the two endpoint sums from Example 2.3. Compare the result with the midpoint sum. Sketch a single midpoint rectangle on $[1,2]$. Which part sticks out of the window and which part misses glass?]

  A midpoint rectangle can do both at once. The two errors may partly cancel. To decide whether the total is too large or too small we need more information about the curve. We shall check this estimate against the exact area at the end of the section.

  #pagebreak(weak:true)
  #h3[Writing one rule for all the choices]

  Imagine a measuring device that can reach only certain spots. In the first strip it measures at the right edge, in the second at the left edge and in the third somewhere inside. Can we still use the readings?

  For a function $f$ and partition $P$, choose a *sample point* $xi_i$ (the Greek letter xi) in each closed subinterval. The only restriction on its position is $x_(i-1) <= xi_i <= x_i$. The list of choices is denoted by $xi$. The corresponding *Riemann sum* is
  $ S(P,xi)=sum_(i=1)^n f(xi_i) Delta x_i. $
  Read the expression from the inside out. Evaluate the height at the chosen position. Multiply by the width of that strip. Then add the products. For a non-negative function this is the combined area of the rectangles.

  #example("2.5",title:"Two strips share a measuring point",solution:[
    The point $0.5$ belongs to both $[0,0.5]$ and $[0.5,1]$. Each of the first two rectangles therefore has height 1.25. The third sample lies in $[1,2]$ and gives height $1+1.75^2=4.0625$. Thus
    $ S(P,xi)=0.5(1.25)+0.5(1.25)+1(4.0625)=5.3125. $
    The first two strips have separate bases. Reusing a height counts each strip just once.
  ])[On the original partition, are $0.5,0.5,1.75$ permissible samples in that order? If so, find the sum.]

  #activity([2.5])[A colleague proposes $0.2,1.1,1.2$. Identify the problem. Change only the offending entry to the midpoint of its strip and calculate the corrected sum for the window.]

  #panel([A check on the notation])[
    The subscript $i$ labels a strip. Its right edge $x_i$ is fixed by the partition. Its sample $xi_i$ can move within the strip. For a left sum set $xi_i=x_(i-1)$, for a right sum set $xi_i=x_i$, and for a midpoint sum set $xi_i=(x_(i-1)+x_i)/2$.
  ]

  #pagebreak(weak:true)
  #h2[Refining approximations]

  A *refinement* keeps every old partition point and inserts one or more new ones. Can you make an area estimate arbitrarily accurate simply by inserting more points? Compare the left sums in the diagrams.

  #pair("local","global",[Nine strips, mesh 1],[Eight strips, mesh 0.25])

  #example("2.6",title:"A strip that never gets narrower",solution:[
    The last strip always contributes 2 to the left sum and 5 to the right sum. Its gap remains 3. Even the left estimate alone has a persistent error. On $[1.5,2]$ the true height is at least 3.25 and the rectangle height is 2. The missed area there alone is at least $0.5(3.25-2)=0.625$ square metres.
  ])[Keep dividing the first metre into smaller intervals but leave $[1,2]$ intact. Can the left estimates approach the true area?]

  The number of strips tends to infinity in this experiment. The mesh stays at 1. For the window we need a sequence of partitions whose widest strip also becomes small. Uniform partitions achieve this since their mesh is $2/n$.

  #activity([2.6])[Start with the nine strips on the left. Bisect the widest strip once. What is the new mesh? How many more cuts are needed to achieve a mesh of at most 0.25? Describe where to put them.]

  #pagebreak(weak:true)
  #h3[How much can the sample points matter?]

  Let $L(P)$ and $R(P)$ denote the left and right sums for the window. Since $f$ increases, every permitted sample gives a height between its two endpoint heights. Multiplying by the positive widths and adding gives
  $ L(P) <= S(P,xi) <= R(P). $
  The area $A$ is also between these bounds. Consequently the distance between $S(P,xi)$ and $A$ cannot exceed the gap.

  #example("2.7",title:"A bound that works for uneven strips",solution:[
    Subtract the two sums strip by strip. Each height increase is non-negative, so replacing its width by the largest width can only increase the result.
    $ R(P)-L(P) &= sum_(i=1)^n (f(x_i)-f(x_(i-1))) Delta x_i \
      &<= norm(P) sum_(i=1)^n (f(x_i)-f(x_(i-1))) \
      &= norm(P)(f(2)-f(0)) = 4 norm(P). $
    The middle sum telescopes. Every height at an interior cut occurs once with each sign. When all widths are equal, the inequality becomes an equality.
  ])[Find a bound on the gap using only the mesh and the heights at the two ends of the window.]

  #activity([2.7])[For the original three strips, compare this bound with the actual gap. For $n$ equal strips find the smallest $n$ that makes the gap strictly less than 0.05 square metres.]

  This explains why the choice of samples eventually ceases to matter. Given any positive tolerance $epsilon$, choose a mesh smaller than $epsilon/4$. Every permitted estimate then differs from the area by less than $epsilon$.

  Where did we use the fact that the curve rises? For a curve with a peak inside a strip, both endpoints might be below the peak. The next section will examine how to describe the integral in greater generality.


  #pagebreak(weak:true)
  #h2[Exact area through limits]

  We have shown why different choices of samples lead to the same area for the window. We are now free to choose the sum that is easiest to evaluate. First test the method on two shapes whose areas we already know.

  #example("2.8",title:"A rectangular pane",solution:[
    Every sample gives the same height $c$. Hence
    $ S(P,xi)=sum_(i=1)^n c Delta x_i = c(b-a). $
    This is the area of the rectangle for every partition. Taking a limit leaves the value unchanged. For $c=3$ on $[2,7]$ the area is $3(7-2)=15$ square units.
  ])[Show that a constant height $c>=0$ on $[a,b]$ gives an exact result even with unequal strips.]

  #activity([2.8])[A horizontal shelf has depth 0.6 m from position 1.2 m to position 3.7 m. Put a cut at position 2 m. Calculate the area in two pieces and check it in one step.]

  #h3[A straight edge with a slope]

  A function of the form $f(x)=m x+c$ is called *affine*. Over any single strip of width $w$, suppose the end heights are $u$ and $v$, both non-negative. The region is a trapezium. Its area is the average height times the width, $w(u+v)/2$.

  At the halfway point the line has risen by exactly half its total rise. Its height is therefore $u+(v-u)/2=(u+v)/2$. A single midpoint rectangle has exactly the area of the trapezium. This explains why the small triangle that sticks out at one end exactly replaces the small triangle missed at the other.

  The same argument works separately on every strip of any partition. Let us check that even a right sum, which can miss this balance at every finite stage, leads to the same limit.

  #pagebreak(weak:true)
  #h3[From a finite overestimate to a trapezium]

  #example("2.9",title:"The straight cut revisited",solution:[
    The width is $2/n$ and the right edge of strip $i$ is $2i/n$. Its height is $1+4i/n$. The constant part contributes 2. For the rest, use the sum of the first $n$ integers.
    $ R_n &= sum_(i=1)^n (1+(4i)/n) 2/n \
          &= 2+8/n^2 dot (n(n+1))/2 \
          &= 6+4/n. $
    The term $4/n$ is the excess area. As $n$ tends to infinity, the sum tends to 6. This agrees with the trapezium in Example 2.1. The left sum is smaller by $(2/n)(5-1)=8/n$, so it tends to 6 as well.
  ])[Find the area under $y=1+2x$ on $[0,2]$ as a limit of right sums.]

  #activity([2.9])[Use the formula to calculate the right estimate with four strips. Then calculate the four midpoint heights and the midpoint sum. Explain how one estimate can be exact while the other still has a visible error.]

  #h3[What changes for the curved cut?]

  At the right edge $x_i=2i/n$, the height of the window is $1+((2i)/n)^2$. The constant term still contributes 2. This time we need to add squares. Predict the factor outside the sum of squares before turning the page.

  #panel([Check the scale])[
    Doubling $n$ halves the width. For a fixed index $i$, it also divides the square of the right coordinate by four. Together these factors give one eighth. Look for a denominator of $n^3$ in the contribution from the curved part.
  ]

  #pagebreak(weak:true)
  #h3[The area of the window]

  #example("2.10",title:"An exact answer for the glazier",solution:[
    For the right sum the width contributes $2/n$ and the square contributes $(4i^2)/n^2$. Using the formula from Section 1 gives
    $ R_n &= sum_(i=1)^n (1+((2i)/n)^2) 2/n \
          &= 2+8/n^3 dot (n(n+1)(2n+1))/6 \
          &= 2+4/3 (1+1/n)(2+1/n) \
          &= 14/3+4/n+4/(3n^2). $
    The last two terms tend to zero. The gap is $8/n$, so the left sum has the same limit. The area is $14/3$ square metres.
  ])[Calculate the exact area under $y=1+x^2$ between 0 and 2.]

  #readings(5,[$n$],[Left],[Midpoint],[Right],[Gap],
    [2],[3.0000],[4.5000],[7.0000],[4],
    [4],[3.7500],[4.6250],[5.7500],[2],
    [8],[4.1875],[4.6563],[5.1875],[1],
    [16],[4.4219],[4.6641],[4.9219],[0.5])

  The table uses uniform strips and gives areas to four decimal places. Read across to compare sampling rules, then down to see how a single rule behaves as the mesh shrinks. All three columns approach $4.6666 dots$.

  #activity([2.10])[How much glass would the single straight cut waste compared with the curved cut? By how much does the uneven midpoint estimate of 4.5625 fall short? Give both answers as fractions of a square metre.]

  We can now name the limit. For this non-negative continuous function, the *definite integral* records the area:
  $ integral_0^2 (1+x^2) dif x = 14/3. $
  The limits 0 and 2 specify the horizontal interval. The expression $1+x^2$ gives the height, and $dif x$ identifies the variable whose increments supplied the widths.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 2]

  To estimate an area under a non-negative curve, specify the region first. Sketch the graph, the horizontal axis and the two vertical boundaries. Then make two separate choices.

  #panel([Where to cut and where to measure])[
    A partition $P$ fixes the widths $Delta x_i=x_i-x_(i-1)$. Check that they add to $b-a$. The mesh $norm(P)$ is the greatest width.

    A sample $xi_i$ in each strip fixes its height $f(xi_i)$. The Riemann sum adds the resulting rectangle areas:
    $ S(P,xi)=sum_(i=1)^n f(xi_i) Delta x_i. $
  ]

  *What makes the answer reliable?*

  On an increasing graph the left sum lies below the area and the right sum lies above it, allowing equality. For a decreasing graph the roles reverse. A curve with an interior peak may require different bounds.

  For the increasing window profile, the gap between the endpoint sums is at most $4 norm(P)$. This proves that every sampling choice gives the same limit as the mesh tends to zero. The number of strips alone gives no such guarantee.

  *What makes the answer exact?*

  A finite estimate can already be exact. Every sampling rule works for a constant height, and midpoint sampling works for an affine height. For the quadratic window a finite sum with a known error led to an exact limit.

  *From area back to accumulation*

  The window and pump calculations have the same structure. A window height in metres multiplied by a width in metres gives square metres. A flow in litres per minute multiplied by a duration in minutes gives litres. The axes determine the physical meaning of the result.

  In Section 3 we shall ask what the same limiting process measures when part of the graph lies below the horizontal axis.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 2]

  #prompt([2.1])[Sketch the region given by $1<=x<=3$ and $0<=y<=4-x$. Mark the four corners. Find its area geometrically and check using a single midpoint rectangle.]

  #prompt([2.2])[A partition of $[-1,3]$ has points $-1,-0.5,0,2,3$. List the widths, find the mesh and check the total length. Insert as few points as possible to make the mesh at most 0.75.]

  #prompt([2.3])[For $f(x)=x^2$ on $[0,3]$ use the cuts $0,1,3$. Find the left, right and midpoint sums. Compare the midpoint sum with the average of the endpoint sums.]

  #prompt([2.4])[A student estimates the area for Exercise 2.3 by multiplying the two right heights by the common width 1.5. Find the estimate and explain the error. Would this be the right sum on a uniform partition of two strips?]

  #prompt([2.5])[For $f(x)=2+x$ on $[0,4]$ take the cuts $0,1,3,4$ and samples $0.5,1.5,4$. Calculate the sum. Compare with the exact area and explain any discrepancy strip by strip.]

  #prompt([2.6])[Sketch $f(x)=x(2-x)$ on $[0,2]$. With a single strip, calculate both endpoint sums and the midpoint sum. Does agreement of the endpoint sums prove that the area is zero? Explain.]

  #prompt([2.7])[For an increasing function on $[1,4]$ with $f(1)=2$ and $f(4)=7$, find the gap between endpoint sums for $n$ uniform strips. How many strips guarantee a gap of at most 0.02?]

  #prompt([2.8])[On $[0,1]$ use $n$ equal strips and right endpoints to find the area under $f(x)=3+2x^2$ by taking a limit. State why the limit of these particular sums gives the area.]

  #prompt([2.9])[A designer proposes a second window with profile $y=1+x^3$ on $[0,2]$. Use the sum of cubes to find its area. At which interior position do the two curved profiles cross? Which window needs more glass, and by how much?]
]

