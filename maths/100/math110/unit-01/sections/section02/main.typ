#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let blue = rgb("#225B94")
#let rust = rgb("#A63E15")
#let data(n, ..cells) = align(center, table(columns:n, align:center, stroke:none,
  inset:5pt, fill:(x,y)=>if y==0 or x==0 {rgb("#e4eff9")}, ..cells.pos()))

// All panels use the same coordinate window and scale.
#let graph(kind, caption) = block(width:43mm,height:46mm,{
  let pt(x,y) = ((5+8*x)*1mm,(35-5*y)*1mm)
  let seg(a,b,pen) = place(top+left,line(start:a,end:b,stroke:pen))
  let mark(x,y,solid:false) = place(top+left,dx:pt(x,y).at(0) - 1mm,dy:pt(x,y).at(1) - 1mm,
    circle(radius:1mm,stroke:0.9pt+rust,fill:if solid {rust} else {white}))
  let lab(x,y,c) = place(top+left,dx:pt(x,y).at(0),dy:pt(x,y).at(1),text(size:8pt,c))
  seg(pt(0,6.6),pt(0,0),0.5pt)
  seg(pt(0,0),pt(4.45,0),0.5pt)
  lab(-0.45,6.9,[$y$])
  lab(4.32,-0.12,[$x$])
  for y in (1,2,4,6) {
    lab(-0.46,y+0.32,str(y))
    seg(pt(-0.09,y),pt(0.09,y),0.5pt)
  }
  for x in (1,2,3,4) {
    seg(pt(x,0),pt(x,-0.15),0.5pt)
    lab(x - 0.1,-0.22,str(x))
  }
  seg(pt(2,0),pt(2,6),(paint:gray,thickness:0.5pt,dash:"dotted"))
  if kind=="step" {
    seg(pt(0,2),pt(2,2),1.1pt+blue)
    seg(pt(2,4),pt(4,4),1.1pt+blue)
    mark(0,2)
    mark(4,4,solid:true)
    mark(2,2)
    mark(2,4,solid:true)
  } else {
    seg(pt(0,2),pt(4,6),1.1pt+blue)
    mark(2,4,solid:kind=="full")
    if kind=="moved" { mark(2,1,solid:true) }
  }
  place(top+left,dy:40mm,block(width:43mm,align(center,text(size:9pt,caption))))
})

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Understanding Limits]
  #h2[The intuitive meaning of a limit]

  Cover the middle photograph of the trolley. Can you still work out its velocity at two seconds? The rule $s(t)=t^2$ lets you reconstruct the missing position. But even with that position in hand, the quotient for a time step of zero remains undefined.

  Recall the average velocity in metres per second from Section 1.
  $ V(h) = ((2+h)^2-4)/h = 4+h quad (h != 0). $
  As the time increment $h$ gets closer to zero, the velocity estimate gets closer to 4. We write
  $ lim_(h -> 0) V(h) = 4. $
  Read this aloud as “the limit of $V(h)$ as $h$ approaches zero is four”. The arrow tells you what to do with the *input*. The number after the equals sign describes the *output*.

  #definition("A finite limit, informally")[
    Write $lim_(x -> a) f(x)=L$ if we can make $f(x)$ as close to $L$ as we wish by requiring $x$ to be sufficiently close to $a$, with $x != a$. Every allowed input that close must work. Here we consider points that can be approached from both sides.
  ]

  #example("2.1",title:"Reading the arrow",solution:[
    The input approaches 2. The proposed output limit is 7. The output error is $abs(3x+1-7)=3 abs(x-2)$. To keep it below 0.03, it suffices to keep the input within 0.01 of 2, on either side.
  ])[In $lim_(x -> 2)(3x+1)=7$, which number controls the input? How close should the input be to make the output error less than 0.03?]

  #activity([2.1])[For $f(x)=10-2x$, predict the limit as $x -> 3$. Find an input distance that guarantees an output error strictly below 0.1. Check one input on each side.]

  #pagebreak(weak:true)
  #h3[What happens at the missing point?]

  Imagine drawing the line $y=x+2$ in pencil. Erase the point at $x=2$. Now put a dot directly below the gap at height 1. You have changed the value at one input. Have you changed what a person tracing the line towards the gap would see?

  #align(center,grid(columns:3,graph("full",[$f(x)$]),graph("hole",[$g(x)$]),graph("moved",[$k(x)$])))

  An open circle marks an excluded point. A filled dot belongs to the graph. To read a function value, look along the vertical line at the specified input for a point that belongs to the graph. To read a limit, follow the graph towards that line from each side.

  #example("2.2",title:"Three graphs, one limit",solution:[
    The first graph gives $f(2)=4$. The second leaves $g(2)$ undefined. The third gives $k(2)=1$. At every nearby input other than 2, all three outputs equal $x+2$. Their distance from 4 is exactly $abs(x-2)$, so all three limits are 4.
  ])[Read the three values at 2 and determine the three limits as $x -> 2$. Explain how you know.]

  The middle picture also represents the quotient
  $ g(x)=(x^2-4)/(x-2). $
  Indeed, $x^2-4=(x-2)(x+2)$. Cancelling the common factor is valid whenever $x != 2$. The hole records the restriction that survives cancellation.

  #activity([2.2])[Define a new function by filling the hole in $g$ at height 9. Give its value and limit at 2. At what height would you place the dot to make the value agree with the limit?]

  #pagebreak(weak:true)
  #h2[Numerical and graphical investigation]

  Suppose you know a formula but cannot yet recognise the shape of its graph. Start with an input of interest, choose several positive distances from it and try each distance on both sides. Record the two outputs side by side.

  #example("2.3",title:"A table with a purpose",solution:[
    Take $x=2-d$ and $x=2+d$ for positive distances $d$. In the first row, for instance, $g(1.5)=(2.25-4)/(-0.5)=3.5$. The second output is $g(2.5)=(6.25-4)/0.5=4.5$.
  ])[Investigate $g(x)=(x^2-4)/(x-2)$ near 2. How can you organise the inputs so that both directions are equally easy to read?]

  #data(5,[$d$],[$2-d$],[$g(2-d)$],[$2+d$],[$g(2+d)$],
    [0.5],[1.5],[3.5],[2.5],[4.5],
    [0.1],[1.9],[3.9],[2.1],[4.1],
    [0.01],[1.99],[3.99],[2.01],[4.01],
    [0.001],[1.999],[3.999],[2.001],[4.001])

  Read down each output column. The left estimates rise towards 4 while the right estimates fall towards 4. Plot the pairs on the middle graph of the previous page. At this scale the final two points may look like a single dot. The formula still excludes 2.

  #activity([2.3])[Make a similar table for $p(x)=(x-2)^2+4$ using the last three distances. Do the two output columns approach 4 from opposite sides? Sketch the graph near 2.]

  #h3[Can a table settle the question?]

  A table samples finitely many inputs. Even if every row agrees with a prediction, the gaps between the rows can hide unexpected behaviour. For $g$ we can go further because the identity $g(x)=x+2$ holds at *every* allowed input. It explains the pattern and tells us what happens between sampled points.

  #pagebreak(weak:true)
  #h3[When a calculator loses the difference]

  Consider a second way a table can mislead us. For $x$ close to zero, the two numbers in the numerator of
  $ R(x)=(sqrt(1+x)-1)/x $
  are almost equal. Subtracting them can expose the rounding error in the square root. Dividing the result by a tiny number can then magnify that error.

  #example("2.4",title:"An experiment with rounding",solution:[
    With $x=0.0001$, the square root is about 1.00004999875. Rounded to four decimal places it becomes 1.0000. Subtracting 1 gives zero, so the computed quotient is zero. Keeping more digits gives approximately 0.4999875.
  ])[Suppose a calculator rounds the square root to four decimal places before subtracting. What will it report for $R(0.0001)$?]

  We can arrange the calculation to avoid subtracting nearly equal numbers. Multiply top and bottom by $sqrt(1+x)+1$. The numerator becomes a difference of squares.
  $ R(x) = ((1+x)-1)/(x(sqrt(1+x)+1))
         = 1/(sqrt(1+x)+1) quad (x != 0). $

  With the very same rounded square root the new expression gives $1/(1+1)=0.5$. This is a much better estimate. A computer using floating-point arithmetic also stores numbers with limited precision. The threshold for losing the difference depends on the number format.

  #activity([2.4])[Repeat the four-decimal experiment for $x=-0.00001$. Compare both calculations. Which side of 0.5 should the exact quotient lie on? Use the denominator of the rewritten expression to decide.]

  #panel([A useful check])[
    If estimates suddenly change as you move closer, repeat a row with more precision or use an equivalent expression. A gap in a plotted curve may be too small to see. Check the domain from the original formula.
  ]

  #pagebreak(weak:true)
  #h2[One-sided limits]

  A parcel service charges two francs for a parcel weighing less than 2 kg and four francs for one weighing 2 kg or more, up to 4 kg. What price should you expect if the sender tells you only that the parcel weighs “very nearly 2 kg”?

  #align(center,grid(columns:(46mm,74mm),gutter:4mm,
    graph("step",[Mass and price]),
    align(horizon,[
      Let $x$ be the mass in kilograms and $C(x)$ the charge in francs.
      $ C(x)=cases(2 & "if" 0 < x < 2, 4 & "if" 2 <= x <= 4.) $
      Trace the lower segment from the left. Next trace the upper segment from the right. They end at different heights.
    ])))

  #definition("Approaching from one side")[
    $lim_(x -> a^-) f(x)$ is the *left-hand limit*. Consider only inputs $x<a$. For the *right-hand limit* $lim_(x -> a^+) f(x)$ consider only inputs $x>a$. The signs indicate the side of the input, regardless of the sign of the output.
  ]

  #example("2.5",title:"Reading the price step",solution:[
    All masses just below 2 kg cost two francs. All masses just above cost four francs. Thus
    $ lim_(x -> 2^-) C(x)=2, quad lim_(x -> 2^+) C(x)=4. $
    At exactly 2 kg the second rule applies, giving $C(2)=4$. No single number describes both approaches.
  ])[Find the two one-sided limits at 2 and the price of a parcel weighing exactly 2 kg.]

  #activity([2.5])[The service now charges two francs for parcels weighing exactly 2 kg. Redraw the two circles at the step. Which of the two limits changes? What changes on the receipt?]

  #pagebreak(weak:true)
  #h3[Putting the two sides together]

  Suppose the domain contains inputs arbitrarily close to $a$ on each side. A finite two-sided limit exists precisely when both one-sided limits exist as finite numbers and agree.
  $ lim_(x -> a) f(x)=L quad <==> quad
    lim_(x -> a^-) f(x)=L=lim_(x -> a^+) f(x). $
  Why does this work? If all nearby inputs give outputs close to $L$, then inputs on either side do so. Conversely, if each side works within its own distance, choose the smaller distance. It works for both sides at once.

  #example("2.6",title:"Different rules that agree in the limit",solution:[
    On the left, $x+1$ approaches 3. On the right, $7-2x$ approaches 3. The two-sided limit is 3. For an error below 0.1, the left side requires $abs(x-2)<0.1$ and the right side requires $abs(x-2)<0.05$. The smaller distance 0.05 works on both sides.
  ])[Let $F(x)=x+1$ for $x<2$ and $F(x)=7-2x$ for $x>=2$. Find the limit at 2. How close to 2 guarantees an error below 0.1?]

  #h3[At the edge of a domain]

  For $r(x)=sqrt(x-3)$ the real domain begins at 3. There are no inputs to the left of 3 to investigate. From the right, the inputs 3.01, 3.0001 and 3.000001 give outputs 0.1, 0.01 and 0.001. Indeed, to make the output smaller than any positive number $u$, it suffices to choose $0<x-3<u^2$.

  We write $lim_(x -> 3^+) sqrt(x-3)=0$. In this unit we show the available side explicitly at endpoints. Some texts use an unqualified limit there, with the understanding that only inputs in the domain are considered.

  #activity([2.6])[Find the domain of $w(x)=sqrt(5-x)$. Which side is available at 5? Write the corresponding limit and find a distance that keeps the output below 0.02.]

  #pagebreak(weak:true)
  #h2[Existence and non-existence of limits]

  A jump is one way a finite limit can fail. The two sides of the parcel tariff each settle at a different price. What if a function keeps changing its output, even when we approach from just one side?

  #h3[A misleading sequence of observations]

  Set $f(x)=sin(pi/x)$ for $x != 0$, using radians. Try the positive inputs 1, 0.1, 0.01 and 0.001. Each gives zero in exact arithmetic because the angle is an integer multiple of $pi$. It is tempting to predict a right-hand limit of zero.

  #example("2.7",title:"Finding what the table missed",solution:[
    Sine equals 1 at angles $pi/2+2n pi$. Solving $pi/x=pi/2+2n pi$ gives $x=2/(4n+1)$. At angles $3pi/2+2n pi$ sine equals $-1$, giving $x=2/(4n+3)$. Both families of inputs approach zero from the right as the positive integer $n$ grows.
  ])[Can we find inputs arbitrarily close to zero where the output is 1? Can we also obtain $-1$?]

  #data(4,[$n$],[$x$ giving 1],[$x$ giving 0],[$x$ giving $-1$],
    [1],[$2/5$],[$1/3$],[$2/7$],
    [10],[$2/41$],[$1/21$],[$2/43$],
    [100],[$2/401$],[$1/201$],[$2/403$])

  #align(center,block(width:120mm,height:32mm,{
    // Sample uniformly in 1/x, so even the shortest waves are resolved.
    let pt(x,y) = ((8+215*x)*1mm,(14-10*y)*1mm)
    let axis(a,b) = place(top+left,line(start:a,end:b,stroke:0.5pt))
    axis(pt(0,-1.15),pt(0,1.2))
    axis(pt(0,0),pt(0.51,0))
    for k in range(1,6) {
      axis(pt(k/10,-0.05),pt(k/10,0.05))
      place(top+left,dx:(5.5+21.5*k)*1mm,dy:26mm,text(size:8pt,str(k/10)))
    }
    for y in (-1,1) {
      place(top+left,dx:2mm,dy:(12.5-10*y)*1mm,text(size:8pt,str(y)))
    }
    place(top+left,curve(..range(80,1601).map(i=>if i==80 {curve.move(pt(0.5,0))} else {curve.line(pt(40/i,calc.sin(180deg*i/40)))} ),stroke:0.7pt+blue))
  }))
  #align(center,text(size:9pt)[The graph of $sin(pi/x)$ for $0.025 <= x <= 0.5$. The waves crowd together towards the left.])

  No matter how far you zoom in, the outputs still include both 1 and $-1$. No single number is within 0.5 of both. The right-hand limit fails, so the two-sided limit fails too.

  #activity([2.7])[Find two positive inputs below 0.001 at which the outputs are 1 and $-1$. A plotting program samples only $x=1/n$ for positive integers $n$. What picture might it suggest?]

  #pagebreak(weak:true)
  #h3[When the outputs grow without bound]

  Compare the preceding example with $b(x)=1/x^2$. Here the outputs on the two sides match at equal distances from zero. Agreement at paired inputs alone does not give a finite limit.

  #data(5,[$abs(x)$],[1],[0.1],[0.01],[0.001],
    [$1/x^2$],[1],[100],[10 000],[1 000 000])

  #example("2.8",title:"Beyond any proposed ceiling",solution:[
    The inequality $1/x^2>10^6$ holds for $0<abs(x)<0.001$. More generally, for any positive ceiling $M$, choose $0<abs(x)<1/sqrt(M)$. Then $x^2<1/M$, so $1/x^2>M$. The outputs eventually exceed any fixed positive ceiling.
  ])[How close to zero forces $b(x)$ above one million? Could we do the same for any positive ceiling?]

  We describe this behaviour by writing $lim_(x -> 0) 1/x^2=+infinity$. The symbol describes unbounded growth. There is no finite real limit. In contrast, $sin(pi/x)$ stays between $-1$ and 1 but never settles near zero.

  #activity([2.8])[Compare $1/x$ with $1/x^2$ at $x=plus.minus 0.1$ and $x=plus.minus 0.01$. On which side does $1/x$ become negative? Explain why the statement “both functions approach positive infinity at zero” fails.]

  #h2(numbered:false)[Summary of Section 2]

  - Separate the value at the point from the behaviour nearby. A missing value can coexist with a finite limit.
  - At an interior point, check both sides. At an endpoint, identify which side of the domain is available.
  - Use tables and graphs to propose an answer. Check for missed inputs and rounding errors.
  - A jump, persistent oscillation or unbounded growth can each rule out a finite limit. Identify which behaviour your evidence supports.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 2]

  Give reasons for your answers. Whenever you state that a finite limit fails to exist, describe what prevents it.

  #prompt([2.1])[Translate $lim_(t -> 5) T(t)=18$ into words for a temperature $T$ in degrees Celsius measured at time $t$ minutes. A sensor reports 21 at exactly five minutes. Is that enough to disprove the statement?]

  #prompt([2.2])[Let $f(x)=(x^2-9)/(x-3)$ for $x != 3$ and $f(3)=-2$. Sketch the graph, marking the open and filled points. Find both one-sided limits and the two-sided limit.]

  #prompt([2.3])[Build a table for $p(x)=1+(x+1)^2$ at distances 0.1, 0.01 and 0.001 on either side of $-1$. Predict the limit. How close to $-1$ must the input be for the error to be strictly less than $10^(-6)$?]

  #prompt([2.4])[For $x != 0$, rewrite $(sqrt(4+x)-2)/x$ to avoid subtracting nearly equal numbers. Estimate its limit at zero. Why might an evaluation using the original formula return zero at a small positive input?]

  #prompt([2.5])[A function equals $2x+1$ for $x<1$, equals 8 at 1, and equals $c-x$ for $x>1$. Find $c$ so that the limit at 1 exists. What else would have to change for the value to equal the limit?]

  #prompt([2.6])[A semicircle is given by $y=sqrt(9-x^2)$. Sketch it and state the available one-sided limit at each endpoint. Use the graph to explain why each approach is restricted.]

  #prompt([2.7])[A student checks $cos(pi/x)$ at $x=1/(2n)$ for $n=1,2,3,...$ and predicts a right-hand limit of 1 at zero. Find another family of positive inputs that disproves the prediction.]

  #prompt([2.8])[Classify the behaviour at zero of $abs(x)/x$, $-1/x^2$ and $x sin(pi/x)$ for $x != 0$. For the last function, compare the magnitude of the output with $abs(x)$. Does oscillation alone rule out a limit?]
]
