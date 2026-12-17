#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "../section02/graph.typ": graph

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Combining and Inverting Functions]

  At the jetty, two gauges record the height of the water. An engineer wants to know how far apart the readings are at noon. A technician wants to convert a raw reading into a height and then into a warning level. Later, someone finds a height in the log without a time stamp. Can we recover the time?

  These questions suggest three different ways of using functions. We can compare two outputs for the same input, feed one output into another function, or try to run a function backwards. Draw a small diagram for each question before you read on.

  #h2[Arithmetic operations on functions]

  Imagine placing a ruler vertically across two graphs. The ruler fixes a single time $t$. The signed difference between the two heights tells you which gauge reads higher, and its absolute value tells you by how much. Moving the ruler gives a new function of time.

  #block(breakable: false)[
    #definition("Pointwise operations")[
      For each input $x$ shared by $f$ and $g$, define
      $ (f+g)(x)&=f(x)+g(x), quad (f-g)(x)=f(x)-g(x), \
        (f g)(x)&=f(x)g(x), quad (f/g)(x)=f(x)/g(x). $
      The quotient also requires $g(x) != 0$. Each operation uses the same input twice.
    ]
  ]

  #block(breakable: false)[
    #example("5.1", title: "Comparing two gauges", solution: [
      Both gauges are running for $1<=t<=4$. On this interval
      $ (A-B)(t)=(2t+1)-(7-t)=3t-6. $
      The difference is $-3$ cm at $t=1$ and $3$ cm at $t=3$. Gauge B reads higher first. The change of sign occurs at $t=2$, when both read 5 cm.
    ])[The readings in centimetres are $A(t)=2t+1$ for $0<=t<=4$ and $B(t)=7-t$ for $1<=t<=6$. When can we compare them? Interpret the difference at times 1 and 3.]
  ]

  #block(breakable: false)[
    #activity([5.1])[Find the mean reading $M=(A+B)/2$ and its domain. At which time is the mean 6 cm? Can you use the same formula to report an observed mean at time 5?]
  ]

  #h3[Keeping track of excluded inputs]

  A product can have a useful meaning of its own. If the sides of a rectangle have lengths $x+1$ and $x-1$ metres, their product gives an area of $x^2-1$ square metres. For a genuine rectangle both lengths must be positive. Even though the polynomial accepts $x=-2$, the model requires $x>1$.

  #block(breakable: false)[
    #example("5.2", title: "A missing point survives cancellation", solution: [
      The product is $(x^2-1)(x-1)$ for every real $x$. The quotient requires $x != 1$. For those inputs,
      $ (f/g)(x)=((x-1)(x+1))/(x-1)=x+1. $
      At 3 the product is 16 and the quotient is 4. At 1 the product is zero, while the quotient would require $0/0$.
    ])[Let $f(x)=x^2-1$ and $g(x)=x-1$. Find their product and quotient. Evaluate both at 3 and at 1 where possible.]
  ]

  #graph((-2,3,1),(-1,4,1),[$x$],[$y$],height:40mm,(path,dot,label)=>{
    path(((-2,-1),(3,4)))
    dot(1,2,open:true)
  })

  The open circle is a reminder of the original division. Filling that point would extend the function. When simplifying, write down the domain first.

  #block(breakable: false)[
    #activity([5.2])[Let $p(x)=sqrt(x+2)$ and $q(x)=x$. Give the domains of $p q$, $p/q$ and $q/p$. For each, decide separately whether $-2$ and 0 are allowed.]
  ]

  #h2[Composition of functions]

  A probe sends a voltage $v$ to a display. The display converts it to centimetres using $H(v)=4v-2$. A second display reports the height relative to a marker 3 cm above zero using $R(h)=h-3$. Follow a voltage of 2 through the displays.
  $ 2 arrow.r.long^H 6 arrow.r.long^R 3. $
  Each arrow takes the number immediately to its left as input. The second display has no use for the original voltage.

  #block(breakable: false)[
    #definition("Composition")[
      Read $(g compose f)(x)=g(f(x))$ from the inside out. First apply $f$, then apply $g$. An input must belong to the domain of $f$ and its image $f(x)$ must belong to the domain of $g$.
    ]
  ]

  #block(breakable: false)[
    #example("5.3", title: "One formula for two displays", solution: [
      Put the entire expression for $H(v)$ in the slot occupied by $h$.
      $ (R compose H)(v)=R(4v-2)=(4v-2)-3=4v-5. $
      At 2 this gives $8-5=3$ cm, as in the chain. The marker is reached when $4v-5=0$, at $v=1.25$ volts.
    ])[Find the combined rule. Check the reading at 2 volts and find the voltage at which the water reaches the marker.]
  ]

  #block(breakable: false)[
    #activity([5.3])[A display now reports millimetres using $C(r)=10r$. Find $C(R(H(v)))$. Follow 1 volt through the three displays and explain the sign of the answer.]
  ]

  #h3[What changes when the order changes?]

  The order of the displays was fixed by the units. Even when both functions accept any real number, reversing the order can change the answer. The following table lets us investigate without using any algebra.

  #align(center)[#data-table(columns:(1fr,1fr,1fr,1fr,1fr),
    [$x$],[0],[1],[2],[3],
    [$f(x)$],[2],[0],[3],[1],
    [$g(x)$],[1],[3],[2],[0],
  )]

  #block(breakable: false)[
    #example("5.4", title: "Three readings from one table", solution: [
      Start in column 0. Since $f(0)=2$, move to column 2 to read $g(2)=2$. In the opposite order $g(0)=1$ leads to $f(1)=0$. For the product stay in column 0 and multiply $2 times 1=2$.
    ])[Evaluate $(g compose f)(0)$, $(f compose g)(0)$ and $(f g)(0)$.]
  ]

  #block(breakable: false)[
    #activity([5.4])[Repeat the comparison at 1. Then find two different functions of the form $x+c$ that give the same composite in either order. Explain why this works.]
  ]

  #h3[Which inputs get through both stages?]

  Picture a gate at the entrance to each stage. For a quotient both functions inspect the same $x$. In a composite the second gate checks the intermediate value. A negative starting value can therefore pass through a square root if it first becomes positive.

  #block(breakable: false)[
    #example("5.5", title: "Two orders, two domains", solution: [
      For $r compose s$ the number under the root is $4-x^2$. Thus
      $ r(s(x))=sqrt(4-x^2), quad -2<=x<=2. $
      For $s compose r$ the first gate already requires $x>=0$. The second accepts every real number, so
      $ s(r(x))=4-(sqrt(x))^2=4-x, quad x>=0. $
      At $-1$ only the first order works. At 9 only the second works, giving $-5$. A negative final output is allowed.
    ])[Take $r(x)=sqrt(x)$ and $s(x)=4-x^2$. Find both composites and their domains. Test $-1$ and 9.]
  ]

  #block(breakable: false)[
    #activity([5.5])[For $a(x)=1/x$ and $b(x)=sqrt(x-3)$ find both composites and their domains. Explain why 3 fails in each order.]
  ]

  #h2[Understanding inverse functions]

  Return to the wave from Section 4. The log says 2 cm. Put a finger on the mark 2 on the vertical axis and move horizontally across the trace. How many times do you meet it?

  #graph((-2,4,1),(0,5,1),[Time (s)],[Height (cm)],height:47mm,(path,dot,label)=>{
    path(((-2,0),(0,1),(2,4),(4,0)))
    path(((-2,2),(4,2)),dashed:true)
    dot(2/3,2)
    dot(3,2)
  })

  On the rising part the height increases from 1 to 4 in two seconds. A rise of 1 cm takes $2/3$ of a second. On the falling part 2 cm is halfway down, at 3 seconds. Both answers fit the log. The missing information is which side of the peak we were on.

  #block(breakable: false)[
    #definition("One-to-one functions and inverses")[
      A function is *one-to-one* if different inputs always give different outputs. Equivalently, $f(u)=f(v)$ implies $u=v$.
  
      For such a function the *inverse function* $f^(-1)$ sends each attained output back to its unique input.
      $ f(x)=y quad <==> quad f^(-1)(y)=x. $
      The domain of $f^(-1)$ is the range of $f$. Its range is the domain of $f$.
    ]
  ]

  If we require an inverse on a specified target set, every member of that set must also be reached. For example, the falling trace is one-to-one, but it cannot supply a time for 5 cm. Its target for inversion must be the interval from 0 to 4 cm.

  #block(breakable: false)[
    #example("5.6", title: "Recovering the time", solution: [
      On the falling segment the height drops by 2 cm per second from 4 cm at $t=2$. A drop of 3 cm takes $3/2$ seconds, so $t=3.5$. On the full record the point $(0,1)$ gives another answer. The restriction to $2<=t<=4$ makes the answer unique.
    ])[A note says “1 cm, falling”. Find the time. What would change if the last word were missing?]
  ]

  #block(breakable: false)[
    #activity([5.6])[Suppose instead the note says “1 cm, rising”. Recover the time. Which height on the full trace has just one possible time? Does that make the full trace one-to-one?]
  ]

  #h3[Undoing a rule or taking a reciprocal?]

  The position of the exponent matters. In $f^(-1)(y)$ the symbol refers to the reverse rule. In $(f(y))^(-1)$ we have already calculated a number and take its reciprocal.

  #block(breakable: false)[
    #example("5.7", title: "Two meanings of minus one", solution: [
      To find $H^(-1)(6)$, ask which voltage gives 6 cm. Solving $4v-2=6$ gives 2 volts. In contrast, $H(6)=22$, so $1/H(6)=1/22$. The latter measures reciprocal height. It cannot recover a voltage.
    ])[For the probe rule $H(v)=4v-2$, compare $H^(-1)(6)$ with $1/H(6)$. Treat the formula as valid for all real inputs.]
  ]

  #block(breakable: false)[
    #activity([5.7])[For $f(x)=3x+6$ evaluate $f^(-1)(0)$ and $1/f(0)$. At which input is the reciprocal undefined? Is the inverse defined there?]
  ]

  #h2[Constructing inverse functions]

  We have been recovering one input at a time. To recover every possible input in one calculation, replace the particular output by a letter. Keep the units attached to the letters until the last step.

  #block(breakable: false)[
    #example("5.8", title: "Calibrating the display", solution: [
      The endpoints give heights $-2$ and 10 cm. The rule is strictly increasing and takes every value between them. Write
      $ h=4v-2 quad ==> quad h+2=4v quad ==> quad v=(h+2)/4. $
      Hence $H^(-1)(h)=(h+2)/4$ for $-2<=h<=10$, with range $0<=v<=3$. At 10 cm this gives 3 volts. At 14 cm the expression gives 4 volts, outside the calibration interval.
    ])[The probe is calibrated only for $0<=v<=3$. Construct its inverse. Can the inverse convert a reading of 14 cm?]
  ]

  If we want the usual letters for plotting, we can now rename the input $x$ and the output $y$, giving $y=(x+2)/4$. The new horizontal axis measures height. The old horizontal axis measured voltage.

  #block(breakable: false)[
    #activity([5.8])[On the falling wave $W(t)=8-2t$ for $2<=t<=4$. Determine $W^(-1)$ with its domain and range. Use it to check the time for 1 cm.]
  ]

  #h3[Choosing a branch]

  A square of area 9 has side length 3. The equation $x^2=9$ also allows $-3$. Geometry has already made a choice for us by excluding negative lengths. A purely algebraic problem must state which inputs to keep.

  #block(breakable: false)[
    #example("5.9", title: "The same formula on two intervals", solution: [
      Solving $y=(x-2)^2$ gives $abs(x-2)=sqrt(y)$. On the right of 2, $x-2>=0$, so the inverse is $2+sqrt(y)$. On the left, $x-2<=0$, so the inverse is $2-sqrt(y)$. Both accept $y>=0$. Their ranges are $x>=2$ and $x<=2$ respectively. For $y=9$ they return 5 and $-1$.
    ])[Invert $q(x)=(x-2)^2$ first for $x>=2$, then for $x<=2$. What does each inverse do to 9?]
  ]

  Writing both signs together lists the solutions of an equation. For a positive output, those two values cannot both be the value of a single inverse function.

  #block(breakable: false)[
    #activity([5.9])[Restrict $q$ to $-1<=x<=2$. Find the new inverse, including both intervals. Explain why the formula cannot be used for an output of 16 in this problem.]
  ]

  #h3[Checking both journeys]

  A reverse rule must return every original input and reproduce every allowed output. A useful check is to write the two journeys with different letters.
  $ f^(-1)(f(x))=x quad "and" quad f(f^(-1)(y))=y. $
  The first starts in the domain of $f$, the second in its range. Check that the intermediate values are allowed before simplifying.

  #block(breakable: false)[
    #example("5.10", title: "A check that catches a wrong branch", solution: [
      For $y>=0$, $f(g(y))=(sqrt(y))^2=y$. In the other direction $g(f(x))=sqrt(x^2)=abs(x)$. Starting at $-3$ gives 3. The second journey fails on negative inputs. Restricting $f$ to $x>=0$ makes both checks work.
    ])[Take $f(x)=x^2$ on all real numbers and $g(y)=sqrt(y)$. Test the claim that $g$ is the inverse of $f$.]
  ]

  #block(breakable: false)[
    #activity([5.10])[For $f(x)=x^2$ on $x<=0$, test $g(y)=-sqrt(y)$ on $y>=0$ in both directions. Where does the sign of $x$ enter your calculation?]
  ]

  #h2[Graphical interpretation of inverse functions]

  If $(2,5)$ lies on the graph of $f$, the statement $f(2)=5$ becomes $f^(-1)(5)=2$ whenever the inverse exists. The new point is $(5,2)$. Join these two points on squared paper. The midpoint lies on the diagonal $y=x$, and the joining segment meets that diagonal at right angles. Interchanging coordinates reflects a point across this line. Use equal scales on the axes to see the reflection accurately.

  #graph((-1,5,1),(-1,5,1),[$x$],[$y$],width:64mm,height:64mm,(path,dot,label)=>{
    path(((-1,-1),(5,5)),dashed:true)
    path(((-1,-1),(2,5)))
    path(((-1,-1),(5,2)))
    dot(1,3)
    dot(3,1)
    label(1,3,[A],offset:(-4mm,-1mm))
    label(3,1,[B],offset:(1mm,4mm))
  })

  #block(breakable: false)[
    #example("5.11", title: "Which line is the inverse?", solution: [
      Point A is $(1,3)$, so it belongs to $f$. Point B is $(3,1)$, so it belongs to the inverse. Solving $y=2x+1$ for $x$ gives $f^(-1)(x)=(x-1)/2$. A rise of 2 over a run of 1 becomes a rise of 1 over a run of 2.
    ])[The diagram shows parts of $f(x)=2x+1$ and its inverse. Identify the lines and explain their slopes.]
  ]

  #block(breakable: false)[
    #activity([5.11])[Sketch $y=3-2x$ and its inverse using the intercepts. Find the point on the diagonal that stays fixed. Check it in both rules.]
  ]

  #h3[The horizontal line test]

  Recall the vertical line test from Section 2. A vertical line meeting a graph twice gives two outputs for one input. Reflect the page across $y=x$ in your mind. A horizontal line through two original points becomes a vertical line through two reflected points.

  #block(breakable: false)[
    #definition("Horizontal line test")[
      A function is one-to-one exactly when each horizontal line meets its graph at most once. A line missing the graph corresponds to a value outside the range.
    ]
  ]

  #grid(columns:(1fr,1fr),
    graph((-2,2,1),(0,4,1),[$x$],[$y=x^2$],width:43mm,height:43mm,(path,dot,label)=>{
      path(range(-40,41).map(i => (i/20,(i/20)*(i/20))))
      path(((-2,1),(2,1)),dashed:true)
      dot(-1,1)
      dot(1,1)
    }),
    graph((0,4,1),(0,4,1),[$x$],[$y=x^2 quad "and" quad y=sqrt(x)$],width:43mm,height:43mm,(path,dot,label)=>{
      let pts=range(41).map(i => (i/20,(i/20)*(i/20)))
      path(pts)
      path(pts.map(p => (p.last(),p.first())))
      path(((0,0),(4,4)),dashed:true)
      dot(2,4)
      dot(4,2)
    })
  )

  #block(breakable: false)[
    #example("5.12", title: "Reading the two panels", solution: [
      On the left the line $y=1$ meets the parabola at $(-1,1)$ and $(1,1)$. Reflecting both would give two outputs at 1. On the right we retain $x>=0$. The point $(2,4)$ reflects to $(4,2)$, so the lower curve there gives $sqrt(4)=2$.
    ])[Why is only half the parabola used on the right? Identify the square-root curve at input 4.]
  ]

  #block(breakable: false)[
    #activity([5.12])[Sketch the reflection of the other half of the parabola, where $x<=0$. Mark the image of $(-2,4)$. Write its rule and state which quadrant contains the reflected points away from the origin.]
  ]

  #h3[Looking ahead to new inverse functions]

  Sometimes we can describe an inverse before we know a formula for it. Imagine a culture whose mass doubles every hour, starting at 1 gram. In a continuous model $m(t)=2^t$, asking when the mass reaches 5 grams means solving $2^t=5$. The name for this time is $log_2 5$. The logarithm takes the mass ratio as input and returns the exponent.

  #block(breakable: false)[
    #example("5.13", title: "Locating a time without a calculator", solution: [
      We have $2^2=4$ and $2^3=8$. The model increases strictly and passes through all intermediate masses. It reaches 5 grams once, between hours 2 and 3. On the reflected graph the point with first coordinate 5 therefore has height between 2 and 3.
    ])[Locate $log_2 5$ between consecutive whole numbers and interpret the result on the inverse graph.]
  ]

  A repeating graph raises the opposite difficulty. A rotating wheel reaches the same height again and again. To recover an angle from the height we must choose part of a turn. This is the branch choice we will meet again with inverse trigonometric functions.

  #block(breakable: false)[
    #activity([5.13])[A point starts at the bottom of a wheel, reaches the top after half a turn and returns to the bottom after one turn. How many times does it pass the centre height in one turn? Give two possible restrictions for recovering the fraction of a turn. Which answer does each give at centre height?]
  ]

  #h2(numbered: false)[Summary of Section 5]

  #align(center)[#data-table(columns:(1fr,1.3fr,1.8fr),
    [Question],[Rule],[Check],
    [Same input?],[$(f g)(x)=f(x)g(x)$],[Both rules accept $x$. For division exclude zero denominators.],
    [In succession?],[$(g compose f)(x)=g(f(x))$],[$f$ accepts $x$ and $g$ accepts $f(x)$.],
    [Backwards?],[$f^(-1)(y)=x$],[Exactly one input gives $y$.],
  )]

  Before inverting, try a horizontal line. If it cuts the graph twice, look for a meaningful restriction. Solve for the old input, exchange domain and range, and check both compositions. On the graph exchange coordinates, reflecting in $y=x$.

  #h2(numbered: false)[Exercises for Section 5]

  #block(breakable: false)[
    #prompt([5.1])[Let $f(x)=sqrt(5-x)$ and $g(x)=x-2$. Find $f+g$, $f-g$, $f g$ and $f/g$ with their domains. Evaluate each at 1.]
  ]

  #block(breakable: false)[
    #prompt([5.2])[A shop takes 20% off a price and then subtracts a voucher worth 6 francs. Compare this with using the voucher first. Use a price of 50 francs, then a general price $p>=10$.]
  ]

  #block(breakable: false)[
    #prompt([5.3])[For $f(x)=1/(x-2)$ and $g(x)=1/x$, simplify both compositions. Which exclusion becomes invisible after simplification?]
  ]

  #block(breakable: false)[
    #prompt([5.4])[A function on $\{0,1,2,3\}$ has outputs $4,7,4,9$ in that order. Can it be inverted on its range? Remove one input to make this possible and give the inverse table. Is your choice unique?]
  ]

  #block(breakable: false)[
    #prompt([5.5])[A tank contains $L(t)=120-8t$ litres from the start of draining until empty, with $t$ in minutes. Find the inverse, including its domain and range. Interpret $L^(-1)(36)$ and check both compositions.]
  ]

  #block(breakable: false)[
    #prompt([5.6])[For $f(x)=9-x^2$ on $-3<=x<=0$, find the inverse. Sketch the two graphs with equal scales. Label the endpoints and the point corresponding to $x=-2$ on each graph.]
  ]

  #block(breakable: false)[
    #prompt([5.7])[Let $f(x)=2x-1$ and $g(x)=x^3$. Build an inverse for $g compose f$ by undoing one operation at a time. Test your rule at $-27$. Why does the order matter?]
  ]

  #block(breakable: false)[
    #prompt([5.8])[Two sensors report $A(t)=t+1$ and $B(t)=5-t$ for $0<=t<=4$. Only the unsigned gap $D(t)=abs(A(t)-B(t))$ survives. Sketch $D$. A gap of 3 was logged. Find all possible times. Construct an inverse if the gap was growing.]
  ]
]
