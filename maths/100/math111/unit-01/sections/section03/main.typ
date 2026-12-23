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
  #h1(new-page:false)[The Definite Integral]
  #h2[Defining the definite integral]

  Two glaziers measure the same window. One uses equal strips and measures at the left edge of each strip. The other makes extra cuts near the steepest part and measures at points of her own choosing. Their first estimates differ. What would convince you that they are measuring the same quantity?

  We found a useful answer in Section 2. For the window, once the widest strip is narrow enough, *every* permitted estimate is close to $14/3$. The word “every” is the key to the definition.

  #panel([The Riemann integral])[
    Let $f$ be a bounded real-valued function on $[a,b]$, with $a<b$. Suppose there is a number $I$ with the following property.

    For every tolerance $epsilon>0$ there is a width $delta>0$ such that for every partition $P$ with $norm(P)<delta$ and every choice of samples $xi_i in [x_(i-1),x_i]$,
    $ abs(sum_(i=1)^n f(xi_i) Delta x_i - I) < epsilon. $
    Then $f$ is *Riemann integrable* on $[a,b]$. Its *definite integral* is the number
    $ integral_a^b f(x) dif x = lim_(norm(P) -> 0) S(P,xi) = I. $
  ]

  #example("3.1",title:"A guarantee for both glaziers",solution:[
    The error is at most the gap between the endpoint sums. Section 2 bounded that gap by $4 norm(P)$. Choose $delta=0.02/4=0.005$ metres. If every strip is narrower than 5 mm, either glazier meets the tolerance, wherever the measurements are taken.
  ])[Choose a mesh condition guaranteeing an error below 0.02 square metres for the window.]

  #activity([3.1])[Find a sufficient width for an error below 0.004 square metres. Does your argument guarantee a strict error below that tolerance when the mesh equals your chosen width?]

  #pagebreak(weak:true)
  #h3[Reading an integral]

  Read $integral_0^2 (1+x^2) dif x$ aloud as “the integral from zero to two of one plus x squared with respect to x”. Each part has a counterpart in the finite sum.

  #readings(3,[In the sum],[In the integral],[Meaning],
    [$x_0, x_n$],[$0,2$],[Lower and upper limits],
    [$f(xi_i)$],[$1+x^2$],[Integrand evaluated along the interval],
    [$Delta x_i$],[$dif x$],[Variable supplying the widths],
    [$sum$],[$integral$],[Accumulation])

  The *limits of integration* specify the endpoints. They need not be the smallest and largest values of the integrand. In the window problem the endpoints are 0 and 2, while the heights range from 1 to 5.

  The symbol $dif x$ tells us to form widths along the $x$-axis. In this definition we take a limit of whole sums. We never substitute zero for a width or assign a particular small numerical value to $dif x$.

  #example("3.2",title:"Which letter is free to change?",solution:[
    Renaming the axis leaves the heights and widths unchanged, so the first two integrals both equal $14/3$. In the third, $x$ stays fixed while $t$ varies. Every rectangle has height $1+x^2$ and their widths total 2. The result is $2(1+x^2)$, a function of the parameter $x$.
  ])[Compare the three expressions
    $ integral_0^2 (1+x^2) dif x, quad integral_0^2 (1+t^2) dif t, quad integral_0^2 (1+x^2) dif t. $
  ]

  #activity([3.2])[In $integral_1^4 (p+2t) dif t$, rename the variable of integration to $u$. Now set $p=1$ and evaluate using the area of a trapezium. What would $integral_1^4 (p+2t) dif p$ give instead, with $t$ held fixed?]

  #pagebreak(weak:true)
  #h2[Signed area]

  A trolley moves along a straight track. Take motion to the right as positive. Its velocity in metres per second is $v(t)=3-t$ for $0<=t<=5$, with time measured in seconds. After three seconds the trolley stops for an instant and reverses direction.

  #pair("velocity","speed",[Displacement from velocity],[Distance from speed])

  In a Riemann sum each width is positive for a forward time interval. A negative velocity therefore contributes a negative product. The left graph shows *signed area*. The right graph uses speed $abs(v(t))$, so motion in either direction adds to the distance.

  #example("3.3",title:"Where does the trolley finish?",solution:[
    The first triangle has area $3 dot 3/2=4.5$. The second has geometric area $2 dot 2/2=2$ and lies below the axis. Hence
    $ integral_0^5 v(t) dif t &= 4.5-2=2.5, \
      integral_0^5 abs(v(t)) dif t &= 4.5+2=6.5. $
    The trolley finishes 2.5 m to the right of its starting point. Its wheels have travelled 6.5 m.
  ])[Find the displacement and the distance travelled in five seconds.]

  #activity([3.3])[The trolley starts at the 12 m mark. Find its position at 3 s and at 5 s. If the same velocity law continues until 6 s, where does it finish and how far has it travelled altogether?]

  #pagebreak(weak:true)
  #h3[How much information survives cancellation?]

  Suppose you see only a display showing a net displacement of 2.5 m. Could you reconstruct the journey? A second trolley moving steadily at 0.5 m/s for five seconds would give the same display.

  Let $P$ be the total geometric area above the axis and $N$ the magnitude of the area below. Both numbers are non-negative. When the graph has finitely many sign changes, split it at those changes and add the pieces:
  $ "signed integral" = P-N, quad "geometric area" = P+N. $

  #example("3.4",title:"Recovering the two contributions",solution:[
    Write $P-N=-4$ and $P+N=18$. Adding gives $2P=14$, so $P=7$. Subtracting the first equation from the second gives $2N=22$, so $N=11$. Seven litres entered and eleven left.
  ])[A tank has a single pipe that can carry water in either direction. Inward flow is positive. The net change is $-4$ litres and 18 litres passed through the pipe in total. Find the amounts moving each way.]

  #activity([3.4])[A cyclist rides 26 km along a straight road and finishes 6 km west of the start. Take east as positive. Find the distances ridden east and west. Could a journey of 26 km give a displacement of 30 km? Explain.]

  #panel([Where to put the absolute value])[
    In $abs(integral_a^b f(x) dif x)$ cancellation occurs before you take the magnitude. In $integral_a^b abs(f(x)) dif x$ the negative heights are reflected first. On the trolley graphs these operations give 2.5 and 6.5 respectively.
  ]

  An integral can vanish even when the integrand is large over most of the interval. Equal positive and negative contributions are sufficient. To conclude that a continuous function with zero integral vanishes everywhere, we need an extra condition, such as non-negativity.

  #pagebreak(weak:true)
  #h2[Understanding integrability]

  Does a single break in a graph prevent all sums from approaching one number? Consider a pump that changes setting after one minute. A measurement at the exact instant of switching might record either setting.

  #pair("jump","spike",[A change of setting],[A single exceptional reading])

  The filled dot gives the actual value at $x=1$. The open circle shows a value excluded there. The two vertical scales differ. In the second graph $g(x)=1$ except that $g(1)=10$.

  #example("3.5",title:"A jump in flow",solution:[
    The first minute contributes 1 litre and the second contributes 2 litres. A strip straddling 1 may use the wrong rate on part of that strip. The rates differ by 1, so its error is at most its width. If 1 is a cut, a sample at 1 may instead affect the strip immediately to its left. Either way the error is at most $norm(P)$ and tends to zero. The integral is 3 litres.
  ])[The first graph gives a flow of 1 L/min for $0<=x<1$ and 2 L/min for $1<=x<=2$. Explain why the integral is independent of how the switch is sampled.]

  #activity([3.5])[For the second graph, begin with the constant height 1. How many strips could use the sample 1 if it is a cut? Bound the extra contribution in terms of the mesh. Deduce the integral of $g$ on $[0,2]$.]

  A fixed change at one point affects at most two adjacent strips. The widths of these strips shrink to zero. The same reasoning applies to any fixed finite number of altered values.

  #pagebreak(weak:true)
  #h3[When can we rely on an integral existing?]

  A function is *bounded* on an interval if some finite number $B$ satisfies $abs(f(x))<=B$ everywhere on it. Here are useful sufficient conditions for the ordinary Riemann integral on a closed, finite interval.

  - Every continuous function on $[a,b]$ is integrable there.
  - A function that is continuous in finitely many pieces, with finite one-sided limits at the ends of the pieces and finite assigned values at the cuts, is also integrable.

  The second condition permits the jumps we just studied. We use these results here without their general proofs. MATH230 develops the underlying analysis.

  #example("3.6",title:"Bounded, yet impossible to sample reliably",solution:[
    Every interval of positive width contains both rational and irrational numbers. Choose a rational sample in every strip. All heights are 1 and the sum is 1. Choose irrational samples on the very same partition. All heights are 0 and the sum is 0. The disagreement persists for arbitrarily small meshes. No single number meets the definition in Section 3.1.
  ])[On $[0,1]$ define $h(x)=1$ for rational $x$ and $h(x)=0$ for irrational $x$. Is this bounded function Riemann integrable?]

  #activity([3.6])[Decide whether the ordinary Riemann integral exists on $[0,1]$ for each of the following. Give a reason.
    (a) $sqrt(x)$.
    (b) $1/x$ for $x>0$, with value 0 at zero.
    (c) The function equal to 1 at the ten points $k/10$ for $k=1,dots,10$ and zero elsewhere.
  ]

  An unbounded integrand falls outside the ordinary definition used here. In Unit 2 we shall see how a separate limiting procedure can sometimes assign a finite *improper integral* to such a function.

  #pagebreak(weak:true)
  #h2[Properties of definite integrals]

  Suppose $f$ and $g$ are integrable on $[a,b]$ and $alpha,beta$ are constants. Use the same cuts and samples for both functions. On each strip the contribution from $alpha f+beta g$ is
  $ (alpha f(xi_i)+beta g(xi_i)) Delta x_i. $
  Distribute the width and group like terms. Linearity of finite sums gives $alpha S_f+beta S_g$. Taking limits proves *linearity of the integral*:
  $ integral_a^b (alpha f(x)+beta g(x)) dif x
    = alpha integral_a^b f(x) dif x + beta integral_a^b g(x) dif x. $

  #example("3.7",title:"Calibrating a flow meter",solution:[
    A constant $c$ contributes $c(b-a)$ since the widths add to $b-a$. The correction acts for all five minutes. The volume in litres is
    $ integral_0^5 (1.2r(t)-0.4) dif t
      = 1.2(15)-0.4(5)=16. $
    Subtracting 0.4 only once would confuse a rate correction with a volume correction.
  ])[A meter reports a flow $r(t)$ in L/min, with $integral_0^5 r(t) dif t=15$ litres. The corrected rate is $1.2r(t)-0.4$ L/min. Find the corrected volume.]

  #activity([3.7])[On $[2,6]$ the integrals of $f$ and $g$ are 7 and $-3$. Find the integral of $2f-3g+5$. Why would you need more information to integrate $x f(x)$ using the same approach?]

  #panel([Check what is constant])[
    A factor independent of the integration variable may come outside the integral. In $integral_0^1 t x dif x$ the factor $t$ is constant with respect to $x$. If the variable of integration changes to $t$, the roles exchange.
  ]

  #pagebreak(weak:true)
  #h3[Splitting a journey and reversing its direction]

  If $a<c<b$, include $c$ among the cuts. The terms to its left form a sum over $[a,c]$ and the remaining terms form one over $[c,b]$. Passing to the limit gives *additivity over intervals*:
  $ integral_a^b f(x) dif x =
    integral_a^c f(x) dif x + integral_c^b f(x) dif x. $

  What should a trip from $a$ to $b$ and straight back contribute to a net change? The two parts should cancel. We extend the notation by defining
  $ integral_a^a f(x) dif x=0, quad
    integral_b^a f(x) dif x = -integral_a^b f(x) dif x. $
  With these conventions the splitting rule works even when $c$ lies outside the interval, provided $f$ is integrable throughout the range involved.

  #example("3.8",title:"An intermediate point beyond the destination",solution:[
    Sketch the points in increasing order, $1,3,5$. Travelling from 1 to 5 and back to 3 gives
    $ integral_1^3 f(x) dif x = 9+(-4)=5. $
    Reversing the whole journey gives $integral_3^1 f(x) dif x=-5$. The value $-4$ already includes the direction from 5 to 3.
  ])[Suppose $integral_1^5 f(x) dif x=9$ and $integral_5^3 f(x) dif x=-4$. Find the integrals from 1 to 3 and from 3 to 1.]

  #activity([3.8])[You know $integral_0^2 f(x) dif x=6$ and $integral_0^5 f(x) dif x=1$. Find $integral_2^5 f(x) dif x$ and $integral_5^2 (f(x)+2) dif x$. Check the sign of the constant contribution.]

  The order of the limits and the sign of the integrand are independent. A positive constant integrated from a larger coordinate to a smaller one gives a negative result.


  #pagebreak(weak:true)
  #h2[Integral inequalities and comparisons]

  Assume throughout this subsection that $a<b$ and all functions being integrated are Riemann integrable. A non-negative function has non-negative Riemann sums, so its integral is non-negative. If $f(x)<=g(x)$ throughout the interval, apply this observation to $g-f$. Linearity gives
  $ integral_a^b f(x) dif x <= integral_a^b g(x) dif x. $

  In particular, if $m<=f(x)<=M$, comparison with two constant heights gives the rectangle bounds
  $ m(b-a) <= integral_a^b f(x) dif x <= M(b-a). $

  #example("3.9",title:"A bound without an integration formula",solution:[
    On $[0,1]$ the denominator rises from 1 to 2, so the height falls from 1 to $1/2$. The integral lies between $1/2$ and 1. At $x=1/2$ the height is $4/5$. Bound each half separately:
    #readings(3,[Interval],[Lower area],[Upper area],
      [$[0,1/2]$],[$1/2 dot 4/5$],[$1/2 dot 1$],
      [$[1/2,1]$],[$1/2 dot 1/2$],[$1/2 dot 4/5$])
    Adding gives $0.65 <= integral_0^1 1/(1+x^2) dif x <= 0.90$. The gap has halved.
  ])[Bound the integral of $1/(1+x^2)$ over $[0,1]$. Improve the bounds by making a single cut at the midpoint.]

  #activity([3.9])[Give bounds on $integral_1^3 sqrt(x) dif x$ using the whole interval. Improve them by splitting at 2. Explain why the lower estimate increases.]

  If the limits are reversed, every integral in a comparison changes sign. Reverse the inequalities as well.

  #pagebreak(weak:true)
  #h3[How large can the net change be?]

  For any real number $u$, we have $-abs(u)<=u<=abs(u)$. Apply this at each point of the graph and integrate. Since $abs(f)$ is integrable whenever $f$ is, we obtain
  $ -integral_a^b abs(f(x)) dif x <= integral_a^b f(x) dif x
    <= integral_a^b abs(f(x)) dif x. $
  A number between $-K$ and $K$ has magnitude at most $K$. Thus
  $ abs(integral_a^b f(x) dif x) <= integral_a^b abs(f(x)) dif x. $
  This is the *triangle inequality for integrals*. For the trolley it says that the distance between the starting and finishing positions cannot exceed the distance travelled.

  #example("3.10",title:"Turning a sensor tolerance into a distance bound",solution:[
    Let $e(t)$ be measured velocity minus true velocity. By linearity the displacement error is the integral of $e$. Since $abs(e(t))<=0.03$,
    $ abs(integral_0^5 e(t) dif t)
      <= integral_0^5 abs(e(t)) dif t <= 5(0.03)=0.15. $
    The true displacement therefore lies between 2.35 and 2.65 metres. Constant error of one sign throughout the experiment could attain either endpoint.
  ])[A velocity sensor reports a displacement of 2.5 m over five seconds. Its velocity error is integrable and never exceeds 0.03 m/s in magnitude. What can you guarantee about the true displacement?]

  #activity([3.10])[Suppose the error bound is 0.01 m/s during the first three seconds and 0.04 m/s during the last two. Find a new bound on the magnitude of the displacement error. Is a zero error still possible?]

  A bound tells us what is guaranteed by the available information. Smaller errors are possible whenever contributions of opposite signs cancel.

  #pagebreak(weak:true)
  #h3[Using symmetry before calculating]

  On an interval $[-a,a]$ with $a>0$, pair each strip on the right with its mirror image on the left. The widths agree. The relative signs of the two heights determine whether the contributions reinforce or cancel.

  #pair("even","odd",[Even heights add],[Odd heights cancel])

  For an *even* function, $f(-x)=f(x)$. For an *odd* function, $f(-x)=-f(x)$. Choosing mirrored sample points and taking limits gives
  $ integral_(-a)^a f(x) dif x =
    cases(2 integral_0^a f(x) dif x & "if " f " is even", 0 & "if " f " is odd"). $

  #example("3.11",title:"Split the formula before integrating",solution:[
    The term $3x$ is odd, so its integral vanishes on this symmetric interval. The remaining term $abs(x)$ is even. Its graph on $[0,2]$ forms a triangle of base 2 and height 2. Doubling its area gives $2(2 dot 2/2)=4$.
  ])[Evaluate $integral_(-2)^2 (abs(x)+3x) dif x$ using the diagrams.]

  #activity([3.11])[Evaluate $integral_(-2)^2 (1+x^2-5x^3) dif x$ using the window area from Section 2. Would the cubic contribution still vanish on $[-1,2]$? Explain without evaluating it.]

  Always check the interval as well as the formula. On $[-1,2]$, the strips from 1 to 2 have no partners on the left.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  A definite integral is a common limit of Riemann sums. You must be able to control the error for every sufficiently fine partition and every admissible selection of samples. Agreement along a single sequence of convenient samples does not establish integrability.

  #panel([Before calculating])[
    - *Check existence.* Continuous functions and bounded functions with finitely many continuous pieces and finite one-sided limits are integrable on a closed finite interval.
    - *Read the limits.* Changing their order negates the integral. Equal limits give zero.
    - *Decide what to measure.* Use $f$ for net accumulation and $abs(f)$ for total magnitude, with the limits in increasing order.
  ]

  *Rules for integrable functions*

  Write $I(f)=integral_a^b f(x) dif x$ for fixed $a<b$. For constants $c$ and $d$,
  $ I(c) &= c(b-a), \
    I(c f+d g) &= c I(f)+d I(g). $
  You may split an interval at any intermediate point and add the two integrals. This is particularly useful where a formula or a sign changes.

  *Ways to check a proposed result*

  If $m<=f(x)<=M$, the integral must lie between $m(b-a)$ and $M(b-a)$. The magnitude of the integral cannot exceed the integral of the magnitude. On a symmetric interval, an odd contribution cancels and an even contribution counts twice its right half.

  *Looking ahead*

  We can already evaluate integrals by geometry, limits and symmetry. But the effort of summing powers grows quickly with the degree. In Section 4 we shall begin to develop a second approach by asking which functions have a given derivative.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 3]

  #prompt([3.1])[Write $lim_(n -> infinity) sum_(i=1)^n (2+(1+(3i)/n)^2) 3/n$ as a definite integral using the displayed sampling positions. Identify the width, endpoints and sampling rule. Why does the limit exist?]

  #prompt([3.2])[For $f(x)=2x$ on $[0,3]$, use the endpoint gap argument of Section 2 to give a sufficient mesh condition for an error below 0.06, regardless of the sample points.]

  #prompt([3.3])[A particle moves with velocity $v(t)=2t-4$ m/s over $[0,5]$. Sketch the graph. Find the displacement and total distance. Where does it finish if it starts at position $-3$ m?]

  #prompt([3.4])[Let $f(x)=2$ for $0<=x<1$ and $f(x)=-1$ for $1<x<=4$. Set $f(1)=100$. Calculate the signed integral and the geometric area. Justify your treatment of the value at 1.]

  #prompt([3.5])[For the rational indicator $h$ of Example 3.6 on $[0,1]$, show that every uniform right sum equals 1. Explain why this observation alone gives the wrong conclusion about integrability.]

  #prompt([3.6])[Suppose $integral_0^3 f(x) dif x=8$, $integral_3^7 f(x) dif x=-2$ and $integral_0^7 g(x) dif x=5$. Evaluate $integral_7^0 (2f(x)-3g(x)+1) dif x$.]

  #prompt([3.7])[A continuous function satisfies $2-x<=f(x)<=2+x$ for $0<=x<=2$. Use geometry to bound its integral. Compare with the bounds obtained from $0<=f(x)<=4$.]

  #prompt([3.8])[The integrals of $f$ and $abs(f)$ over $[a,b]$, with $a<b$, are $-7$ and 13. Find the positive area and the magnitude of the negative area. Could the second integral be 6 instead?]

  #prompt([3.9])[Evaluate $integral_(-3)^3 (2-abs(x)+x^5) dif x$ by symmetry. A student claims the integral of the absolute value of the entire expression must equal the magnitude of your result. Test the claim using the signs near 0 and $-3$.]

  #prompt([3.10])[A continuous function is non-negative on $[0,1]$ and has integral zero. Suppose its value at some interior point is 4. Use continuity to find a contradiction. What changes if continuity is dropped?]
]

