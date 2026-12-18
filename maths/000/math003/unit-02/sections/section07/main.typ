#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#let rust=rgb("#a44922")
#import "../sticks.typ": sticks, row, diagrams
#let beds(r,c) = range(r).map(j=>range(c).map(i=>(i,j))).join()
#let plan(r,c) = sticks(beds(r,c),side:6mm,shared:true)

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Mathematical Modelling and Investigation]

  A community garden has 31 fence panels. Twelve families would each like a square plot. A volunteer sketches a long row and counts 37 panels. “We are six short.” Another volunteer asks for a sheet of squared paper.

  #diagrams((plan(1,12),[Twelve plots in a row]))

  Does the garden need to buy more panels? Before counting again, pause over the word “need”. What freedom do the volunteers have to change the plan?

  #h2[Abstraction through mathematical models]

  #definition("Mathematical model")[
    A mathematical model represents selected features of a situation by mathematical objects and relationships. Its assumptions specify how those objects are to be interpreted.
  ]

  Think back to the matches in the introduction. A match can now stand for a panel, and a cell for a plot. The same drawing can answer quite different questions depending on what we choose to count.

  #block(breakable: false)[
    #example("7.1", title: "Which edges count?", solution: [
      The outside has two panels along the top, two along the bottom and one at each end. This makes six. A divider adds one, giving seven. Both answers describe the same pair of plots. They answer different questions about the shared edge.
    ])[Two adjacent square plots have sides of two metres. One panel spans two metres. How many panels enclose the pair? How many give each family a separate enclosure?]
  ]

  #diagrams((plan(1,2),[One divider]),(plan(2,2),[Four dividers]))

  #block(breakable: false)[
    #activity([7.1])[Sketch three plots in a row. Count the outside panels and then all panels including dividers. Which count would you use to price a border planted only along the outside? What further information would you need?]
  ]

  #pagebreak(weak:true)
  #h3[Choosing the variables]

  We agree to make a filled rectangle of equal squares. Each edge requires one panel and neighbours share a divider. Any unused panels can be stored. For now we suppose that the ground is level, there is ample space and access can be arranged without changing the count.

  #chart(3,[Symbol],[Meaning],[Possible values],
    [$r$],[Number of rows],[Positive integers],
    [$c$],[Number of columns],[Positive integers],
    [$N$],[Number of plots],[$r c$],
    [$F$],[Panels required],[Positive integers])

  #block(breakable: false)[
    #example("7.2", title: "The same area in a different place", solution: [
      The strip allows two rows of six. Three rows require 6 metres across, exceeding the width. The strip and the three-by-four plan both have area 48 square metres. Area alone misses a restriction on shape.
    ])[Would a strip of ground 4 metres wide and 12 metres long accommodate twelve plots of side 2 metres? Would it accommodate three rows of four with the rows running along the strip? Ignore paths.]
  ]

  #block(breakable: false)[
    #activity([7.2])[Write inequalities for $r$ and $c$ if rows run along the longer side of a 7 metre by 11 metre site. How many whole plots fit before we consider the supply of panels?]
  ]

  #panel([What did we leave out?])[
    The colour of a panel can usually be ignored when counting edges. A path may change which plots touch. A useful test for a simplification is to imagine changing it while keeping everything in your drawing fixed. Could your answer change?
  ]

  #pagebreak(weak:true)
  #h2[Constructing models]

  We first want a quick estimate. Four panels per plot would give $F=4N$. This is a *proportional model*. Doubling the number of plots doubles the predicted requirement. It works for separate plots with no shared sides.

  #diagrams((plan(1,4),[One row]),(plan(2,2),[Two rows]))

  #block(breakable: false)[
    #example("7.3", title: "From arithmetic to algebra", solution: [
      The first plot uses four panels. Each further plot uses three because its left side is already in place. For four plots this gives $4+3 times 3=13$. In general $F=4+3(n-1)=3n+1$. Doubling a single plot to two takes us from four to seven panels, so the rule is not proportional.
    ])[Count the panels for four plots in a row. Extend the count to a row of $n$ plots. Is the new rule proportional?]
  ]

  #block(breakable: false)[
    #activity([7.3])[A volunteer claims that $F=3N+1$ applies whenever all plots are connected. Count the panels in the second drawing in two different ways. What goes wrong with the rule?]
  ]

  The variable $N$ has lost information. Even if we know its value exactly, we may have several answers for $F$. Keeping both dimensions lets us describe what changes.

  #pagebreak(weak:true)
  #h3[Reading a function from a drawing]

  #diagrams((plan(2,4),[Two rows of four]),(plan(3,4),[Three rows of four]))

  #block(breakable: false)[
    #example("7.4", title: "Count by direction", solution: [
      Two rows have three horizontal grid lines, each carrying four panels. Four columns have five vertical grid lines, each carrying two panels. The total is $3 times 4+5 times 2=22$. In general there are $r+1$ horizontal runs of length $c$ and $c+1$ vertical runs of length $r$. Adding gives
    $ F(r,c)=(r+1)c+(c+1)r=2r c+r+c. $
    ])[Use the drawing on the left to count horizontal panels and vertical panels separately. Then generalise to $r$ rows of $c$ plots.]
  ]

  This *discrete function* accepts pairs of positive integers. Its output counts panels. To convert that count into metres of fencing we multiply by the length of one panel.

  #block(breakable: false)[
    #activity([7.4])[Predict how many panels are added when we move from the left drawing to the right. Explain the increase in the drawing and find $F(r+1,c)-F(r,c)$.]
  ]

  The expression $2r c+r+c$ also gives us a way to compare rectangles of equal area. With $N$ fixed, only the sum $r+c$ changes. Which dimensions make that sum small?

  #pagebreak(weak:true)
  #h2[Exploring and testing models]

  A good first test is a case we can check independently. One plot needs four panels and $F(1,1)=4$. Turning a plan through a right angle should preserve every edge. The formula passes this test too, since $F(c,r)=F(r,c)$.

  #block(breakable: false)[
    #example("7.5", title: "What can 31 panels buy?", solution: [
      The smaller factor of 12 can be 1, 2 or 3. The corresponding sums of dimensions are 13, 8 and 7. Adding $2 times 12=24$ gives 37, 32 and 31 panels. Three rows of four fit exactly.
    ])[Compare every filled rectangle with twelve plots, ignoring rotations. Which ones fit the budget?]
  ]

  #diagrams((plan(2,6),[32 panels]),(plan(3,4),[31 panels]))

  #block(breakable: false)[
    #activity([7.5])[Test the rule on the extreme case of a single column. Then put $r=0$ in the algebraic expression. Why does this second calculation need care?]
  ]

  #panel([Testing a formula])[
    A failed check can expose a counting error or a disagreement about assumptions. Passing a few checks gives confidence. The reason the formula works for every allowed rectangle is the count of all horizontal and vertical runs.
  ]

  #pagebreak(weak:true)
  #h3[How sensitive is the answer?]

  A *parameter* is a quantity we hold fixed during a calculation but may vary between scenarios. Here the supply $B$ of panels is a parameter. A plan is feasible when $F(r,c)<=B$.

  #block(breakable: false)[
    #example("7.6", title: "Losing one panel", solution: [
      For three rows, $F(3,c)=7c+3$. With 30 panels we need $7c<=27$, giving at most three columns. With 31 panels we can have four columns. Losing one panel costs three plots if we insist on three complete rows of equal length.
    ])[One panel is damaged. With three rows fixed, how many complete columns can we build with 30 panels? Compare the result with 31 panels.]
  ]

  #chart(5,[$B$],[29],[30],[31],[32],
    [Maximum $c$ for $r=3$],[3],[3],[4],[4],
    [Plots],[9],[9],[12],[12],
    [Spare panels],[5],[6],[0],[1])

  #block(breakable: false)[
    #activity([7.6])[Keep 30 panels but allow two rows. Can you improve on nine plots? Find the smallest supply for which two rows can house twelve families.]
  ]

  A change in the answer can come from changing the supply or from changing the rules of the problem. In the activity we changed which arrangements were allowed. We still have to check other row counts before claiming a maximum.

  #pagebreak(weak:true)
  #h2[Limitations of mathematical models]

  The committee marks out a three-by-four rectangle. The plan calls for eight metres along each row. A tape measure gives a reading of 8.02 metres for the available length. Is the matter settled?

  #block(breakable: false)[
    #example("7.7", title: "Interpreting a measurement", solution: [
      The length could be anywhere from 7.97 to 8.07 metres. The required 8 metres lies inside this interval. Some possible lengths are too short and others are sufficient. A more precise measurement could settle the question.
    ])[Suppose the reading differs from the true length by at most 0.05 metres. Treat each panel as exactly two metres long and ignore posts. Can we guarantee a fit along the row?]
  ]

  #block(breakable: false)[
    #activity([7.7])[A second measurement gives 8.04 metres with an error of at most 0.01 metres. Each panel may be between 1.99 and 2.01 metres long. Is a fit guaranteed if the four panels are laid end to end without gaps?]
  ]

  An exact count of 31 edges remains correct in the drawing. Decisions about the site require evidence about the relationship between the drawing and the ground. Lean could check a deduction from bounds we supply. Establishing those bounds is a measurement question.

  #pagebreak(weak:true)
  #h3[When the arrangement changes]

  The volunteers now ask for a path between two rows. Suppose the path separates two blocks completely. Each block needs its own boundary along the path, and the ends of the path remain open.

  #diagrams((plan(3,4),[Original plan]),(grid(columns:1,row-gutter:4mm,plan(1,4),plan(2,4)),[With a path]))

  #block(breakable: false)[
    #example("7.8", title: "A trial that worked", solution: [
      The separate row needs $F(1,4)=13$ panels. Together the blocks need $22+13=35$. In the joined plan four panels served both blocks. The path requires two distinct boundaries there, adding four panels to the original 31.
    ])[A trial with two rows of four used 22 panels. The team predicts that adding a third row will need nine more. Test that prediction when the new row is across the path.]
  ]

  #block(breakable: false)[
    #activity([7.8])[A path splits an $r$ by $c$ plan into blocks of $a$ and $r-a$ rows, with $1<=a<r$. Find the extra panel count. What additional measurement is needed to decide whether the plan fits across the site?]
  ]

  *Extrapolation* means extending a prediction beyond the range of situations we have checked. For a larger joined rectangle our derivation still applies. For separated blocks the assumption about shared edges fails. The trial alone could never tell us which arrangement the team would choose.

  #pagebreak(weak:true)
  #h2[Conducting a mathematical investigation]

  Return to the original plan with no path. We know that 31 panels suffice for twelve plots. Could we invite a thirteenth family? Take a minute to decide what a negative answer would have to rule out.

  #block(breakable: false)[
    #example("7.9", title: "A tempting shortcut", solution: [
      It rules out exactly thirteen plots. A larger number might admit a more economical shape. In fact fourteen plots in two rows of seven require $28+2+7=37$ panels, fewer than thirteen in a row. We need an argument covering every count above twelve.
    ])[A student observes that 13 is prime. A rectangle of thirteen plots would need $F(1,13)=40$ panels. Does this prove that twelve is the maximum?]
  ]

  #block(breakable: false)[
    #activity([7.9])[With 38 panels, find two different plot counts above twelve that are feasible. Which smaller count above twelve is impossible? What conjecture about feasible counts does this refute?]
  ]

  How can we be sure that a search will end? Rotate any rectangle so that $r<=c$. The smallest rectangle with $r$ rows under this convention is a square. Its cost gives a quick way to eliminate many possibilities at once.

  #pagebreak(weak:true)
  #h3[Turning a search into a proof]

  #block(breakable: false)[
    #example("7.10", title: "A complete search", solution: [
      If $4<=r<=c$, even the four-by-four square requires 40 panels. Any larger dimensions increase the count. It remains to check $r=1,2,3$. For each, solve $(2r+1)c+r<=31$ and take the largest whole number allowed. The table below gives maxima of 10, 10 and 12 plots. The three-by-four plan attains twelve, so the conjecture holds.
    ])[Prove or refute the conjecture that twelve is the maximum number of plots with 31 panels in a filled rectangle.]
  ]

  #chart(4,[$r$],[Condition],[Largest $c$],[Plots],
    [1],[$3c+1<=31$],[10],[10],
    [2],[$5c+2<=31$],[5],[10],
    [3],[$7c+3<=31$],[4],[12])

  #block(breakable: false)[
    #activity([7.10])[Repeat the search with 30 panels. A volunteer says that an optimal rectangle must always be as close to square as possible. Compare the best one-row and two-row plans with the largest square that fits.]
  ]

  Notice what made our table a proof. We gave a reason to stop at three rows. Within each row count, $r c$ increases with $c$, so only the largest feasible column count needs to be recorded. Without those two observations the table would be a collection of examples.

  #pagebreak(weak:true)
  #h2[Communicating mathematical reasoning]

  A reader should be able to tell which facts came from a drawing, which were assumed, and which follow by calculation. Imagine receiving this message from the committee.

  #panel([A first draft])[
    “We tried all the shapes. Twelve is best. See the diagram.”
  ]

  #diagrams((plan(3,4),[Three rows of four plots]))

  #block(breakable: false)[
    #example("7.11", title: "What can the diagram establish?", solution: [
      Assume a filled rectangle with one panel per edge, including shared dividers. The drawing uses $4 times 4+5 times 3=31$ panels for twelve plots. Call the shorter dimension $r$ and the longer $c$, allowing equality. Four rows would require at least 40 panels. For $r=1,2,3$, the bound $(2r+1)c+r<=31$ gives at most 10, 5 and 4 columns respectively. Hence no allowed rectangle has more than twelve plots.
    ])[Rewrite the message for a reader who will see the drawing but has no access to our earlier table.]
  ]

  #block(breakable: false)[
    #activity([7.11])[Write a two-sentence recommendation for the families. Include a result they can rely on and a practical check that is still required.]
  ]

  #pagebreak(weak:true)
  #h3[What remains open?]

  Suppose a reader asks whether leaving a corner empty could help. Our proof used complete rows of equal length. It is good practice to mark exactly where a new question goes beyond a previous argument.

  #diagrams((plan(3,4),[A full rectangle]),(sticks(beds(3,4).slice(0,11),side:6mm,shared:true),[One corner removed]))

  #block(breakable: false)[
    #example("7.12", title: "A new claim", solution: [
      A corner has two exposed edges. The other two edges still belong to neighbours. A non-corner plot on the boundary has only one exposed edge. An interior plot has none. Removing a plot saves exactly the number of its edges that had no neighbour, because every other edge is still required.
    ])[Removing the bottom right plot saves two panels. A student conjectures that removing any one plot saves two. Investigate the claim and write a corrected statement.]
  ]

  #block(breakable: false)[
    #activity([7.12])[A student writes “Removing a plot always saves at least one panel.” Give a counterexample with a labelled count before and after removal. State your convention about the hole.]
  ]

  We started the unit by asking whether a row of matches was the only arrangement worth considering. We finish with a similar choice. If the committee allows holes or unequal rows, can it improve on twelve plots? Exercise 7.12 gives you a way to settle this without listing the shapes.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 7]

  *Choose what to represent.* Start with a decision or question. Give each variable a meaning, a domain and, where appropriate, a unit. State what you are assuming about the situation.

  *Build the relationship.* For $r$ rows and $c$ columns, counting the horizontal and vertical panels gives
  $ F(r,c)=(r+1)c+(c+1)r=2r c+r+c. $
  The count depends on the arrangement. Two plans with the same number of plots may require different numbers of panels.

  *Test the prediction.* Check a small case independently. Try an extreme case and change one parameter at a time. In a discrete model a small change can make a whole column feasible.

  *Check the interpretation.* Compare the predicted dimensions with measurements and their uncertainty. If a path separates two blocks, count their boundaries separately. A proof about a diagram establishes a conclusion under the assumptions used to draw it.

  *Justify the scope of a conclusion.* A feasible plan gives a lower bound on the maximum number of plots. To establish the maximum, show that every allowed plan meets a matching upper bound.

  #panel([At the end of Unit 2])[
    Look back at one of your first sketches. Write down one observation, one conjecture it suggested and one statement you can now justify. Circle the step in your argument that takes you beyond the particular example you drew.
  ]

  In Unit 3 we will use the same habit of checking which possibilities have been counted, and how often, when we study counting and probability.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 7]

  Use one panel per unit edge, including dividers, unless stated otherwise. For each investigation, record examples, state a conjecture and explain how far your argument establishes it.

  #block(breakable: false)[
    #prompt([7.1])[A fenced rectangle of three rows of five plots has no internal dividers yet. How many panels are in place? How many are missing?]
  ]

  #block(breakable: false)[
    #prompt([7.2])[Each square plot has side 1.5 metres. A site measures 5 by 8 metres. Find the largest filled grid that fits with sides parallel to the site. How many panels does it need?]
  ]

  #block(breakable: false)[
    #prompt([7.3])[A supplier offers a fixed delivery charge of 24 francs plus 8 francs per panel. Write the cost for a row of $n$ plots. Does doubling $n$ double the cost?]
  ]

  #block(breakable: false)[
    #prompt([7.4])[Compare every rectangular arrangement of 18 plots. Which needs the fewest panels? Explain why your list is complete.]
  ]

  #block(breakable: false)[
    #prompt([7.5])[Four rows are fixed. Find all integer budgets for which exactly six complete columns can be afforded but seven cannot.]
  ]

  #block(breakable: false)[
    #prompt([7.6])[A strip measures $10.06 plus.minus 0.03$ metres. Five panels each measure $2.00 plus.minus 0.01$ metres. Treat the errors as bounds. Can we guarantee enough space?]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Further problems and investigations]

  #block(breakable: false)[
    #prompt([7.7])[A four-by-six plan is cut by one path between rows and one between columns. The four resulting rectangular blocks are fenced separately. Path ends are open. Count the extra panels and explain whether the positions of the paths matter.]
  ]

  #block(breakable: false)[
    #prompt([7.8])[A wall can replace all the panels on one outer side of a rectangle. Investigate the best orientation and dimensions for twelve plots. Assume the wall is long enough.]
  ]

  #block(breakable: false)[
    #prompt([7.9])[Investigate the largest filled rectangle affordable with 40 panels. Justify where you stop searching.]
  ]

  #block(breakable: false)[
    #prompt([7.10])[Investigate rectangles with $r+c=10$. How does moving one unit from the longer side to the shorter affect the plot count? Generalise to any fixed sum.]
  ]

  #block(breakable: false)[
    #prompt([7.11])[For a finite non-empty collection of unit plots on a square grid, let $N$ count plots and $p$ count exposed edges, including those around holes. Explore several shapes and derive a formula for the panel count using only $N$ and $p$.]
  ]

  #block(breakable: false)[
    #prompt([7.12])[Can 31 panels enclose more than twelve plots if gaps and disconnected groups are allowed? Try changing a rectangle. Then count exposed edges using the number of occupied rows and columns. Explain your conclusion to the committee.]
  ]

]
