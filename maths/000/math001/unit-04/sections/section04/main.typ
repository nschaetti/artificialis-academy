#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Systems of Linear Equations]

  The printer has found both receipts. Ten pages cost CHF 4.70 and thirty cost CHF 11.70. Someone suggests dividing each total by its page count. Try it. How can a page appear to cost less on the longer job if the price list never changed?

  Both averages include a share of the setup fee. There is a way to measure the cost of extra pages without knowing that fee. Keep the receipts beside you as we develop two ways to do it.

  #h2[Relationships involving several unknowns]

  Write $f$ for the setup fee in francs and $r$ for the rate in francs per page. Cover the second receipt. The first one tells us exactly how much to charge for ten pages, but how much freedom does it leave in setting the two prices?

  #block(breakable: false)[
    #definition("Linear equation in two unknowns")[A *linear equation in two unknowns* can be written as $a x+b y=c$, where $a,b,c$ are fixed numbers and at least one of $a,b$ is non-zero. An *ordered pair* $(x,y)$ gives the value of $x$ first and that of $y$ second. It solves the equation if substitution makes the equality true.]
  ]

  #block(breakable: false)[
    #example("4.1", title: "A choice of price lists", solution: [
      Choose $r=0.25$. Then $f=4.70-2.50=2.20$. Choosing $r=0.35$ gives $f=1.20$. An extra cent on each of ten pages adds ten cents, so the fee must fall by ten cents.
    ])[Find two possible price lists for $f+10r=4.70$. What happens to the fee if the page rate rises by one cent while this bill stays fixed?]
  ]

  #block(breakable: false)[
    #activity([4.1])[Give two more pairs $(f,r)$ for this receipt. If both prices must be non-negative, what is the largest possible page rate?]
  ]

  Products deserve a closer look. In $10r$ the multiplier is known. In $p r$ both factors could be unknown. The question we ask determines which symbols stand for numbers we already know.

  #block(breakable: false)[
    #example("4.2", title: "Which quantities are fixed?", solution: [
      The first equation has fixed coefficients $1$ and $20$. The second becomes $p r=10$. Doubling $p$ halves the required rate, and the product of unknowns prevents a linear form.
    ])[A job costs CHF 12. With $20$ pages, is $f+20r=12$ linear in $f,r$? What if the fee is CHF 2 and both page count and rate are unknown?]
  ]

  #block(breakable: false)[
    #activity([4.2])[A rectangle has sides $x,y$. Decide which conditions are linear in these lengths. Its perimeter is $30$, its area is $50$, and its length $x$ is twice its width $y$. Write each condition separately.]
  ]

  Uncover the thirty-page receipt. We assume that both jobs incurred one setup each, with the same fee and rate. The brace below means that the two statements must hold together.
