#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": approach, normals, directions

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Tangent Lines and Instantaneous Change]
  #h2[Secant and tangent lines]

  Draw the curve $y=x^2$ and mark $P=(1,1)$. Place a ruler through $P$. You can turn it to give almost any slope. Which direction best describes the curve as it passes through $P$?

  Fix one end of the ruler at $P$. Make its edge pass through a second point $Q$ on the curve. The resulting line is a *secant*. Its slope is the change in height divided by the change in horizontal position. Call the signed horizontal change $h$, so the input at $Q$ is $1+h$.

  #approach

  The blue point stays fixed. In the first two panels the orange point moves along the parabola. The last panel shows the limiting direction of the lines as the two points come together.

  #example("1.1",title:"Two positions of the ruler",solution:[
    With $h=1$, we have $Q=(2,4)$ and the slope is $(4-1)/(2-1)=3$. With $h=0.5$, the point is $(1.5,2.25)$ and the slope is $(2.25-1)/0.5=2.5$. In both cases the line rises as we move to the right.
  ])[Calculate the slopes in the first two panels.]

  #activity([1.1])[Move $Q$ to the other side of $P$. Find its coordinates and the secant slope for $h=-0.5$ and $h=-0.1$. Why is each slope positive even though the change in height is negative?]

  #pagebreak(weak:true)
  #h3[What makes a line tangent?]

  For the same parabola, one calculation covers every possible choice of the second point. Whenever $h != 0$, the slope is
  $ ((1+h)^2-1)/h=(2h+h^2)/h=2+h. $
  Positive increments give slopes above 2. Negative increments give slopes below 2. The error in either case is $abs(h)$, so the slopes approach 2 from both sides.

  #definition("Tangent with finite slope")[
    Fix a point $P$ on a curve $y=f(x)$. If the slopes of the secants through $P$ and a second point $Q$ approach the same finite number $m$ as the input at $Q$ approaches the input at $P$ from either side, the *tangent line* at $P$ is the line through $P$ with slope $m$.
  ]

  In elementary geometry a tangent to a circle meets it at just one point. For a general curve, counting intersections can give the wrong answer. The behaviour near the chosen point determines the tangent.

  #example("1.2",title:"A tangent that crosses the curve",solution:[
    The second point is $(h,h^3)$. The secant slope is $h^3/h=h^2$ for $h != 0$. As $h -> 0$ the slope approaches zero. The tangent through the origin is therefore the horizontal line $y=0$.

    For $x<0$, $x^3$ is negative. For $x>0$ it is positive. Thus the curve passes from below its tangent to above it at the point of tangency.
  ])[Find the tangent to $y=x^3$ at the origin. Does the curve stay on one side of this line?]

  #activity([1.2])[For $f(x)=x^3-x^2$, find the secant slope from the origin to $(h,f(h))$. Find its limit. At what other input does the resulting tangent meet the curve?]

  #pagebreak(weak:true)
  #h2[The difference quotient]

  We can record the construction without choosing a particular curve. Fix the input $a$. The starting point is $P=(a,f(a))$. Moving the input by $h$ takes us to $Q=(a+h,f(a+h))$. Subtract the coordinates in the same order.

  #align(center,table(columns:3,align:center,stroke:none,inset:6pt,
    fill:(x,y)=>if y==0 {rgb("#E4EFF9")},
    [*Quantity*],[*Input*],[*Output*],
    [Starting value],[$a$],[$f(a)$],
    [New value],[$a+h$],[$f(a+h)$],
    [Change],[$h$],[$f(a+h)-f(a)$]))

  #definition("Difference quotient")[
    For $a$ and $a+h$ in the domain of $f$ and $h != 0$, the difference quotient at $a$ with increment $h$ is
    $ D(h)=(f(a+h)-f(a))/h. $
    With $a$ fixed, $D$ is a function of the increment. It measures the average change in output per unit change in input.
  ]

  The expression $f(a+h)$ means that we evaluate the rule at the new input. In general it differs from both $f(a)+h$ and $f(a)+f(h)$. Replacing every occurrence of the input by a bracketed expression helps prevent mistakes.

  #example("1.3",title:"Keeping the subtraction intact",solution:[
    First $f(2)=4-6+5=3$. Then
    $ f(2+h)&=(2+h)^2-3(2+h)+5 \
      &=3+h+h^2. $
    Subtracting the entire initial value gives $h+h^2$. For $h != 0$ the quotient is $(h+h^2)/h=1+h$.
  ])[Construct and simplify the difference quotient of $f(x)=x^2-3x+5$ at $a=2$.]

  #activity([1.3])[For $g(x)=5-2x^2$ and $a=-1$, find $g(a)$, $g(a+h)$ and the quotient. Check your answer at $h=0.5$ using the two points directly.]

  #pagebreak(weak:true)
  #h3[Keeping track of the domain]

  At $h=0$ the two points coincide. The numerator and denominator are both zero. A single point determines no slope, and $0/0$ gives no value for the quotient. The approach to zero is precisely where the work on limits in Unit 1 becomes useful.

  #example("1.4",title:"Two excluded increments",solution:[
    The second input is $2+h$. It cannot be zero, so $h != -2$. To have distinct points we also need $h != 0$. With these restrictions,
    $ D(h)&=(1/(2+h)-1/2)/h \
      &=(2-(2+h))/(2(2+h)h) \
      &=(-h)/(2(2+h)h)=-1/(2(2+h)). $
    The simplified expression approaches $-1/4$ as $h -> 0$. The sign agrees with the graph, which falls as positive inputs increase.
  ])[For $f(x)=1/x$, construct the difference quotient at 2. Which increments are excluded, and why? Find the limiting slope.]

  Cancelling $h$ is legitimate because the points are distinct throughout the calculation. The final expression is defined at zero and supplies a continuous extension of the quotient there. Evaluating that extension gives the limiting slope.

  #activity([1.4])[For $f(x)=sqrt(x)$ at $a=4$, write the allowable increments as a set. Multiply the numerator and denominator of the difference quotient by $sqrt(4+h)+2$. Simplify, then find the limiting slope.]

  #panel([A check before taking a limit])[
    Ask which restrictions come from the function itself and which come from dividing by the increment. For the reciprocal, $h=-2$ is too far from zero to affect this limit. The restriction $h != 0$ matters at every scale.
  ]

  #pagebreak(weak:true)
  #h2[Defining the derivative at a point]

  The last four examples share a common structure. We fix an input, form a difference quotient and examine what happens as the increment approaches zero. We now give the result a name.

  #definition("Derivative at an interior point")[
    Let $f$ be defined on an open interval containing $a$. The *derivative of $f$ at $a$* is
    $ f'(a)=lim_(h -> 0) (f(a+h)-f(a))/h, $
    provided this limit exists as a finite real number. In that case we say that $f$ is *differentiable at* $a$.
  ]

  Read $f'(a)$ as “f prime at a”. It is a number. Geometrically it is the tangent slope at $(a,f(a))$. In an application it is the instantaneous rate of change of the output with respect to the input.

  #h3[Two ways of following the moving point]

  Name the moving input $x$ instead of $a+h$. Then $h=x-a$. As $x$ approaches $a$ through inputs different from $a$, the increment approaches zero through non-zero values. Thus
  $ f'(a)=lim_(x -> a) (f(x)-f(a))/(x-a). $
  Both formulas describe the very same secants. In one, the moving quantity is the increment. In the other, it is the second input itself.

  #example("1.5",title:"Choosing the convenient form",solution:[
    Since $f(2)=8$, use the difference of cubes. For $x != 2$,
    $ (x^3-8)/(x-2)=((x-2)(x^2+2x+4))/(x-2)=x^2+2x+4. $
    Taking the limit as $x -> 2$ gives $f'(2)=4+4+4=12$.
  ])[For $f(x)=x^3$, calculate $f'(2)$ using the moving input $x$.]

  #activity([1.5])[Repeat Example 1.5 with the increment $h$. Expand $(2+h)^3$, simplify the quotient and compare your answer with 12.]

  #pagebreak(weak:true)
  #h3[Reading the sign and the units]

  If the input is measured in seconds and the output in metres, the difference quotient has units of metres per second. The limiting rate has the same units. A negative sign tells us that position decreases as time advances locally. Speed is the magnitude of velocity.

  #example("1.6",title:"A trolley moving towards the origin",solution:[
    At $t=2$ the position is $s(2)=9-12+4=1$ metre. At the second time,
    $ s(2+h)=9-6(2+h)+(2+h)^2=1-2h+h^2. $
    The average velocity in metres per second is
    $ (s(2+h)-s(2))/h=(-2h+h^2)/h=-2+h $
    for $h != 0$. Its limit is $s'(2)=-2$ m/s. The trolley is one metre to the right of the origin and moving left at a speed of 2 m/s.
  ])[A trolley has position $s(t)=9-6t+t^2$ metres, with time in seconds and positive direction to the right. Find its position, velocity and speed at two seconds.]

  #activity([1.6])[For the same trolley, use the definition at $t=3$. Find its position and velocity there. Compare $s(2.9)$ and $s(3.1)$ with $s(3)$. Does zero instantaneous velocity imply that the trolley stays still for an interval?]

  #h3[Rates with other inputs]

  A derivative can describe change with respect to a length, a volume or another continuously varying quantity. For a square with side length $r$ centimetres, the area is $A(r)=r^2$ square centimetres. At $r=5$ the quotient is
  $ ((5+h)^2-25)/h=10+h quad (h != 0). $
  Hence $A'(5)=10$ square centimetres per centimetre. A small increase of 0.01 cm in side length gives an estimated increase of $10 times 0.01=0.1$ square centimetres. The exact increase is $5.01^2-25=0.1001$ square centimetres. The extra $0.0001$ comes from the small corner square of side 0.01 cm.

  #pagebreak(weak:true)
  #h2[Tangent and normal equations]

  The tangent passes through $P=(a,f(a))$ with slope $m=f'(a)$. The *normal* is the line through $P$ perpendicular to the tangent.

  #panel([Point-slope equations])[
    For finite $m$, the tangent has equation $y-f(a)=m(x-a)$.

    For finite $m != 0$, the normal has equation $y-f(a)=-1/m (x-a)$.
  ]

  A step $(1,m)$ follows the tangent. A quarter turn changes it to $(-m,1)$. Dividing the new vertical change by the horizontal change gives $1/(-m)$.

  #example("1.7",title:"Two lines through the same point",solution:[
    Section 1.1 gave slope 2 at $P=(1,1)$. Thus
    $ "Tangent" quad y-1 &= 2(x-1), \
      "Normal" quad y-1 &= -1/2 (x-1). $
    Both pass through $P$. The slopes multiply to $-1$, as required.
  ])[Find the tangent and normal to $y=x^2$ at $x=1$.]

  #normals

  #activity([1.7])[Use Example 1.4 to find both lines for $y=1/x$ at $x=2$. Check their intersection and the product of their slopes.]

  #pagebreak(weak:true)
  #h3[Horizontal tangents, vertical tangents and corners]

  What if the tangent slope is zero? The tangent is horizontal, so the perpendicular line is vertical. A vertical line has an equation of the form $x=a$. Trying to compute $-1/0$ cannot supply its equation.

  #directions
  #align(center,text(size:9pt)[The first two curves have a tangent at the origin, drawn in orange. The third has a corner.])

  #example("1.8",title:"Three different outcomes at zero",solution:[
    For $y=x^3$ the quotient is $h^2 -> 0$. The tangent is $y=0$ and the normal is $x=0$.

    For $y=root(3,x)$ the quotient is
    $ root(3,h)/h=1/(root(3,h))^2 quad (h != 0). $
    From either side the slope grows towards $+infinity$. The secants approach the vertical line $x=0$. Its normal is $y=0$. There is no finite derivative at zero.

    For $y=abs(x)$ the quotient is $abs(h)/h$. Its left limit is $-1$ and its right limit is 1. The secants approach two distinct directions, so there is no single tangent or normal at the corner.
  ])[Classify the directions at the origin by calculating the three difference quotients.]

  A vertical tangent and a corner both fail the finite derivative test, for different reasons. Inspect the limiting directions before drawing a normal. In these sketches the curves are continuous at zero in all three cases.

  #activity([1.8])[Translate the first two graphs two units right and one unit up. Write their new formulas. At $(2,1)$ give the tangent and normal equations for each, and state which function has a finite derivative there.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  #panel([From two points to a local rate])[
    + Fix $P=(a,f(a))$ and choose $Q=(a+h,f(a+h))$ with $h != 0$.
    + Divide the output change by the signed input change. Simplify on the allowed domain before taking a limit.
    + If the two-sided limit is finite, it is $f'(a)$. Interpret its sign and units.
    + Use the point and slope for the tangent. For the normal, check for horizontal or vertical directions before using a reciprocal.
  ]

  #h2(numbered:false)[Exercises for Section 1]

  Use the limit definition throughout. Give exact answers unless an estimate is requested.

  #prompt([1.1])[For $f(x)=x^2+1$ at $a=2$, compute secant slopes for $h=-1,-0.1,0.1,1$. Propose a limiting slope and verify it algebraically.]

  #prompt([1.2])[Show that the tangent to $y=x^3-2x$ at the origin crosses the curve. Compare the heights of the curve and the tangent on each side.]

  #prompt([1.3])[Construct the difference quotient for $f(x)=3x^2-4x+7$ at $a=-1$. Find $f'(-1)$ and the equation of the tangent.]

  #prompt([1.4])[For $f(x)=1/(x+1)$ at $a=1$, identify all forbidden increments. Simplify the quotient and find the derivative.]

  #prompt([1.5])[Use the moving input $x$ to evaluate the derivative of $sqrt(x)$ at 9. Then write the quotient in terms of $h$ and check the same limit.]

  #prompt([1.6])[A lift has height $z(t)=20-4t+t^2$ metres for $0<=t<=4$ seconds. Find its average velocity on $[1,3]$ and instantaneous velocity at $t=1$. Explain the difference.]

  #prompt([1.7])[Find the tangent and normal to $y=x^3$ at $(2,8)$. Where else does the tangent meet the curve? Factor the equation of intersection.]

  #prompt([1.8])[Investigate $y=abs(x-1)+2$ at $x=1$ and $y=(x-1)^2+2$ at the same input. Both have a minimum there. Compare the secant slopes and determine any tangent and normal lines.]
]
