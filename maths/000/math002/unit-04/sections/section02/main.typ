#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let green=rgb("#18654e")
#let orange=rgb("#bb5026")
#let chart(xs,ys,curves,guide:none)=align(center,block(width:124mm,height:61mm,breakable:false,{
  let X(x)=(12+105*(x - xs.first())/(xs.last() - xs.first()))*1mm
  let Y(y)=(51 - 47*(y - ys.first())/(ys.last() - ys.first()))*1mm
  let grid(v)=if v==0 {0.8pt+black} else {0.4pt+rgb("#b9ceca")}
  let seg(p,q,s)=place(top+left,line(start:p,end:q,stroke:s))
  for x in xs {
    seg((X(x),4mm),(X(x),51mm),grid(x))
    place(top+left,dx:X(x) - 5mm,dy:53mm,block(width:10mm,align(center,text(size:9pt,str(x)))))
  }
  for y in ys {
    seg((12mm,Y(y)),(117mm,Y(y)),grid(y))
    place(top+left,dy:Y(y) - 1.7mm,block(width:10mm,align(right,text(size:9pt,str(y)))))
  }
  place(top+left,dx:120mm,dy:Y(0) - 2mm,[$x$])
  place(top+left,dx:X(0) - 1mm,dy:-2mm,[$y$])
  if guide!=none {seg((12mm,Y(guide)),(117mm,Y(guide)),(paint:black,dash:"dashed",thickness:0.8pt))}
  for (f,c) in curves {
    let prev=none
    for i in range(361) {
      let x=xs.first()+(xs.last() - xs.first())*i/360
      let y=f(x)
      let pt=if ys.first()<=y and y<=ys.last() { (X(x),Y(y)) }
      if pt!=none and prev!=none {seg(prev,pt,1.25pt+c)}
      prev=pt
    }
  }
}))
#let two(x)=calc.pow(2,x)
#let sq(x)=x*x

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Exponential Functions]

  Imagine that someone erases the units and the starting size from the harbour archive records. Could you still recognise the growth rule? Divide every forecast by the initial size. For the second forecast this leaves $1.2^t$. Its value tells us how many times the original size we have at time $t$.

  #h2[Defining exponential functions]

  #definition("Exponential function")[
    For a fixed real number $a>0$ with $a!=1$, the exponential function with base $a$ is
    $ f(x)=a^x, quad x in RR. $
    Its domain is all real numbers. Its range is the set of all positive real numbers, $(0,infinity)$.
  ]

  What makes the conditions useful? A negative base such as $-4$ causes a problem at $x=1/2$, since no real number squares to $-4$. Zero fails at $x=-1$, since division by zero is undefined. The rule $1^x=1$ works everywhere, but its range consists of just one value. We treat it separately as a constant function.

  #block(breakable: false)[
    #example("2.1", title: "Which quantity varies?", solution: [
      The values of $f$ are $1/4,1,4$. Its exponent varies. In the power function $g$ the exponent stays at 2 and the base varies, giving $4,0,4$. Agreement at 2 tells us little about the other inputs.
    ])[Compare $f(x)=2^x$ and $g(x)=x^2$ at $x=-2,0,2$. Which is a power function?]
  ]

  #block(breakable: false)[
    #activity([2.1])[Classify $(1/3)^x$, $x^(1/3)$, $(-3)^x$ and $1^x$. Which are real-valued for every real input? For each such rule give the range. Interpret the fractional power of $x$ as a real cube root.]
  ]

  #pagebreak(weak:true)
  #h2[Fundamental properties]

  Think of $f(x)=a^x$ as a multiplier over an interval of length $x$. Over zero time nothing changes, so the multiplier is $f(0)=1$. Over any real interval it is positive, even when the exponent is negative.

  #panel([Splitting an interval])[
    The exponent law $a^(x+h)=a^x a^h$ gives two ways to express the same relationship.
    $ f(x+h)=f(x)f(h), quad f(x+h)/f(x)=a^h. $
    For a fixed step $h$, the ratio is independent of the starting point $x$.
  ]

  For $h>0$ and $a>1$, the factor $a^h$ exceeds 1. Multiplying the positive number $f(x)$ by it gives $f(x+h)>f(x)$. Thus the function is *strictly increasing*. When $0<a<1$, the factor lies between 0 and 1 and the function is *strictly decreasing*. Either way, different inputs give different outputs.

  #block(breakable: false)[
    #example("2.2", title: "Comparing without a calculator", solution: [
      The input increases by $3/2$ and the base is below 1. The second value is smaller. Its ratio to the first is $(3/4)^(3/2)=3 sqrt(3)/8$, which is indeed between 0 and 1.
    ])[Which is larger, $(3/4)^(-2)$ or $(3/4)^(-1/2)$? Find the ratio of the second value to the first.]
  ]

  #block(breakable: false)[
    #activity([2.2])[For $f(x)=5^x$, arrange $f(-0.3)$, $1$, $f(0.2)$ and $0$ in increasing order. Find the factor from the first function value to the second. How would the order change for base $1/5$?]
  ]

  #pagebreak(weak:true)
  #h3[Using the algebra of multipliers]

  Take $h=-x$ in the splitting rule. The two factors multiply to $f(0)=1$, so $f(-x)=1/f(x)$. More generally,
  $ f(x-y)=f(x)/f(y), quad f(k x)=f(x)^k. $
  These identities let us calculate with known outputs even when we do not know the base.

  #block(breakable: false)[
    #example("2.3", title: "Working with hidden inputs", solution: [
      Combining intervals gives $6 times 4=24$. Doubling the first interval and reversing the second gives $6^2/4=9$. Halving the combined interval gives $sqrt(24)=2 sqrt(6)$. The positive root is required because every output is positive.
    ])[Suppose $f(x)=a^x$, $f(u)=6$ and $f(v)=4$. Find $f(u+v)$, $f(2u-v)$ and $f((u+v)/2)$.]
  ]

  #block(breakable: false)[
    #activity([2.3])[A student argues that $f(2x)=2f(x)$. Test this at zero. For $f(x)=2^x$, find the one value of $x$ for which the claim happens to hold.]
  ]

  #panel([What if the initial value is 100?])[
    The archive model $B(t)=100 times 1.2^t$ still has the ratio $B(t+h)/B(t)=1.2^h$. But multiplying $B(t)$ and $B(h)$ counts the initial 100 twice. Instead, $B(t+h)=B(t)B(h)/100$. Dividing by the initial value at the outset explains why we studied the simpler function first.
  ]

  #block(breakable: false)[
    #activity([2.4])[A population model $P(t)=C a^t$ gives $P(0)=40$, $P(2)=60$. Predict $P(4)$ and $P(6)$ without finding $a$.]
  ]

  #pagebreak(weak:true)
  #h2[Graphs of exponential functions]

  Sketch $y=2^x$ by plotting the points for integer inputs from $-3$ to 3. Now reverse the order of the outputs. The second curve represents $y=(1/2)^x$.

  #chart(range(-3,4),(0,1,2,4,6,8),((two,green),(x=>two(-x),orange)))

  The green curve rises and the orange curve falls. Both pass through $(0,1)$. Since $(1/2)^x=2^(-x)$, changing the base to its reciprocal reflects the graph in the $y$-axis. The point $(3,8)$ becomes $(-3,8)$.

  #definition("Horizontal asymptote")[
    A line $y=L$ is a horizontal asymptote if the vertical distance from the curve to the line becomes and stays as small as we wish as $x$ goes sufficiently far to the right or left.
  ]

  #block(breakable: false)[
    #example("2.4", title: "Is the curve on the axis?", solution: [
      The heights are $1/512>0.001$ and $1/1024<0.001$. Each further unit halves the height, so it can become arbitrarily small. The line $y=0$ is an asymptote. No finite input gives zero.
    ])[For the orange curve, compare the heights at 9 and 10 with 0.001. What happens further to the right?]
  ]

  #block(breakable: false)[
    #activity([2.5])[Reflect the point $(2,9)$ on $y=3^x$ to obtain a point on $y=(1/3)^x$. On which side does each graph approach its asymptote?]
  ]

  #pagebreak(weak:true)
  #h3[Comparing bases on either side of zero]

  At $x=1$ a graph of $y=a^x$ has height $a$. This gives a convenient way of identifying the base. Does the graph with the larger base stay above the other one everywhere?

  #chart(range(-2,3),(0,1,3,5,7,9),((two,green),(x=>calc.pow(3,x),orange)))

  The orange graph is $3^x$ and the green graph is $2^x$. Their heights at $x=2$ are 9 and 4. At $x=-2$ the heights are $1/9$ and $1/4$. Taking reciprocals reverses the order.

  #block(breakable: false)[
    #example("2.5", title: "Locating an intersection", solution: [
      Divide the heights to obtain $(3/2)^x$. This ratio increases strictly and equals 1 at zero. It exceeds 1 exactly when $x>0$. The only crossing is $(0,1)$.
    ])[Where is $3^x$ greater than $2^x$? Could there be another crossing beyond the edge of the graph?]
  ]

  #block(breakable: false)[
    #activity([2.6])[Sketch $y=0.8^x$ and $y=0.5^x$ together. Which lies higher at $x=3$ and which at $x=-3$? Explain why the answer changes even though both curves decrease.]
  ]

  #pagebreak(weak:true)
  #h2[Transformations of exponential functions]

  Recall how a change to the input or output moves a point on a graph. Start with $f(x)=2^x$. An outside multiplier changes the height. An inside multiplier changes the input at which we reach a given height.

  #align(center,table(columns:3,inset:5pt,stroke:0.45pt+green,
    [*Rule*],[*Image of $(u,v)$*],[*Effect*],
    [$3f(x)$],[$(u,3v)$],[Stretch vertically],
    [$f(3x)$],[$(u/3,v)$],[Compress horizontally],
    [$-f(x)$],[$(u,-v)$],[Reflect in the $x$-axis],
    [$f(-x)$],[$(-u,v)$],[Reflect in the $y$-axis]))

  For instance, to recover the original output $f(6)$ on the graph of $f(3x)$, solve $3x=6$. The new input is 2. This is why a multiplier of 3 inside the function divides horizontal distances by 3.

  #block(breakable: false)[
    #example("2.6", title: "Same numbers, different roles", solution: [
      At zero the outputs are 3 and 1. At one they are 6 and 8. The outside multiplier leaves the doubling factor unchanged. For $h$, a single step advances the original input by three units, so the output multiplies by $2^3=8$.
    ])[Compare $g(x)=3 times 2^x$ and $h(x)=2^(3x)$ at zero and one. Which doubles over a unit step?]
  ]

  #block(breakable: false)[
    #activity([2.7])[Follow the point $(2,4)$ through each transformation in the table. Then locate its image on $y=-2^(-x/2)$. Which of these five graphs lie below the horizontal axis?]
  ]

  #pagebreak(weak:true)
  #h3[Moving the curve and its asymptote]

  Translate $y=2^x$ one unit to the right and two units down. To get the old height at input $u$, we now need $x-1=u$. Each point $(u,v)$ moves to $(u+1,v-2)$.

  #chart(range(-2,5),(-2,0,2,4,6,8),((two,green),(x=>two(x - 1) - 2,orange)),guide:-2)

  The orange graph is $y=2^(x-1)-2$. The green graph shows the original curve. The horizontal translation leaves the asymptote in place. The vertical translation moves it to the dashed line $y=-2$.

  #block(breakable: false)[
    #example("2.7", title: "Crossing the axis", solution: [
      At $x=0$ the height is $1/2-2=-3/2$. For height zero we need $2^(x-1)=2$, so $x=2$. Only the power is required to be positive. Subtracting 2 gives the range $(-2,infinity)$.
    ])[Find both intercepts and the range of the translated function. Why can it cross the horizontal axis?]
  ]

  #block(breakable: false)[
    #activity([2.8])[Translate $y=2^x$ two units left and three up. Give the rule, asymptote and image of $(0,1)$. Does the curve meet either coordinate axis?]
  ]

  #pagebreak(weak:true)
  #h3[Reading parameters in a model]

  #panel([A transformed exponential])[
    For $a>0$, $a!=1$ and nonzero $A$ and $b$, write
    $ F(x)=K+A a^(b(x-h)). $
    At $x=h$ the output is $K+A$. The signed difference from the asymptote $y=K$ is $F(x)-K$. It has the sign of $A$ and multiplies by $a^b$ each unit step.
  ]

  If $A>0$, the range is $(K,infinity)$. If $A<0$, it is $(-infinity,K)$. A negative $A$ reverses the direction of change. A factor below one can therefore describe a reading that rises towards a fixed level.

  #block(breakable: false)[
    #example("2.8", title: "Warming towards room temperature", solution: [
      Initially the probe reads $20-12=8$ degrees. At three hours it reads $20-6=14$ and at six hours $20-3=17$. The gap $20-T(t)$ halves every three hours. The reading rises towards 20. On the physical domain the range is $[8,20)$.
    ])[A probe is brought indoors at noon. At $t$ hours after noon, its temperature in degrees Celsius is modelled by $T(t)=20-12 times 2^(-t/3)$ for $t>=0$. What halves every three hours?]
  ]

  #block(breakable: false)[
    #activity([2.9])[A second probe starts at 44 degrees in the same room at 2 pm. Its gap from room temperature halves every two hours. Using hours since noon, give its model and domain. Predict the reading at 6 pm.]
  ]

  Parameter descriptions can overlap. For instance, $2^(x+1)=2 times 2^x$. A shift left by one and a vertical stretch by two give exactly the same graph. A stated reference time can tell us which description is more useful.

  #pagebreak(weak:true)
  #h2[Comparing exponential and polynomial growth]

  A square of side $x$ has area $x^2$. A second process starts at one unit and doubles for each unit increase in $x$. Which produces the larger number?

  #align(center,table(columns:9,inset:4pt,stroke:0.45pt+green,
    [$x$],[0],[1],[2],[3],[4],[5],[6],[10],
    [$x^2$],[0],[1],[4],[9],[16],[25],[36],[100],
    [$2^x$],[1],[2],[4],[8],[16],[32],[64],[1024]))

  #chart(range(0,7),(0,8,16,24,32,40,48,56,64),((sq,orange),(two,green)))

  The orange parabola is higher at 3. The green exponential catches it again at 4. A sketch ending at 3 could easily suggest the wrong long-term prediction.

  #block(breakable: false)[
    #example("2.9", title: "Comparing successive factors", solution: [
      The square multiplies by $25/16$, while the exponential doubles. For integers $n>=4$, the square's factor $(1+1/n)^2$ is at most $25/16<2$. Starting level at 4, the exponential gains a larger factor at every step thereafter.
    ])[From 4 to 5, by what factor does each output grow? Why does the exponential stay ahead at subsequent integer steps?]
  ]

  #block(breakable: false)[
    #activity([2.10])[Compare $x^3$ with $2^x$ at 8, 9 and 10. Between which consecutive inputs does the lead change? What happens to the cube's factor as $x$ grows?]
  ]

  #pagebreak(weak:true)
  #h3[Why a slow exponential eventually wins]

  A large increase can be misleading. The rule $1000x^2$ gains 21 000 units from 10 to 11, while $1.1^x$ gains less than one. Compare their factors over a step starting at a positive input.
  $ (1000(x+1)^2)/(1000x^2)=(1+1/x)^2, quad 1.1^(x+1)/1.1^x=1.1. $
  At $x=100$ the first factor is already down to 1.0201. From there on, the ratio of the exponential to the polynomial multiplies by at least $1.1/1.0201>1.07$ per unit step. Repeated gains of at least 7% will eventually overcome any finite initial disadvantage.

  #panel([Eventual dominance])[
    For any fixed $a>1$, $p>0$ and $C>0$, the graph of $a^x$ lies above $C x^p$ for all sufficiently large $x$. The crossover may lie far outside a convenient plotting window.
  ]

  The same reasoning helps explain the general result. The factor $(1+1/x)^p$ approaches 1, while $a$ stays above 1. A polynomial of degree $d$ also grows at most as fast as a constant times $x^d$ for $x>=1$, since each lower power is at most $x^d$. We leave a formal treatment to calculus.

  #block(breakable: false)[
    #example("2.10", title: "A large head start", solution: [
      At 100 the values are about 13 781 and 10 000 000. At 200 they are about 189 905 276 and 40 000 000. The exponential already has the larger factor at 100 but only overtakes the polynomial later in this interval.
    ])[Compare $1.1^x$ with $1000x^2$ at 100 and 200. Does a larger factor at 100 imply a larger value there?]
  ]

  #block(breakable: false)[
    #activity([2.11])[A report calls the readings 10, 40, 90, 160, 250 exponential because the gains keep growing. The readings are equally spaced from $x=1$. Test the claim, suggest a simple power rule and predict the next reading under your rule.]
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 2]

  A fixed base and a variable exponent give the rule $f(x)=a^x$. Take $a>0$ and $a!=1$. The input can be any real number and the output can be any positive real number. The constant case $a=1$ has only one output.

  #align(center,table(columns:3,inset:5pt,stroke:0.45pt+green,
    [*Feature*],[$a>1$],[$0<a<1$],
    [Points on the curve],[$(0,1)$ and $(1,a)$],[$(0,1)$ and $(1,a)$],
    [Direction],[Increasing],[Decreasing],
    [Approach to $y=0$],[Far to the left],[Far to the right],
    [Factor over $h>0$],[$a^h>1$],[$0<a^h<1$]))

  *Three questions to ask about a graph*

  *What happens over equal steps?* For the basic exponential, $f(x+h)=f(x)f(h)$. A constant ratio over a fixed step is evidence for an exponential model. A finite set of readings alone cannot tell us what happens between them.

  *Which height is the reference level?* For $F(x)=K+A a^(b(x-h))$, measure vertical differences from $K$. At $x=h$ this difference is $A$. Each unit step multiplies it by $a^b$. The line $y=K$ is the asymptote when $A$ and $b$ are nonzero.

  *How far does the graph extend?* A polynomial can be higher throughout the visible window. For any fixed $p>0$, the factor for $x^p$ over a unit step approaches 1 as $x$ increases. A fixed exponential growth factor greater than 1 eventually gives the exponential the lead.

  #panel([Looking ahead])[
    The harbour archive reaches three times its starting size when $1.2^t=3$. Since $1.2^6<3<1.2^7$, we know the time lies between six and seven months. Strict increase means there can be only one such time. In Section 3 we will give a name to the operation that finds it.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 2]

  #block(breakable: false)[
    #prompt([2.1])[Identify the basic exponential functions among $7^x$, $x^7$, $(sqrt(2))^x$, $0^x$, $1^x$ and $(-2)^x$. Explain each exclusion.]
  ]

  #block(breakable: false)[
    #prompt([2.2])[For $f(x)=(4/9)^x$, find the outputs at $-1$, $0$, $1/2$ and $3/2$. Give the domain, range and direction of change.]
  ]

  #block(breakable: false)[
    #prompt([2.3])[Let $f(x)=a^x$ with $f(s)=12$ and $f(t)=3$. Find $f(s-t)$, $f(-t)$, $f((s+t)/2)$ and $f(2t-s)$.]
  ]

  #block(breakable: false)[
    #prompt([2.4])[A graph $y=a^x$ passes through $(-2,16)$. Find the base and sketch the graph together with its reflection in the vertical axis. Label their common point and asymptote.]
  ]

  #block(breakable: false)[
    #prompt([2.5])[Without evaluating either power, solve $(0.7)^x>(0.9)^x$. Explain what happens at zero.]
  ]

  #block(breakable: false)[
    #prompt([2.6])[Describe how to obtain $y=5-2 times 3^(x+1)$ from $y=3^x$. Give the asymptote, range, direction and vertical intercept.]
  ]

  #block(breakable: false)[
    #prompt([2.7])[Find $A$ and $q$ if $G(x)=4+A q^x$, $q>0$, $G(0)=22$ and $G(2)=6$. Predict $G(3)$.]
  ]

  #block(breakable: false)[
    #prompt([2.8])[A sensor reading follows $R(t)=7+32 times 2^(-t/4)$ for $t>=0$ in minutes. Find the first time the reading reaches 11. Does it ever reach 7?]
  ]

  #block(breakable: false)[
    #prompt([2.9])[At $x=1,2,3,4$, one rule gives 3, 12, 27, 48 and another gives 3, 6, 12, 24. Fit a power rule and a scaled exponential. Compare their predictions at 8.]
  ]

  #block(breakable: false)[
    #prompt([2.10])[Sketch $2^x$ and $5x^2$ for $0<=x<=10$. Compare their values at 8 and 9. Show that the exponential stays ahead at every integer from 9 onwards.]
  ]

  #block(breakable: false)[
    #prompt([2.11])[An archive grows from 80 GB to 180 GB in two months. Assume a continuous exponential model. Predict its size after one month and after three months. Compare with an affine model through the same observations.]
  ]

]
