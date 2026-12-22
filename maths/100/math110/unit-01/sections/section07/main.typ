#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": tank, brackets

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Fundamental Consequences of Continuity]
  #h2[The Intermediate Value Theorem]

  At noon the water in a tank is 0.5 metres deep. Six minutes later it is 3.5 metres deep. The sensor took no readings in between. Did the depth reach exactly 2 metres?

  #tank

  This possible history crosses the target three times. A steady rise could give the same endpoint readings with just one crossing.

  #definition("Intermediate Value Theorem")[
    Let $f$ be continuous on the closed real interval $[a,b]$, where $a<b$. For each number $K$ between $f(a)$ and $f(b)$, there is at least one $c in [a,b]$ such that $f(c)=K$. If $K$ is strictly between the endpoint values, such a $c$ lies in $(a,b)$.
  ]

  #example("7.1",title:"What the two readings guarantee",solution:[
    Assume the depth $H$ varies continuously on $[0,6]$. Since $H(0)=0.5<2<3.5=H(6)$, some $c$ strictly between 0 and 6 satisfies $H(c)=2$. The precise time remains unknown.
  ])[What can we conclude about the depth without assuming the particular curve shown above?]

  #activity([7.1])[At minute 9 the depth is 1.2 m. Assuming continuity, give two disjoint open intervals in which the depth must reach 2 m. Is 4 m ruled out?]

  #pagebreak(weak:true)
  #h3[Why the hypotheses matter]

  Imagine moving a horizontal line up and down the graph. At any height strictly between the endpoint heights, it must meet a continuous curve joining those endpoints. The curve may turn many times. The order of the endpoint heights is immaterial.

  #example("7.2",title:"A display that skips a value",solution:[
    Suppose the controller shows 0 for a depth below 2 m and 1 for a depth of at least 2 m. Its endpoint readings are 0 and 1. The display never reads 0.5 because it jumps at the threshold. The theorem applies to the continuous depth under our assumption. The display follows a different rule.
  ])[Can a digital indicator start at 0 and end at 1 without ever displaying 0.5, even when the water level varies continuously?]

  #activity([7.2])[A student applies the theorem to $f(x)=1/x$ between $-1$ and 1. The endpoint values have opposite signs. Identify the missing hypothesis and explain directly why no input gives output zero.]

  #h3[Where completeness enters]

  Suppose $f(a)<K<f(b)$. Collect all the inputs in $[a,b]$ where the function lies below the target. This set contains $a$ and has upper bound $b$. By completeness it has a real least upper bound, say $c$.

  Think of $c$ as the rightmost boundary of the region below the target. If $f(c)<K$, continuity would keep nearby readings below $K$ even a little farther to the right. That contradicts the upper bound. If $f(c)>K$, a whole neighbourhood of $c$ would be above the target, although points below the target must come arbitrarily close to their least upper bound. This leaves $f(c)=K$.

  The rational example in Section 6 shows why this reasoning needs care. The boundary we need may lie outside a restricted number system. MATH230 develops the full proof over the real numbers.

  #pagebreak(weak:true)
  #h2[Existence of roots]

  An input $r$ satisfying $f(r)=0$ is a *root* or *zero* of $f$. Choosing the target height $K=0$ gives a particularly useful consequence of the Intermediate Value Theorem.

  #panel([The sign-change test])[
    If $f$ is continuous on $[a,b]$ and $f(a)f(b)<0$, then $f$ has at least one root in $(a,b)$. If either endpoint already gives zero, we have found a root directly.
  ]

  #example("7.3",title:"One root or several?",solution:[
    Put $f(x)=x^2-2$. This polynomial is continuous on $[1,2]$, with $f(1)=-1$ and $f(2)=2$. Hence there is at least one root in $(1,2)$.

    For $1<=u<v<=2$, the difference
    $ f(v)-f(u)=(v-u)(v+u) $
    is positive. The function is strictly increasing on this interval. Two different inputs there cannot both give zero. Thus the root is unique in $[1,2]$.
  ])[Prove that $x^2=2$ has exactly one solution between 1 and 2.]

  The argument has two parts. Continuity and the signs give existence. Strict increase gives uniqueness on the chosen interval. On the entire real line the equation has a second solution, $-sqrt(2)$.

  A sign change is sufficient under the continuity hypothesis, but a root can occur without one. For $g(x)=(x-1)^2$ the endpoint values on $[0,2]$ are both 1. At the midpoint the graph touches the horizontal axis and turns back.

  #activity([7.3])[Prove that $x^3+x=1$ has exactly one solution in $(0,1)$. Begin by moving all terms to one side. To establish uniqueness, compare the outputs at two inputs $0<=u<v<=1$.]

  #pagebreak(weak:true)
  #h2[The bisection method]

  We know that $sqrt(2)$ lies between 1 and 2. How many further evaluations of $f(x)=x^2-2$ would we need to locate it within 0.01? We can answer before carrying out the calculations.

  #panel([One bisection step])[
    Start with a continuous function on $[a,b]$ whose endpoint values have opposite signs.
    + Evaluate $f$ at the midpoint $m=(a+b)/2$.
    + If $f(m)=0$, stop. The midpoint is a root.
    + If $f(a)$ and $f(m)$ have opposite signs, keep $[a,m]$. Otherwise keep $[m,b]$.
  ]

  The retained interval is called a *bracket*. Its endpoints still give opposite signs, so it contains at least one root. Its length is half the old length. Both facts are needed for the method to work.

  #example("7.4",title:"The first four steps",solution:[
    The first midpoint is 1.5. Since $1.5^2-2=0.25>0$, keep the half next to the negative endpoint 1. The next midpoint is 1.25. Its output is negative, so the new left endpoint is 1.25.
  ])[Apply bisection to $x^2-2$ on $I_0=[1,2]$. Check the last two rows yourself.]

  #align(center,table(columns:4,align:center,inset:5pt,stroke:none,
    fill:(x,y)=>if calc.even(y) {rgb("#e4eff9")},
    [*Step*],[$m$],[$f(m)$],[*Retained interval*],
    [1],[1.5],[0.25],[$[1,1.5]$],
    [2],[1.25],[$-0.4375$],[$[1.25,1.5]$],
    [3],[1.375],[$-0.109375$],[$[1.375,1.5]$],
    [4],[1.4375],[0.06640625],[$[1.375,1.4375]$]))

  #activity([7.4])[Carry out steps 5 and 6 without rounding the midpoints. Record the signs, the retained intervals and the midpoint of the final bracket.]

  #pagebreak(weak:true)
  #h3[How accurate is the midpoint?]

  Here $I_0$ denotes the starting interval. Each blue interval lies inside the preceding one. Each orange point is the midpoint of its own row. Use its sign to decide which half to draw on the next row.

  #brackets

  After $n$ completed halvings of $[a,b]$, the length is $(b-a)/2^n$. Any root $r$ in the retained interval is at most half that length from its midpoint $c_n$. Thus
  $ abs(c_n-r) <= (b-a)/2^(n+1). $
  The midpoint $c_n$ is the next point we would test. The last midpoint tested to obtain $I_n$ is now an endpoint, unless we stopped at an exact root.

  #example("7.5",title:"Planning the calculation",solution:[
    With $b-a=1$ we want $1/2^(n+1)<=0.01$. After five halvings the bound is $1/64$, too large. After six it is $1/128=0.0078125$. The midpoint of $I_6$ is 1.4140625. Six sign tests and a final midpoint calculation suffice.
  ])[How many halvings guarantee a midpoint error of at most 0.01 for the calculation on $[1,2]$?]

  #activity([7.5])[Starting from a bracket of length 3, how many halvings guarantee a midpoint error at most 0.001? Show that one fewer halving does not give this guarantee.]

  #pagebreak(weak:true)
  #h3[Why the method converges]

  Suppose no midpoint is an exact root. The left endpoints never decrease and the right endpoints never increase. All the intervals are closed and nested. Completeness of the real numbers gives a point common to them all. To see the idea, take the least upper bound of the left endpoints. Every right endpoint bounds all the left endpoints above, so this least upper bound lies in every bracket.

  Since the lengths approach zero, two distinct points cannot both belong to all the intervals. Call the unique common point $r$. Both endpoints approach $r$. If $f(r)$ were positive, continuity would make both endpoint values positive once the bracket was small enough. A negative value leads to the same contradiction with opposite signs. Therefore $f(r)=0$.

  #example("7.6",title:"A bracket that closes on a jump",solution:[
    Let $J(x)=-1$ for $x<1/3$ and $J(x)=1$ otherwise. From $[0,1]$, the first three retained intervals are
    $ [0,1/2], quad [1/4,1/2], quad [1/4,3/8]. $
    The intervals close on $1/3$, the location of the jump. Neither output is zero. The step that fails in the argument above is the use of continuity to control the signs near the common point.
  ])[Can a sign-changing bracket shrink indefinitely around a point that is not a root?]

  #activity([7.6])[The function $p(x)=0.000001(x-100)$ has $abs(p(0))=0.0001$. Find the actual distance from 0 to the root. Does a small output error alone certify a small input error?]

  #panel([Numerical care])[
    Keep the full midpoint for the next step. A displayed value rounded to zero may have either sign. If rounding prevents a reliable sign decision, increase the working precision or report the last verified bracket. The error estimate relies on retaining a valid bracket.
  ]

  #pagebreak(weak:true)
  #h2[The Extreme Value Theorem]

  A sensor records the temperature of a room over a full day. If we knew the continuous temperature curve, could we be sure that there was an instant when the room was warmest? Being able to name an upper bound is only part of the answer. The temperature must actually reach its maximum.

  #definition("Extreme Value Theorem")[
    If $f$ is continuous on a closed, bounded real interval $[a,b]$, then there are points $u,v in [a,b]$ such that
    $ f(u)<=f(x)<=f(v) quad "for every" x in [a,b]. $
    The number $f(u)$ is the *minimum value* and $f(v)$ is the *maximum value*. The points at which they occur need not be unique.
  ]

  #example("7.7",title:"A peak between observations",solution:[
    The function is a polynomial on $[0,6]$, so both extrema exist. Since $(t-3)^2>=0$, the temperature is at most 24 °C, attained at $t=3$. The largest distance from 3 on this interval is 3. Therefore $(t-3)^2<=9$, giving a minimum of $24-9=15$ °C at both $t=0$ and $t=6$.
  ])[A six-hour model gives $T(t)=24-(t-3)^2$ degrees Celsius for $0<=t<=6$. Determine the extreme values and every time at which they occur.]

  Distinguish the maximum value 24 from its location 3. The units make the difference clear. One is a temperature in degrees Celsius and the other is an elapsed time in hours.

  #activity([7.7])[For $P(x)=2+(x-1)^2$ on $[-2,3]$, determine the maximum and minimum values and their locations. What changes if the interval is shortened to $[2,3]$?]

  The theorem guarantees that extreme values are attained. In these examples the squared terms let us locate them directly. Later in MATH110 we will use derivatives to investigate functions whose extreme values are harder to locate by inspection.

  #pagebreak(weak:true)
  #h3[Testing the hypotheses]

  To see why each assumption matters, remove one at a time. Look for an upper bound first. Then ask whether some input attains it.

  #example("7.8",title:"A missing endpoint and a missing reading",solution:[
    On $[0,1)$ the outputs approach 1, but no input gives 1. On $[0,+infinity)$ the outputs have no finite upper bound. In the third case the input 1 is present, but its assigned value is 0. Values just below 1 still approach 1, so the function has no maximum. It fails the left-continuity test at 1.
  ])[Compare $f(x)=x$ on $[0,1)$ and on $[0,+infinity)$ with the rule $g(x)=x$ for $0<=x<1$ and $g(1)=0$ on $[0,1]$. Which hypothesis fails in each case?]

  #activity([7.8])[Give a continuous function on $(0,1)$ that attains both a maximum and a minimum. Can you find a non-constant example? Explain why your example is compatible with the theorem.]

  #h3[How completeness helps]

  Imagine trying to construct a continuous function on $[a,b]$ with arbitrarily large positive values. At least one closed half would also have to be unbounded above, since two bounded halves would give a bound for the whole interval. Repeating this choice produces nested closed intervals of shrinking length.

  Completeness supplies a common point $c$. Continuity there keeps the outputs within 1 of $f(c)$ on a small enough neighbourhood. Eventually a whole selected interval fits inside that neighbourhood. This contradicts the choice of the interval as unbounded above.

  Once the outputs are bounded above, completeness gives their least upper bound $S$. If no input attained $S$, then $1/(S-f(x))$ would be continuous on the same closed interval and unbounded above, since $f(x)$ can come arbitrarily close to $S$. The contradiction shows why the maximum is attained. Applying the same reasoning to $-f$ gives the minimum. MATH230 gives a formal treatment of these arguments.

  #pagebreak(weak:true)
  #h2[Continuity and mathematical modelling]

  Return to the water tank. During a separate filling test, the pump runs without interruption. An engineer proposes the model
  $ H(t)=1+0.5t^2 quad (0<=t<=3), $
  with time in minutes and depth in metres. A switch closes when the water reaches 2 metres. Which part of this system can we model as continuous?

  #example("7.9",title:"Predicting the switch time",solution:[
    Subtract the threshold to get $F(t)=0.5t^2-1$. This continuous function satisfies $F(1)=-0.5$ and $F(2)=1$. It increases strictly on $[0,3]$, so there is exactly one switch time. Multiplying by 2 gives $t^2-2=0$, the problem solved in Section 7.3.

    Our midpoint estimate is 1.4140625 minutes. Multiplying by 60 gives about 84.84 seconds. The midpoint error bound of $1/128$ minute is $60/128=0.46875$ seconds before rounding.
  ])[Estimate when the switch closes and give a bound on the numerical error under this model.]

  The ideal switch output is
  $ S(t)=cases(0 & "if" H(t)<2, 1 & "if" H(t)>=2.) $
  The water depth passes through every intermediate level. The switch jumps from 0 to 1. Using a continuous model for the water and a discontinuous rule for the indicator describes two different features of the same experiment.

  #activity([7.9])[The switch may actually close at any level between 1.98 and 2.02 metres. Assuming the depth model is exact, find the earliest and latest possible closing times. Express the width of the time interval in seconds.]

  More bisection steps can reduce the numerical error for a specified threshold. They cannot tell us which threshold the switch uses. That requires information about the instrument. The prediction also depends on whether the pump really follows the proposed filling law.

  #pagebreak(weak:true)
  #h3[From a level to a rate]

  For the same tank, suppose we want to know how quickly the depth is changing at minute 2. Continuity tells us that nearby readings are close to $H(2)$. A rate compares how much the depth changes with how much time elapses.

  #example("7.10",title:"A difference quotient for the tank",solution:[
    At $t=2$ the depth is 3 m. For a non-zero time step $h$ with $2+h$ in the recording interval, the average rate in metres per minute is
    $ (H(2+h)-H(2))/h
       = (2h+0.5h^2)/h=2+0.5h. $
    Both sides approach 2 as $h -> 0$. The instantaneous rate at minute 2 is therefore 2 metres per minute.
  ])[Find the limiting average rate of change of $H(t)=1+0.5t^2$ at $t=2$.]

  #activity([7.10])[For the trolley in Section 6, $s(t)=2-abs(t-2)$. Calculate $(s(2+h)-s(2))/h$ for $h<0$ and for $h>0$ near zero. The position is continuous at 2. Does the instantaneous velocity exist there?]

  #h2(numbered:false)[Summary of Section 7]

  - The Intermediate Value Theorem guarantees that a continuous function takes every value between its endpoint values. Strict monotonicity can establish uniqueness.
  - Bisection keeps a sign-changing bracket. After $n$ halvings the midpoint error is at most $(b-a)/2^(n+1)$ for a root in the retained interval.
  - The Extreme Value Theorem guarantees that continuous functions on closed, bounded real intervals attain a minimum and a maximum.
  - A continuous physical quantity can trigger a discontinuous measurement or decision. Separate uncertainty about the model from numerical error.

  #panel([Looking ahead to Unit 2])[
    In Unit 1 we used limits to study a rate at a particular time. In Unit 2 we will let the observation time vary and ask when the limiting slopes themselves define a new function.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 7]

  Name the result you use and check its hypotheses. For numerical estimates, state what the error bound measures.

  #prompt([7.1])[A continuous temperature record gives 12 °C at 08:00, 19 °C at 10:00 and 14 °C at noon. How many distinct times at 16 °C are guaranteed? Must the temperature have reached 20 °C?]

  #prompt([7.2])[A student argues that $p(x)=(x-1)(x-2)(x-3)$ has exactly one root in $[0,4]$ because its endpoint values have opposite signs. Identify the valid conclusion and find all the roots.]

  #prompt([7.3])[Show that $x^3+2x-5=0$ has exactly one solution in $[1,2]$. Use a comparison of outputs to justify uniqueness.]

  #prompt([7.4])[Starting with $[1,2]$, perform four bisection steps for $f(x)=x^3-2$. Report the retained interval, its midpoint and the midpoint error bound.]

  #prompt([7.5])[An initial bracket has length 5. How many completed halvings guarantee an error of at most $10^(-4)$ if the midpoint of the final interval is returned?]

  #prompt([7.6])[A program tries to bisect $f(x)=1/(x-2)$ on $[1,4]$. Give the first two retained intervals. Explain why opposite signs fail to guarantee a root here.]

  #prompt([7.7])[Find both extreme values of $f(x)=9-(x+1)^2$ on $[-4,1]$ and where they occur. What changes on $(-4,1]$?]

  #prompt([7.8])[Define $g(x)=1/x$ for $0<x<=1$ and $g(0)=0$. Does the Extreme Value Theorem apply on $[0,1]$? Determine which extrema exist.]

  #prompt([7.9])[A lift follows a continuous height function $z(t)$ with $z(0)=0$ and $z(12)=30$ metres. Its display shows the greatest integer at most $z(t)/3$. Must the lift pass through 13.5 metres? Must the display show 4.5?]

  #prompt([7.10])[A trolley has position $s(t)=t^2+2t$ metres. For a fixed $a>0$, simplify the average velocity from $a$ to $a+h$ and find its limit as $h -> 0$. Evaluate the result at three seconds.]
]
