#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#import "../sticks.typ": sticks, row, bend, square, diagrams

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[The Nature of Mathematical Reasoning]

  #h2[Mathematical questions and problems]

  How many matches does a row of four squares use? Can you make four squares with twelve matches? Both questions mention four squares. A perfectly good answer to the first can be a poor answer to the second.

  #definition("What counts as an answer?")[
    A *calculation* asks for a value. An *existence question* asks whether an object satisfying certain conditions can be found. An *explanation* asks why a result holds. A *classification* asks for all the possibilities under a stated rule for when two count as the same.
  ]

  #diagrams((sticks(row(4),shared:true),[One row]),(sticks(square,shared:true),[Two rows]))

  #block(breakable: false)[
    #example("1.1", title: "What does a drawing settle?", solution: [
      It answers the existence question. Count six horizontal and six vertical matches. A row needs a separate count, with four above, four below and five upright. To establish a minimum we would also have to rule out every smaller count.
    ])[A student submits the second drawing as an answer to three questions. Does it show that twelve matches suffice? Does it explain why a row needs thirteen? Does it show that twelve is the smallest possible number?]
  ]

  #block(breakable: false)[
    #activity([1.1])[For a row of five squares, give a calculation question and an explanation question. Answer each. Then give an existence question about five squares that the row alone cannot settle.]
  ]

  #pagebreak(weak:true)
  #h3[From one case to all cases]

  A familiar procedure makes a question a routine exercise for someone who knows it. An unfamiliar problem leaves a choice to make. Should we count the matches directly, arrange cases in a table or start with a smaller shape? The same task may feel quite different after you discover a method.

  Suppose we draw shapes on a square grid. Each small square occupies a different cell. We call a shape connected when we can move between any two of its cells by crossing common sides. A corner contact alone does not count. Treat slides, turns and reflections as giving the same shape.

  #block(breakable: false)[
    #example("1.2", title: "Have we found them all?", solution: [
      Some two cells must share a side. Turn this pair so that it lies horizontally. The third cell must attach to one of them. At either end it gives a straight row. Above or below either cell it gives a bend. All positions within each group agree after turning or reflecting. The two groups differ because only the row has three cells in a straight line.
    ])[Classify the connected shapes made from three cells. How do we know when to stop drawing?]
  ]

  #diagrams((sticks(row(3)),[Straight]),(sticks(((0,0),(0,1),(1,1))),[Bent]))

  #block(breakable: false)[
    #activity([1.2])[Count the matches in both shapes. Does the match count determine the shape? State a general question about the relationship between the number of cells and the number of matches.]
  ]

  The list of drawings answers “which ones have we found?” The argument about where the third cell can go answers “which ones could we have missed?” A classification needs both.

  #pagebreak(weak:true)
  #h2[Assumptions and conclusions]

  A box holds twenty matches of equal length. Each has a red head. A student must build six unit squares in a straight row using matches from the box. Must the student use every match? Is the colour relevant?

  #definition("Assumption and conclusion")[
    An *assumption* is a condition we accept for the purpose of an argument. The *conclusion* is what we infer from the assumptions and established facts. Until the inference has been justified, the proposed conclusion is a goal.
  ]

  The words “in a straight row” impose a condition explicitly. We also understand that adjacent squares share a whole side and that a unit side uses one match. When the answer depends on an interpretation, write it down.

  #block(breakable: false)[
    #example("1.3", title: "Enough or exactly enough?", solution: [
      Count six matches along each long edge and seven uprights. The total is $6+6+7=19$. Twenty are enough, with one left over. If every match must form a side of this row, there is no place for the last one. Changing the colour leaves both answers unchanged.
    ])[Can the student complete the row? Can the student use all twenty matches in its sides without overlap?]
  ]

  #block(breakable: false)[
    #activity([1.3])[A row of eight squares uses green matches of length 4 cm. Which data do you need for the number of matches? Which do you need for the outside perimeter in centimetres? Find both answers.]
  ]

  #panel([A test for relevance])[
    Change one piece of information while keeping the others fixed. If the answer can change, the information matters. If you think it never matters, explain why the calculation is independent of it.
  ]

  #pagebreak(weak:true)
  #h3[Reading a diagram critically]

  The two drawings show triangles with a segment from $A$ to a point $D$ on the base $B C$. In each, $A D$ is perpendicular to $B C$. Does it follow that $B D=D C$?

  #let triangle(x) = block(width:53mm,height:39mm,{
    let segment(a,b) = place(top+left,line(start:a,end:b,stroke:0.9pt+ink))
    let a=(x,6mm)
    let d=(x,31mm)
    let b=(4mm,31mm)
    let c=(48mm,31mm)
    segment(a,b)
    segment(a,c)
    segment(b,c)
    segment(a,d)
    segment((x,28mm),(x + 3mm,28mm))
    segment((x + 3mm,28mm),(x + 3mm,31mm))
    for (p,t) in ((a,[$A$]),(b,[$B$]),(c,[$C$]),(d,[$D$])) {
      place(top+left,dx:p.first() - 1.5mm,dy:if p==a {0mm} else {32mm},t)
    }
  })
  #diagrams((triangle(26mm),[Drawing I]),(triangle(16mm),[Drawing II]))

  #block(breakable: false)[
    #example("1.4", title: "Which property was given?", solution: [
      The student assumes that $D$ is the midpoint. Drawing II suggests a check. Take $B=(0,0)$, $C=(8,0)$, $D=(2,0)$ and $A=(2,5)$. The vertical segment is perpendicular to the base, yet the two lengths are 2 and 6. Perpendicularity alone is insufficient.
    ])[A student uses Drawing I to argue that each half of the base is 4 cm when $B C=8$ cm. Identify the extra assumption and test it.]
  ]

  #block(breakable: false)[
    #activity([1.4])[Keep the original assumptions and add $A B=A C$. Explain why the midpoint conclusion now follows. Which fact about right triangles do you use?]
  ]

  Here equal sides are a new assumption. Pythagoras is a previously established result. The equality of the base segments is a consequence. Keeping these roles separate prevents us from using the desired conclusion as part of its own justification.

  #pagebreak(weak:true)
  #h2[Deductive reasoning]

  Return to a straight row, this time with $n$ squares. The top and bottom each have $n$ matches. Each cell has a left edge, and the last cell also needs a right edge. This accounts for $n+1$ uprights exactly once. Thus the number of matches is
  $ M=n+n+(n+1)=3n+1. $

  #definition("Deduction")[
    A deductive argument is *valid* when there is no case in which all its premises are true and its conclusion is false. The premises are the statements from which the argument starts.
  ]

  For a positive integer $n$ the count works regardless of the length of the row. We can now use that result as a premise in a further argument. Each step needs a reason, even when the calculation is short.

  #block(breakable: false)[
    #example("1.5", title: "A chain of consequences", solution: [
      The row rule gives $3n+1=31$. Subtract 1 and divide by 3 to obtain $n=10$. The boundary has ten matches along each long side and one at each end. Thus it contains $2(10)+2=22$ matches. The other nine are internal dividers.
    ])[A straight row uses exactly 31 matches. Show that its outside boundary consists of 22 matches.]
  ]

  #block(breakable: false)[
    #activity([1.5])[A straight row has 30 matches on its outside boundary. How many squares does it contain, and how many matches were used altogether? Check by counting the internal dividers.]
  ]

  In the notation of Unit 1, if $P → Q$ and $Q → R$ hold, then $P → R$ follows. Assume $P$. The first rule gives $Q$ and the second gives $R$. In a longer calculation, try naming the intermediate fact that lets you move from one step to the next.

  #pagebreak(weak:true)
  #h3[Valid reasoning and true premises]

  Imagine a note that reads “Every connected shape of four cells uses thirteen matches. This block of two by two cells is connected. Therefore the block uses thirteen matches.” The conclusion is false. Where is the fault?

  #block(breakable: false)[
    #example("1.6", title: "Testing the argument and its starting point", solution: [
      If every connected four-cell shape used thirteen matches, the block would have to use thirteen as well. The inference is valid. The first premise is false, as the twelve-match block itself shows. A valid argument with a false premise can lead to a false conclusion.
    ])[Would the conclusion follow if both premises were true? Are they both true?]
  ]

  An argument is *sound* if it is valid and all its premises are true. To test validity, temporarily grant the premises and ask whether the conclusion could still fail. To test soundness, also check the premises themselves.

  Now consider a different note. “Every straight row of four cells uses thirteen matches. My shape uses thirteen matches. Therefore my shape is a straight row.” Both premises could be true while the conclusion fails. The bent shape in the introduction supplies exactly that case.

  #diagrams((sticks(row(4)),[13 matches]),(sticks(bend),[13 matches]))

  #block(breakable: false)[
    #activity([1.6])[A student argues “Every multiple of 4 is even. The number 12 is even. Therefore 12 is a multiple of 4.” Check the three statements. Test the inference pattern by replacing 12 with another even integer.]
  ]

  #pagebreak(weak:true)
  #h2[Inductive and abductive reasoning]

  Suppose we start with a table of results and have yet to find a counting argument. Here are the first few rows of squares.

  #chart(6,[*Cells*],[1],[2],[3],[4],[5],
    [*Matches*],[4],[7],[10],[13],[16])

  #definition("Inductive reasoning")[
    In inductive reasoning we use observations to suggest a more general claim. A proposed claim still awaiting justification is called a *conjecture*.
  ]

  The count increases by three each time. We might predict that the next row needs nineteen matches. We might go further and conjecture that the count always increases by three, however long the row becomes. The second prediction covers infinitely many steps.

  #block(breakable: false)[
    #example("1.7", title: "What changes the status of a claim?", solution: [
      Take any nonempty straight row. At its right end there is already one upright. Extending the row by one cell needs a new top, a new bottom and a new right edge. These three segments are missing and no others are needed. The increase follows from the construction for every row length.
    ])[How could we turn the observed increase into a deduction for straight rows?]
  ]

  #block(breakable: false)[
    #activity([1.7])[Starting with one cell, add a second and then a third, keeping the shape connected. Does the observed increase justify predicting that every fourth cell adds three matches? Find a fourth cell that adds only two.]
  ]

  #panel([Two meanings of induction])[
    *Mathematical induction* is a proof method. It establishes a starting case and proves a step from an arbitrary case to the next. Looking at successive examples to guess a rule is a method of discovery. The similar names can obscure this difference.
  ]

  #pagebreak(weak:true)
  #h3[Looking for an explanation]

  A teacher hides a connected four-cell shape under a sheet of paper. You are told that it uses thirteen matches. A student suggests a row. What has the student achieved?

  #definition("Abductive reasoning")[
    Abductive reasoning proposes a possible explanation for an observation. We ask what circumstances would account for what we see and what further observation might distinguish competing explanations.
  ]

  #block(breakable: false)[
    #example("1.8", title: "A question for the teacher", solution: [
      Both shapes have three shared sides, so both account for thirteen matches. Ask for the length of the longest unbroken straight run of matches. In the row it is four units. In this bend it is three. The measurement distinguishes this pair, even if other candidates remain possible.
    ])[Compare a row and the bent shape below as explanations. You may ask for one measurement without looking under the sheet. What would distinguish these two candidates?]
  ]

  #diagrams((sticks(row(4)),[Candidate A]),(sticks(bend),[Candidate B]))

  #block(breakable: false)[
    #activity([1.8])[A machine sends 2 to 4 and 3 to 9. Two proposed explanations are $f(x)=x^2$ and $g(x)=5x-6$. Check both. Choose an input that would distinguish them. Would one more observation determine the rule among all possible functions?]
  ]

  In practice the three forms of reasoning often occur together. We observe a regularity, propose a mechanism and deduce a prediction from the mechanism. A failed prediction gives us a reason to revisit our assumptions.

  #pagebreak(weak:true)
  #h2[Mathematical certainty]

  A student arranges four matches as a square and measures a diagonal. The ruler gives about 7.1 cm. Another student calculates $5 sqrt(2)$ cm. Are the students disagreeing?

  #definition("Exact and approximate values")[
    An exact expression specifies a value without rounding. An approximation replaces it by a nearby value for a stated purpose. We write $≈$ for approximate equality.
  ]

  #block(breakable: false)[
    #example("1.9", title: "Which number is exact?", solution: [
      Pythagoras gives $d^2=5^2+5^2=50$. The positive length is $d=5 sqrt(2)$ cm, approximately $7.071$ cm, so the rounded value is $7.1$ cm. Since $7.1^2=50.41$, the rounded number cannot be the exact length.
    ])[Assume a perfect square of side exactly 5 cm. Find the diagonal to the nearest tenth of a centimetre. Could its exact length be 7.1 cm?]
  ]

  #block(breakable: false)[
    #activity([1.9])[A square has side exactly 3 units. Without a calculator, show that its diagonal lies strictly between 4.2 and 4.3 units. Decide which endpoint is the better approximation by testing the midpoint.]
  ]

  The mathematical conclusion is conditional. It follows from the assumptions of a perfect square and an exact side length. A ruler reading of 5 cm for a real match gives limited information about its length. Even four equal matches can form a rhombus without right angles.

  #panel([What would a discrepancy mean?])[
    If a physical diagonal measured 8 cm, check the side lengths, the angles and the measurement procedure. A calculation can be exact within a model even when the model describes a physical object poorly.
  ]

  #pagebreak(weak:true)
  #h3[How far does a check reach?]

  A computer tests a claim on the first thousand positive integers and reports no failures. What has been established? Before answering, check the domain of the claim and whether the test itself was exact.

  #block(breakable: false)[
    #example("1.10", title: "A long run of successes", solution: [
      Since $n>0$, dividing by $n$ gives the equivalent condition $n<1001$. Every integer from 1 through 1000 passes. At 1001 the two sides are equal. The first thousand checks cover the entire domain if it is restricted to those inputs. They do not cover all positive integers.
    ])[For a positive integer $n$, consider $n^2<1001n$. What happens for the first thousand inputs? What happens next?]
  ]

  #block(breakable: false)[
    #activity([1.10])[Let $D=\{1,2,3,4,5\}$. Check $n^2>=2n-1$ on $D$. Explain why this settles the claim on $D$. Then give a reason that settles it on all of $RR$.]
  ]

  A *theorem* is a mathematical statement established by a proof from accepted assumptions and results. An exhaustive check can serve as a proof when every possible case is covered and the tests are justified. The classification of three-cell shapes used exactly this idea.

  The number of checks is a poor guide to the strength of the argument. Two well-chosen cases can exhaust a problem. A million examples may still miss a possibility. The question to ask is “what guarantees that the cases cover the claim?”

  #pagebreak(weak:true)
  #h3[Can eleven matches suffice?]

  We can now settle the question from the introduction. Count distinct unit cells on a square grid, with a match along every required side. To show that twelve is the minimum we need a construction using twelve and a reason why fewer cannot work.

  #block(breakable: false)[
    #example("1.11", title: "Counting shared sides", solution: [
      Counting four sides per cell gives sixteen. Each shared side has been counted twice and requires just one match. Hence the total is $16-s$. For $16-s<=11$ we would need $s>=5$.
    ])[Suppose four cells share $s$ sides in total. How many matches are required? How many shared sides would we need to use at most eleven matches?]
  ]

  Colour the grid like a chessboard. Cells sharing a side have opposite colours. If $b$ of our four cells are dark, the other $4-b$ are light. Each shared side connects a dark cell with a light cell, and the same pair cannot share two sides. So the number of dark–light pairs is an upper bound on $s$.

  #diagrams((sticks(bend,checked:true),[Three shared sides]),(sticks(square,checked:true),[Four shared sides]))

  #chart(6,[*Dark cells*],[0],[1],[2],[3],[4],
    [*Light cells*],[4],[3],[2],[1],[0],
    [*Possible pairs*],[0],[3],[4],[3],[0])

  There are at most four pairs, so $s<=4$. Every arrangement needs at least $16-4=12$ matches. The block in the introduction attains this bound. This argument covers even arrangements with gaps.

  #block(breakable: false)[
    #activity([1.11])[Apply the same colour argument to five cells. Show that at least fourteen matches are required. Does this argument alone establish that fourteen suffice?]
  ]

  #pagebreak(weak:true)
  #h3[When a lower bound is too low]

  Add a fifth cell to the block of four. One side is already in place, so three new matches give a total of fifteen. The colour argument rules out thirteen or fewer. We have just one number left to investigate.

  #diagrams((sticks(square + ((2,1),),shared:true),[Five cells in two rows and three columns]))

  #block(breakable: false)[
    #example("1.12", title: "Can we save one more match?", solution: [
      In a row containing $k$ cells, count the left edge of each cell and the right edge of the rightmost cell. These are $k+1$ distinct vertical matches, possibly with more if there are gaps. Across $r$ occupied rows, we need at least $5+r$ vertical matches. Counting top edges and the lowest bottom edge in each of $c$ occupied columns gives at least $5+c$ horizontal matches.
    ])[Find a lower bound by counting vertical matches in each occupied row and horizontal matches in each occupied column.]
  ]

  The total is at least $10+r+c$. Could $r+c$ be four or less? With one row we would have at most three columns. With two rows we would have at most two columns. With three rows we would have at most one column. None of these grids has room for five cells. So $r+c>=5$, and the minimum is fifteen.

  #block(breakable: false)[
    #activity([1.12])[Use the row and column count for six cells. Show that seventeen matches are necessary and draw a shape using exactly seventeen.]
  ]

  The earlier bound of fourteen for five cells is still true. Its weakness is that it counts possible colour pairs without taking their positions into account. Counting rows and columns brings some of that information back.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  Start by deciding what an answer must establish. A construction can show that a shape exists. A classification must explain why no cases are missing. A minimum requires a construction and an argument excluding every smaller possibility.

  #chart(2,[*Reasoning*],[*Question to ask*],
    [Inductive],[What rule do these observations suggest?],
    [Abductive],[What could explain the observation?],
    [Deductive],[What must follow from these premises?])

  *Check the assumptions.* A row of four cells needs thirteen matches. Four cells arranged in a block need twelve. The word “row” affects the result. A picture may suggest conditions that the question never imposed.

  *Check the inference.* A valid argument cannot have true premises and a false conclusion. To establish a conclusion by deduction, also justify the premises. A correct answer can result from an invalid inference.

  *Check the scope.* An exact calculation within a model depends on the assumptions of that model. Measurements have limited precision. A complete check of a finite domain may establish a claim even when a much longer list of observations from an infinite domain cannot.

  #panel([What did the investigation establish?])[
    For four cells the colour count and a drawing agreed on twelve. For five cells the colour count guaranteed at least fourteen, while the drawing used fifteen. Counting rows and columns closed the gap. The two counting arguments used different information about the same shapes.
  ]

  In Section 2 we will investigate patterns more systematically. Keep the distinction between finding a rule that fits the observations and finding a reason for that rule to continue.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 1]

  Use one match per unit edge on a square grid. Count a shared side once. Explain your reasoning even when a drawing suggests the answer.

  #block(breakable: false)[
    #prompt([1.1])[A student draws a row of six cells. Which questions does it settle? Can six cells use nineteen matches? Must they use nineteen? Is nineteen the minimum?]
  ]

  #block(breakable: false)[
    #prompt([1.2])[Classify rectangles made from twelve unit cells with no gaps. Count rotations as the same. Explain why your list is complete.]
  ]

  #block(breakable: false)[
    #prompt([1.3])[A student counts 28 matches in nine squares by using $3n+1$. State a sufficient assumption and give an arrangement for which the count fails.]
  ]

  #block(breakable: false)[
    #prompt([1.4])[An isosceles triangle has base 6 and equal sides 5. A sketch shows a segment from the apex to the base. What assumption lets you compute the line's length as 4? Justify your answer.]
  ]

  #block(breakable: false)[
    #prompt([1.5])[Can a straight row use exactly 47 matches? Find the nearest attainable counts below and above 47.]
  ]

  #block(breakable: false)[
    #prompt([1.6])[Assess the argument “All odd integers are prime. The number 15 is odd. Therefore 15 is prime.” Separate validity from truth.]
  ]

  #block(breakable: false)[
    #prompt([1.7])[A student says that $x^2=16$ implies $x=4$. Give a counterexample and a domain restriction that makes the inference valid.]
  ]

  #block(breakable: false)[
    #prompt([1.8])[A rule gives outputs 3, 5 and 7 for inputs 1, 2 and 3. Suggest two rules that disagree at 4. What could a fourth measurement establish?]
  ]

  #block(breakable: false)[
    #prompt([1.9])[A rectangle has area 24 and positive integer side lengths. Someone guesses 4 by 6. Give another explanation and one measurement that distinguishes the two.]
  ]

  #block(breakable: false)[
    #prompt([1.10])[For a square of side exactly 2 cm, give its exact diagonal and its length to two decimal places. Explain why the decimal is approximate.]
  ]

  #block(breakable: false)[
    #prompt([1.11])[A student checks that $n^2+n$ is even for $n=1,2,dots,100$. What has been established? Give a deduction for every integer.]
  ]

  #block(breakable: false)[
    #prompt([1.12])[Use the row and column argument to find the minimum number of matches for nine cells. Give a construction attaining it.]
  ]

]