$ cases(f+10r=4.70, f+30r=11.70) $

  #block(breakable: false)[
    #definition("System of simultaneous equations")[A *system* is a collection of equations involving the same unknowns. A *solution of the system* assigns values that satisfy every equation simultaneously.]
  ]

  #figure(table(columns: 4, align: center, inset: 5pt, stroke: 0.45pt + rgb("#73988b"), fill: (_, j) => if j == 0 { rgb("#daf0e6") }, [$f$], [$r$], [Ten pages], [Thirty pages], [2.20], [0.25], [4.70], [9.70], [1.20], [0.35], [4.70], [11.70], [0.30], [0.38], [4.10], [11.70]), caption: [Three possible price lists. Read across a single row to test both receipts. All totals are in francs.])

  #block(breakable: false)[
    #example("4.3", title: "Reading across the table", solution: [
      The middle row produces both recorded totals. Combining the other entries gives $2.20+10(0.38)=6.00$ francs on the first job alone. The pair must survive both tests unchanged.
    ])[Why can we use the middle row? Could we take the fee from the first row and the rate from the last?]
  ]

  #block(breakable: false)[
    #activity([4.3])[Test $(3,2)$, $(2,3)$ and $(4,1)$ against $x+y=5$ and $2x+y=8$. Explain why order matters.]
  ]

  Finding a pair in a table leaves an open question. Could another pair outside the table also work? Before we answer, consider what makes a second observation useful.

  #block(breakable: false)[
    #example("4.4", title: "A duplicate receipt", solution: [
      Two separate setups give $2f+20r=9.40$. Dividing by two recovers the first equation. Every pair that fitted before still fits.
    ])[A clerk offers the total for two identical ten-page jobs, CHF 9.40. Does that determine the prices when combined with the first receipt?]
  ]

  #block(breakable: false)[
    #activity([4.4])[A single twenty-page job costs CHF 8.20. Compare the predictions from the first two rows of the table. Why does this receipt help?]
  ]

  #h2[The substitution method]

  Suppose the page rate were given to you. The first receipt would then tell you the fee. We can perform that step even before we know the rate, by keeping the answer as an expression.

  #block(breakable: false)[
    #definition("Substitution")[Use one equation to express an unknown in terms of the other. In the remaining equation replace that unknown by the *entire expression* equal to it. Keep the first relationship so you can recover the missing value.]
  ]

  #block(breakable: false)[
    #example("4.5", title: "Recovering the lost price list", solution: [
      The first receipt gives $f=4.70-10r$. Replace $f$ in the second. $ (4.70-10r)+30r=11.70 $ Combining the two page terms gives $20r=7.00$, so $r=0.35$. Return to the first relationship to get $f=4.70-3.50=1.20$. The totals are CHF 4.70 and CHF 11.70 as required. Every solution had to give this rate and fee, so the pair is unique.
    ])[Use substitution to find both prices without trying any pairs.]
  ]

  #block(breakable: false)[
    #activity([4.5])[A different printer charges CHF 5 for ten pages and CHF 13 for thirty. Use substitution to recover the fee and page rate. Predict the price of fifty pages.]
  ]

  Why does this work in both directions? Any pair satisfying the first equation has exactly the fee we wrote down. Conversely, once the reduced equation is solved, defining the fee by that expression makes the first equation true and restores the second.

  #block(breakable: false)[
    #example("4.6", title: "Replacing a whole group", solution: [
      Write $3x-2(7-2x)=0$. The multiplier $-2$ acts on both terms, giving $3x-14+4x=0$. Hence $x=2$ and $y=3$. Check that $3(2)-2(3)=0$.
    ])[Solve $y=7-2x$ and $3x-2y=0$. Where is a sign error most likely?]
  ]

  #block(breakable: false)[
    #activity([4.6])[A student substitutes $y=5-3x$ into $2x-4y=8$ and writes $2x-20-12x=8$. Repair the line and solve.]
  ]

  When neither letter is isolated, look for a coefficient of $1$ or $-1$. Choosing it often keeps fractions out of the first few lines.

  #block(breakable: false)[
    #example("4.7", title: "Choosing the simpler subject", solution: [
      Adding $y$ and subtracting nine gives $y=4x-9$. Then $2x+3(4x-9)=1$, so $14x=28$. We obtain $(2,-1)$. Indeed $8-(-1)=9$ and $4-3=1$.
    ])[Solve $4x-y=9$ and $2x+3y=1$.]
  ]

  #block(breakable: false)[
    #activity([4.7])[Solve $3u+2v=16$ and $u-4v=-4$ by making $u$ the subject. Check both equations.]
  ]

  Sometimes both equations already tell us the value of the same quantity. Substitution then amounts to equating two expressions.

  #block(breakable: false)[
    #example("4.8", title: "Two ways to calculate the same bill", solution: [
      At the same distance we need $4+2d=7+1.5d$. The extra CHF 3 at the start is offset by CHF 0.50 per kilometre over six kilometres. Both fares are CHF 16. In the order $(d,C)$ the answer is $(6,16)$.
    ])[At what distance $d$ in kilometres do the fares $C=4+2d$ and $C=7+1.5d$ agree? Give the common fare in francs.]
  ]

  #block(breakable: false)[
    #activity([4.8])[Two tanks hold $V=30-2t$ and $V=6+3t$ litres after $t$ minutes. Find the time and common volume. Give the time in minutes and seconds.]
  ]

  #h2[The elimination method]

  Put the receipts one above the other. Both contain exactly one setup. If we ask how much more the larger job costs, the setup disappears from the comparison.

  #figure(grid(columns: (64pt, 44pt, 51pt, 102pt, 47pt), rows: (23pt,23pt,23pt), align: center + horizon, [30 pages], grid.cell(fill: rgb("#fae6bf"))[$f$], grid.cell(fill: rgb("#cde8dc"))[$10r$], grid.cell(fill: rgb("#92cdb4"))[$20r$], [11.70], [10 pages], grid.cell(fill: rgb("#fae6bf"))[$f$], grid.cell(fill: rgb("#cde8dc"))[$10r$], [], [4.70], [Extra], [], [], grid.cell(fill: rgb("#92cdb4"))[$20r$], [7.00]), caption: [Matching charges cancel when the smaller bill is subtracted. The blocks group charges by type.])

  #block(breakable: false)[
    #definition("Elimination")[To *eliminate* an unknown, combine equations so that its coefficient becomes zero. Keep one original equation alongside the new equation.]
  ]

  #block(breakable: false)[
    #example("4.9", title: "Subtracting matching terms", solution: [
      Subtract the complete first equation from the second. $ (f+30r)-(f+10r)=11.70-4.70 $ This leaves $20r=7$, giving $r=0.35$. No fee appears in that result. Using the smaller receipt gives $f=4.70-10(0.35)=1.20$.
    ])[Find the page rate directly. Why do we keep a receipt afterwards?]
  ]

  #block(breakable: false)[
    #activity([4.9])[Subtract the larger bill from the smaller one instead. What happens if you reverse the subtraction on only one side?]
  ]

  There are two claims here. First, subtracting equal quantities from equal quantities produces a true equality. Second, we can undo the change. Call the equations A and B. From A and the difference B minus A we can reconstruct B by adding A back. Keeping only the difference loses that possibility.

  #block(breakable: false)[
    #example("4.10", title: "Adding opposite terms", solution: [
      The coefficients of $y$ add to zero. Adding left sides and right sides gives $4x=16$. Now $x=4$ and $4-2y=0$, so $y=2$. The first left side is $12+4=16$.
    ])[Solve $3x+2y=16$ and $x-2y=0$. Explain why addition helps.]
  ]

  #block(breakable: false)[
    #activity([4.10])[For $2x+3y=17$ and $5x-3y=4$, find the pair. Give a different pair that satisfies the sum alone.]
  ]

  What if neither adding nor subtracting immediately removes a letter? Multiplying both sides of an equation by the same non-zero number preserves its solutions because we can divide back.

  #block(breakable: false)[
    #example("4.11", title: "Scaling one equation", solution: [
      Double the second equation to get $2x+4y=22$. Subtract the first to obtain $y=3$. Now $x=11-6=5$. Check $10+9=19$ and $5+6=11$.
    ])[Solve $2x+3y=19$ and $x+2y=11$.]
  ]

  #block(breakable: false)[
    #activity([4.11])[Solve $3x-2y=8$ and $x+y=6$ by eliminating $y$. Explain why doubling just the left side of the second equation would fail.]
  ]

  If neither coefficient is a multiple of the other, look for a common multiple. Write down the new totals as soon as you scale each row.

  #block(breakable: false)[
    #example("4.12", title: "Scaling both equations", solution: [
      The smallest positive common multiple of two and three is six. Multiply the first equation by three and the second by two. $ cases(9x+6y=48,10x+6y=52) $ Subtract the upper equation from the lower to get $x=4$. Then $12+2y=16$ gives $y=2$. The second equation reads $20+6=26$.
    ])[Solve $3x+2y=16$ and $5x+3y=26$ by removing $y$.]
  ]

  #block(breakable: false)[
    #activity([4.12])[Solve $4x+3y=18$ and $5x+2y=19$. Choose multipliers to remove $y$. Then list multipliers that would remove $x$ instead.]
  ]

  #block(breakable: false)[
    #example("4.13", title: "Comparing two routes", solution: [
      Substitution gives $3x+(2x+1)=16$, hence $5x=15$. For elimination write the first as $-2x+y=1$ and subtract it from the second. This gives the same $5x=15$ immediately. Either way $x=3$ and $y=7$.
    ])[Solve $y=2x+1$ and $3x+y=16$ by both methods. Where do the routes meet?]
  ]

  #block(breakable: false)[
    #activity([4.13])[Which method would you choose for $7u+6v=20$ and $7u-5v=-2$? Solve, then write the first substitution step for comparison.]
  ]

  #h2[Understanding different solution cases]

  So far the last equation in one unknown has always determined a value. Try changing a single coefficient or total in a system. What does it mean if both letters disappear?

  #block(breakable: false)[
    #example("4.14", title: "One pair survives", solution: [
      Addition forces $2x=6$ and hence $x=3$. The first equation then forces $y=2$. This pair also satisfies the second equation. Every step was reversible, so the solution is unique.
    ])[Combine $x+y=5$ with $x-y=1$. How do we know there cannot be another solution?]
  ]

  #block(breakable: false)[
    #activity([4.14])[Replace $x-y=1$ by $x-y=0$. Find the unique pair over the real numbers. Could the entries count people?]
  ]

  Now replace the second equation by a statement about twice the sum. Before calculating, predict which total would agree with the first equation.

  #block(breakable: false)[
    #definition("Inconsistent system")[A system is *inconsistent* when no assignment satisfies all its equations. A false numerical statement obtained by valid elimination proves inconsistency.]
  ]

  #block(breakable: false)[
    #example("4.15", title: "An impossible total", solution: [
      Twice the first equation gives $2x+2y=10$. Subtracting gives $0=2$. No choice of $x$ and $y$ can repair this contradiction. In particular, putting both equal to zero fails.
    ])[Solve $x+y=5$ and $2x+2y=12$.]
  ]

  #block(breakable: false)[
    #activity([4.15])[A shop records $3a+2b=14$ and $6a+4b=29$ for the same prices. What can you conclude? Can you identify which receipt is wrong?]
  ]

  #block(breakable: false)[
    #definition("Dependent equations")[Two equations are *dependent* here if one is a non-zero multiple of the other. They impose a single linear condition and have infinitely many common real pairs.]
  ]

  #block(breakable: false)[
    #example("4.16", title: "When zero equals zero", solution: [
      Subtraction gives $0=0$. The retained equation still requires $y=5-x$. Choose any real number $t$ for $x$. The solutions are exactly $(t,5-t)$. For instance $(0,5)$ works and $(0,0)$ fails.
    ])[Change the second total to ten. Solve $x+y=5$ and $2x+2y=10$. Does every pair work?]
  ]

  #block(breakable: false)[
    #activity([4.16])[Describe all real solutions of $2x+y=6$ and $6x+3y=18$. List those with both entries non-negative integers.]
  ]

  There is a way to see all three outcomes. Imagine a horizontal scale for $x$ and a vertical scale for $y$. Locate $(3,2)$ by moving three units right and two up from the origin. Each point represents a pair. The points satisfying one linear equation form a straight line. A solution must lie on both lines.

  #block(breakable: false)[
    #let sketch(k, label) = stack(dir: ttb, spacing: 5pt,
      box(width: 104pt, height: 104pt)[
        #for i in range(7) {
          place(top+left,dx:(10+14*i)*1pt,dy:8pt,line(end:(0pt,84pt),stroke:0.35pt+gray.lighten(50%)))
          place(top+left,dx:10pt,dy:(8+14*i)*1pt,line(end:(84pt,0pt),stroke:0.35pt+gray.lighten(50%)))
        }
        #place(top+left,dx:10pt,dy:8pt,line(end:(0pt,84pt),stroke:0.7pt))
        #place(top+left,dx:10pt,dy:92pt,line(end:(84pt,0pt),stroke:0.7pt))
        #place(top+left,dx:96pt,dy:89pt,text(size:8pt)[$x$])
        #place(top+left,dx:1pt,dy:5pt,text(size:8pt)[$y$])
        #place(top+left,dx:2pt,dy:94pt,text(size:8pt)[0])
        #place(top+left,dx:50pt,dy:94pt,text(size:8pt)[3])
        #place(top+left,dx:2pt,dy:61pt,text(size:8pt)[2])
        #place(top+left,dx:10pt,dy:22pt,line(end:(70pt,70pt),stroke:2pt+rgb("#196b53")))
        #let pen = (paint: rgb("#e26b1f"), thickness: 1.8pt, dash: "dashed")
        #if k == 1 {
          place(top+left,dx:24pt,dy:92pt,line(end:(70pt,-70pt),stroke:pen))
          place(top+left,dx:49pt,dy:61pt,circle(radius:3pt,fill:black))
        } else {
          let d = if k == 2 {84pt} else {70pt}
          place(top+left,dx:10pt,dy:92pt - d,line(end:(d,d),stroke:pen))
        }
      ], align(center,label))
    #figure(grid(columns:(104pt,104pt,104pt),gutter:9pt,sketch(1,[$x-y=1$]),sketch(2,[$2x+2y=12$]),sketch(3,[$2x+2y=10$])),caption:[The solid line shows $x+y=5$. The dashed line represents the equation beneath each picture. Each grid square is one unit across.])
  ]

  #block(breakable: false)[
    #example("4.17", title: "Reading a shared point", solution: [
      Its coordinates sum to five, but their difference is five instead of one. Only the marked crossing $(3,2)$ has both properties. In the middle picture the lines never meet. On the right every point of the visible line belongs to both equations.
    ])[In the first picture, why is the point $(5,0)$ insufficient even though it lies on the descending line?]
  ]

  #block(breakable: false)[
    #activity([4.17])[Pair $x+y=5$ in turn with $y=x$, $x+y=4$ and $3x+3y=15$. Match each system to a picture by the number of shared points. Give the crossing if there is just one.]
  ]

  #h2[Applications of simultaneous equations]

  For each problem, pause before writing any algebra. What can you count or measure in two ways? Put units beside your unknowns, then give each equation a short name such as “number of items” or “total cost”.

  #block(breakable: false)[
    #example("4.18", title: "The café receipts", solution: [
      Let $t$ and $r$ be the prices in francs. From $2t+3r=13$ and $3t+2r=12$, subtraction gives $r-t=1$. One roll costs a franc more than one tea. Substituting $r=t+1$ gives $5t+3=13$. A tea costs CHF 2 and a roll CHF 3. Both baskets check out at CHF 13 and CHF 12.
    ])[Two teas and three rolls cost CHF 13. Three teas and two rolls cost CHF 12. Find the individual prices.]
  ]

  #block(breakable: false)[
    #activity([4.18])[Four juices and two rolls cost CHF 22. Two juices and four rolls cost CHF 20. Find each price and the price of one of each.]
  ]

  In a mixture, decide what stays in the container. When two batches of syrup are combined without loss, both the total mass and the mass of sugar are conserved. An unweighted average of the percentages silently assumes equal masses.

  #block(breakable: false)[
    #example("4.19", title: "Blending syrups", solution: [
      Let $x,y$ be the masses in grams of the weaker and stronger syrups. The target contains $0.20(600)=120$ g of sugar. $ cases(x+y=600,0.10x+0.40y=120) $ Subtract $0.10$ times the first equation from the second. Then $0.30y=60$, so $y=200$ and $x=400$. The sugar masses are $40$ g and $80$ g. More of the weaker syrup makes sense because the target is closer to $10%$.
    ])[How much syrup containing $10%$ sugar by mass and how much containing $40%$ will make $600$ g at $20%$?]
  ]

  #block(breakable: false)[
    #activity([4.19])[Use the same syrups to make $500$ g at $28%$. Predict which syrup you need more of before calculating. Could you reach $45%$?]
  ]

  #block(breakable: false)[
    #definition("Feasible solution")[A solution is *feasible* if it also meets the restrictions of the situation, such as non-negative amounts, whole items or available time.]
  ]

  #block(breakable: false)[
    #example("4.20", title: "Using all the materials", solution: [
      Let $s,l$ count small and large kits. We need $2s+3l=31$ and $s+2l=18$. Subtracting the first equation from twice the second gives $l=5$, so $s=8$. These whole counts use $16+15=31$ boards and $8+10=18$ brackets.
    ])[A small kit needs two boards and one bracket. A large kit needs three boards and two brackets. Can a class use exactly $31$ boards and $18$ brackets?]
  ]

  #block(breakable: false)[
    #activity([4.20])[With the same kits, try to use exactly $26$ boards and $18$ brackets. If materials may be left over, give a feasible plan and state what remains.]
  ]

  For journeys, draw a distinction between elapsed time and time spent moving. Two people can reach the same place at the same clock time after travelling for different lengths of time.

  #block(breakable: false)[
    #example("4.21", title: "A later start", solution: [
      Let $t$ be hours since 09:00 and $d$ kilometres from the start. For $t>=0.5$, $d=4t$ and $d=12(t-0.5)$. Thus $4t=12t-6$, giving $t=0.75$. They meet at 09:45, three kilometres from the start. The cyclist covers those three kilometres in a quarter of an hour.
    ])[A walker leaves at 09:00 at $4$ km/h. A cyclist follows the same route at 09:30 at $12$ km/h. When and where does the cyclist catch up? Assume steady speeds.]
  ]

  #block(breakable: false)[
    #activity([4.21])[A runner starts at 08:00 at $8$ km/h. A second starts at 08:15 at $12$ km/h. When would the second catch the first? Would this happen on a five-kilometre route?]
  ]

  One more observation can test a model even after we have recovered both unknowns. Return to the price list with which we began.

  #block(breakable: false)[
    #example("4.22", title: "Auditing the printer", solution: [
      The original pair of receipts uniquely fixes $f=1.20$ and $r=0.35$. Twenty pages should cost CHF 8.20. The extra thirty cents make the three equations inconsistent. Was there a surcharge for special paper? The receipts alone cannot establish the cause.
    ])[A third receipt shows CHF 8.50 for twenty pages. Can a single fixed fee and rate explain all three receipts? Suggest a question to ask.]
  ]

  #block(breakable: false)[
    #activity([4.22])[The printer confirms a single CHF 0.30 surcharge on the twenty-page job. A fourth job of forty pages costs CHF 15.50. Does it fit the standard rule? Does the total prove that special paper was used?]
  ]

  #pagebreak(weak: true)
  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
  A single pair must tell the whole story. Substitution uses one relationship to rewrite another. Elimination compares two relationships to cancel a common contribution. In both methods, keep enough information to recover both unknowns.
]

    - Define the order and units of the unknowns. Check that each equation describes the same situation.
  - If one unknown is easy to isolate, try substitution. Put brackets around the expression you insert.
  - If coefficients match or are opposites, subtract or add. Scale complete equations when necessary.
  - A contradiction rules out all pairs. An identity leaves the retained equation to describe the solutions.
  - Check the pair in both original equations and ask whether it makes sense in context.

    #h2(numbered: false)[A different kind of pair]

  A gardener has enough edging for a rectangle of perimeter $20$ metres. If its sides measure $x$ and $y$ metres, then $x+y=10$. A second measurement gives the area as $21$ square metres. Can you find two ordered pairs that work?

  The pairs $(3,7)$ and $(7,3)$ both fit. Substitution still works, but this time $x y=21$ gives $x(10-x)=21$. Expanding produces a term in $x^2$. In Section 5 we shall learn to solve equations of this kind.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 4]

  #block(breakable: false)[
    #prompt([4.1])[
      A box contains twelve coins worth either CHF 2 or CHF 5. Let $x$ count the two-franc coins and $y$ the five-franc coins.
      + Write the count equation. How many non-negative integer pairs satisfy it?
      + The coins are worth CHF 39. Write a second equation and solve.
      + Could the same number of coins be worth CHF 40? Explain without listing all the pairs.
    ]
  ]

  #block(breakable: false)[
    #prompt([4.2])[
      Consider $x=3-2y$ and $4x-3y=23$.
      + Solve by substitution and check both original equations.
      + Solve by elimination. Which expression appears in both calculations?
      + A student writes $4x=12-2y$. Explain the error and correct it.
    ]
  ]

  #block(breakable: false)[
    #prompt([4.3])[
      A system consists of $3x+4y=2$ and $5x-6y=16$.
      + Choose multipliers to eliminate $y$ and solve.
      + Eliminate $x$ instead and check your result.
      + Why would retaining only $19x=38$ change the solution set? Give a counterexample.
    ]
  ]

  #block(breakable: false)[
    #prompt([4.4])[
      Keep $2x-y=4$ fixed. For each second equation, describe all common real pairs and the relative positions of the lines.
      + $4x-2y=8$.
      + $4x-2y=9$.
      + $4x+2y=8$.
    ]
  ]

  #block(breakable: false)[
    #prompt([4.5])[
      A boat travels $18$ km downstream in one hour and returns over the same distance in an hour and a half. Assume steady current and constant boat speed relative to the water.
      + Define two speeds. Write one equation for each journey.
      + Find both speeds and check the distances.
      + A log reveals a fifteen-minute stop included in the return time. Revise your answer.
    ]
  ]
]
