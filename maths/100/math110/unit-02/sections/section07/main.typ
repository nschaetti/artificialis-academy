#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": increments

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Higher-Order Derivatives and Differentials]
  #h2[Higher-order derivatives]

  At the start of this unit we asked what the speedometer on a trolley should show after two seconds. For position $s(t)=t^2$ metres, the answer was 4 metres per second. Now imagine watching the display for another tenth of a second. How rapidly is the reading changing?

  The velocity $v(t)=2t$ is itself a function. Its rate over any non-zero time step $h$ within the journey is
  $ (v(t+h)-v(t))/h=(2(t+h)-2t)/h=2. $
  The limit is 2 as well. Differentiating the position twice has given us the acceleration.

  #definition("Second derivative")[
    If $f'$ is defined near $a$ and differentiable at $a$, the *second derivative* of $f$ at $a$ is
    $ f''(a)=lim_(h -> 0) (f'(a+h)-f'(a))/h. $
    For $y=f(x)$ we also write $y''$ or $(dif^2 y)/(dif x^2)$.
  ]

  #example("7.1",title:"A changing rate",solution:[
    First $f'(x)=3x^2-6x$. Differentiating again gives $f''(x)=6x-6$. At 2 the first derivative is zero and the second is 6. The tangent is horizontal there, but the slope is changing.
  ])[Find the first two derivatives of $f(x)=x^3-3x^2+4$ and evaluate them at 2.]

  #activity([7.1])[For $g(x)=x^4-4x^2$, find $g'(0)$ and $g''(0)$. Compare the second derivative with the square of the first derivative. What does the superscript 2 in the Leibniz notation count?]

  #pagebreak(weak:true)
  #h3[Recognising a pattern]

  Differentiate once more to get $f'''$, the third derivative. Beyond this point counting primes becomes awkward. We write $f^((n))$ for the derivative of order $n$, with $f^((0))=f$. Thus $f^((4))(x)$ means four applications of differentiation, while $(f(x))^4$ is a fourth power.

  #align(center,table(columns:5,stroke:none,align:center,inset:5pt,
    fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
    [$f$],[$f'$],[$f''$],[$f'''$],[$f^((4))$],
    [$x^3$],[$3x^2$],[$6x$],[6],[0],
    [$e^(2x)$],[$2e^(2x)$],[$4e^(2x)$],[$8e^(2x)$],[$16e^(2x)$],
    [$sin x$],[$cos x$],[$-sin x$],[$-cos x$],[$sin x$]))

  A polynomial eventually gives zero. Each differentiation of $e^(2x)$ supplies another factor of 2, so its derivative of order $n$ is $2^n e^(2x)$. The sine row returns to its starting point every four steps.

  #example("7.2",title:"Jumping ahead in a cycle",solution:[
    Write $23=4 dot 5+3$. After five complete cycles we are back at sine. Three further steps give $-cos x$. At zero the result is $-1$.
  ])[Find the derivative of order 23 of $sin x$ at zero.]

  #activity([7.2])[List the first four derivatives of $cos(3x)$. Find the derivative of order 10 at zero. Explain why returning to the same trigonometric function need not restore the original amplitude.]

  #panel([Keep the variable until the last step])[
    To find $f''(2)$, differentiate $f'(x)$ before substituting 2. Replacing $f'(x)$ by the single number $f'(2)$ discards all information about nearby slopes.
  ]

  #pagebreak(weak:true)
  #h2[Interpreting higher-order derivatives]

  For the trolley, $v(2)=4$ and $v(2.1)=4.2$ in metres per second. A change of $0.2$ m/s in $0.1$ s is an acceleration of $2$ m/s². Each time we differentiate with respect to time we divide the units by another second.

  #align(center,table(columns:3,align:center,stroke:none,inset:5pt,
    fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
    [Quantity],[Symbol],[Units],
    [Position],[$s$],[m],
    [Velocity],[$s'$],[m/s],
    [Acceleration],[$s''$],[m/s²],
    [Rate of change of acceleration (jerk)],[$s'''$],[m/s³]))

  Does positive acceleration mean that speed is increasing? Velocity carries a direction. A trolley travelling left with a negative velocity can slow down while its velocity increases towards zero.

  #example("7.3",title:"A reversal on the rail",solution:[
    The velocity is $2t-4$ m/s and the acceleration is $2$ m/s². At one second the velocity is $-2$ m/s. At two seconds it is zero. At three seconds it is $2$ m/s. Speed falls from 2 to 0 and then rises to 2, even though the acceleration remains positive.
  ])[A second trolley has position $s(t)=(t-2)^2$ metres. Describe its motion from one to three seconds.]

  #activity([7.3])[For $s(t)=t^3-6t^2+9t$ metres, find the velocity, acceleration and jerk at two seconds, with units. Is the trolley stationary? Does zero acceleration at that instant imply constant velocity nearby?]

  #pagebreak(weak:true)
  #h3[How a graph bends]

  Think of moving a short ruler along a graph, keeping it tangent. If the slope changes from $-4$ to $-2$ to 0, the ruler turns upwards even though the graph is initially descending. The second derivative measures how fast the slope changes per unit of horizontal displacement.

  #example("7.4",title:"Opposite bends at the same height",solution:[
    Both graphs pass through $(0,1)$ with slope zero. For $p$ the slope is $2x$, increasing through zero. For $q$ it is $-2x$, decreasing through zero. The second derivatives are 2 and $-2$. Near the contact point $p$ lies above the common tangent $Y=1$ and $q$ lies below it.
  ])[Compare the graphs of $p(x)=1+x^2$ and $q(x)=1-x^2$ near zero.]

  #activity([7.4])[Sketch $x^3$ and $x^4$ near zero. Compare their first and second derivatives at zero. Which graph crosses its tangent? Use the signs of the second derivatives on either side to explain the difference.]

  #h3[Reading a model through its units]

  If a tank contains $V(t)$ litres after $t$ minutes, $V'$ is the net flow in litres per minute. A positive $V''$ means that the net flow is increasing. The tank may still be losing liquid.

  #panel([A physical interpretation])[
    For $V(t)=100-6t+t^2$ on $0<=t<=3$, we have $V'(1)=-4$ L/min and $V''(1)=2$ L/min². At one minute liquid is leaving faster than it enters, but the loss rate is falling. At three minutes the net flow reaches zero.
  ]

  #pagebreak(weak:true)
  #h2[Differentiability classes]

  Having a tangent at every point does not guarantee that the slope function itself has a tangent at every point. To see where a second derivative can fail, join two parabolas at the origin.

  #example("7.5",title:"A continuous first derivative with a corner",solution:[
    For $x<0$, $f(x)=-x^2$. For $x>0$, $f(x)=x^2$. At zero the difference quotient is $h abs(h)/h=abs(h)$, which tends to zero. Hence $f'(x)=2abs(x)$ everywhere. This function is continuous, but its left and right slopes at zero are $-2$ and 2. Thus $f''(0)$ does not exist.
  ])[How many times can we differentiate $f(x)=x abs(x)$ at the origin?]

  #definition("Continuous differentiability")[
    On an open interval $I$, $f in C^k (I)$ means that $f$ and its derivatives through order $k$ exist and are continuous on $I$. In particular $C^0$ means continuous, $C^1$ requires a continuous first derivative and $C^2$ requires two continuous derivatives. A *smooth* function belongs to $C^infinity$, meaning it has continuous derivatives of every order.
  ]

  The example belongs to $C^1 (RR)$ but not $C^2 (RR)$. Polynomials, sine and the exponential belong to $C^infinity (RR)$. The logarithm is smooth on $(0,infinity)$. Always name the interval when a formula has restrictions.

  #activity([7.5])[Write $abs(x)^3$ in two pieces and differentiate on each side. Use difference quotients at zero to find the first two derivatives there. Does the function belong to $C^2 (RR)$? What happens at order three?]

  #pagebreak(weak:true)
  #h3[Can a derivative be discontinuous?]

  The definition of $f'(0)$ compares $f(h)$ with $f(0)$. Continuity of $f'$ at zero compares $f'(h)$ with $f'(0)$. These limits ask different questions.

  #example("7.6",title:"Small heights and oscillating slopes",solution:[
    At zero the difference quotient is $h sin(1/h)$. Its absolute value is at most $abs(h)$, so $f'(0)=0$. For $x!=0$ the product and chain rules give
    $ f'(x)=2x sin(1/x)-cos(1/x). $
    Take $x_n=1/(2pi n)$ and $z_n=1/((2n+1)pi)$ for positive integers $n$. Both sequences approach zero. At the first inputs the derivative is $-1$, and at the second it is 1. Thus $f'$ has no limit at zero.
  ])[Let $f(0)=0$ and $f(x)=x^2 sin(1/x)$ elsewhere. Is $f$ differentiable at zero? Is $f'$ continuous there?]

  #activity([7.6])[Replace $x^2$ by $x^3$ in Example 7.6, retaining the value zero at the origin. Prove that the new function belongs to $C^1 (RR)$. Test for a second derivative at zero using the same two sequences.]

  #panel([What each extra order buys])[
    A differentiable function is continuous. Applying that result to $f'$ shows that a twice differentiable function has a continuous first derivative. The second derivative itself may still be discontinuous. If all orders exist on an interval, each has a derivative of its own and is therefore continuous.
  ]

  #pagebreak(weak:true)
  #h2[Understanding differentials]

  A square has side 2 cm. If the side increases by 1 cm, the area changes from 4 to 9 cm². The slope of $y=x^2$ at 2 is 4. Why does multiplying this slope by the step give 4 instead of 5?

  #increments

  #definition("Differential at a fixed input")[
    Fix $a$ where $f$ is differentiable. Choose an input increment $dif x=h$. The *differential* of $y=f(x)$ at $a$ maps this increment to the linear change $dif y=f'(a)h$. The actual change is $Delta y=f(a+h)-f(a)$.
  ]

  #example("7.7",title:"Finding the missing area",solution:[
    Expand $(2+h)^2-4=4h+h^2$. The two strips of width $h$ along the original sides contribute $4h$ together. A corner square contributes $h^2$. The differential counts the strips. At $h=1$ the corner accounts for the missing square centimetre.
  ])[Where does the extra area in the opening calculation come from for a positive step $h$?]

  #activity([7.7])[For the same square take $h=-0.1$ cm. Calculate $dif y$, $Delta y$ and $Delta y-dif y$. Does the tangent predict too much or too little loss of area?]

  #pagebreak(weak:true)
  #h3[The differential as a linear function]

  Hold the starting point fixed. If we double $dif x$, we double $dif y$. If we reverse the sign of $dif x$, we reverse the sign of $dif y$. These properties follow from multiplication by the fixed number $f'(a)$. The actual change need not have either property.

  #example("7.8",title:"Opposite steps at a horizontal tangent",solution:[
    At $a=0$ the differential is $h mapsto 0 dot h=0$. The actual changes are $cos h-1$ and $cos(-h)-1$, equal by symmetry. Both are negative for $0<h<pi$. A zero differential can accompany a non-zero change.
  ])[For $y=cos x$ at zero compare the effects of small steps $h$ and $-h$.]

  #activity([7.8])[At $a=1$ write the differential of $f(x)=1/x$ as a function of $h$. Compare its predictions for $h=1/10$ and $h=-1/10$ with the exact changes. Do the exact changes sum to zero?]

  #h3[Connecting two differentials]

  Suppose $u=g(x)$ and $y=f(u)$. At $x=a$ the first differential sends $h$ to $dif u=g'(a)h$. Feed this linear change into the second differential at $u=g(a)$.
  $ dif y=f'(g(a))dif u=f'(g(a))g'(a)h. $
  The factor multiplying $h$ is the chain rule from Section 4. For example, if $u=x^2$ and $y=e^u$, then at $x=1$ the first map sends $h$ to $2h$ and the second sends $2h$ to $2e h$.

  This interpretation also works at $x=0$, where the first map sends every step to zero. There is no division by $dif u$.

  #pagebreak(weak:true)
  #h2[Local linear approximation]

  The tangent predicts a change. Adding back the starting value turns this into a prediction of the new function value.

  #definition("Linearisation at a point")[
    The tangent line to $y=f(x)$ at $a$ has equation
    $ L(x)=f(a)+f'(a)(x-a). $
    For small $h$ we use $f(a+h) approx L(a+h)=f(a)+f'(a)h$.
  ]

  #example("7.9",title:"A square root without a calculator",solution:[
    Choose $a=25$, where $sqrt(a)=5$ and the derivative is $1/(2sqrt(a))=1/10$. The step is $0.2$, so the predicted value is $5+0.02=5.02$. Squaring gives $25.2004$. Since the square root is increasing, the estimate is slightly high.
  ])[Estimate $sqrt(25.2)$ and check which side of the true value your estimate lies on.]

  #activity([7.9])[Linearise $f(x)=1/x$ at 2 and estimate $1/2.04$. Find the signed error, defined as the exact value minus the prediction. Keep fractions until the last step.]

  #h3[What does “small error” mean?]

  Write $R(h)=f(a+h)-f(a)-f'(a)h$. For $h!=0$,
  $ R(h)/h=(f(a+h)-f(a))/h-f'(a) -> 0. $
  This is exactly the definition of differentiability. The error becomes small even compared with the size of the input step. We write $R(h)=o(h)$, read “little o of $h$”. This gives no numerical tolerance for a particular step without further information.

  #pagebreak(weak:true)
  #h3[Sensitivity and measurement uncertainty]

  A circular plate has a measured radius of 10 cm with a possible error of at most 0.05 cm. The area formula squares the radius. How much uncertainty does this introduce in the reported area?

  #example("7.10",title:"Estimate versus guaranteed bound",solution:[
    At $r=10$, $A'(r)=2pi r=20pi$ cm² per centimetre. For $abs(h)<=0.05$ cm, the largest magnitude of the differential is
    $ 20pi dot 0.05=pi quad "square centimetres". $
    The exact change is $20pi h+pi h^2$. It ranges from $-0.9975pi$ to $1.0025pi$ cm² because area increases with positive radius. Thus $pi$ is a useful estimate but slightly too small as a guaranteed upper bound on the absolute error.
  ])[Estimate the area uncertainty using the differential, then check both endpoints of the possible radius interval.]

  #activity([7.10])[A cube has measured side 5 cm with a possible error of at most 0.02 cm. Estimate the volume uncertainty using a differential. Calculate the exact maximum absolute error and compare the two results.]

  #panel([Relative sensitivity])[
    Dividing $dif A=2pi r dif r$ by $A=pi r^2$ gives
    $ (dif A)/A=2 (dif r)/r. $
    A radius uncertainty of 0.5% therefore gives an estimated area uncertainty of 1%. The factor 2 comes from the exponent. For volume proportional to the cube of a length, the corresponding factor is 3.
  ]

  #pagebreak(weak:true)
  #h2[Derivatives and differential equations]

  A reading of 200 at noon tells us the current size of a population. A statement that the population grows at an instantaneous rate of 3% of its current size per hour tells us how its size changes. A model often needs both pieces of information.

  #definition("Differential equation")[
    A *differential equation* relates an unknown function to one or more of its derivatives. Its *order* is the highest derivative present. A solution on an interval has the required derivatives and satisfies the equation at every point of that interval.
  ]

  With $t$ in hours after noon, the growth law is $P'=0.03P$. The extra requirement $P(0)=200$ is an *initial condition*. The coefficient $0.03$ has units of inverse hours, so both sides of the equation have units of individuals per hour.

  #example("7.11",title:"One law, several starting values",solution:[
    For any constant $C$, differentiating $P(t)=C e^(0.03t)$ gives $P'(t)=0.03C e^(0.03t)=0.03P(t)$. At zero we get $P(0)=C$. Both functions obey the law, but only the first has the specified starting value.
  ])[Test $200e^(0.03t)$ and $500e^(0.03t)$ against both requirements.]

  #activity([7.11])[The function $Q(t)=200+6t$ has the same starting value and initial slope as the first solution above. Does it satisfy the growth equation throughout the first hour? Explain what kind of approximation it gives.]

  #panel([Checking a proposed solution])[
    Find the required derivatives. Substitute them and the proposed function into the equation. Check equality throughout the stated interval, then verify the initial conditions separately.
  ]

  #pagebreak(weak:true)
  #h3[Returning to the trolley]

  Suppose we know the acceleration from an instrument, but have lost the position record. The trolley starts at the origin at rest and accelerates at 2 m/s². In metres and seconds the model reads
  $ s''(t)=2, quad s(0)=0, quad s'(0)=0. $
  This is a second-order equation. A position shift does not change velocity, and adding a constant velocity does not change acceleration. The two initial readings help us distinguish the possible journeys.

  #example("7.12",title:"Which journey fits the record?",solution:[
    For $s(t)=t^2+b t+c$, differentiation gives $s'(t)=2t+b$ and $s''(t)=2$. Every member of this family fits the accelerometer reading. The position at zero is $c$ and the initial velocity is $b$. Both must vanish, leaving $s(t)=t^2$. At two seconds we recover the original speedometer reading of 4 m/s.
  ])[Test the family $s(t)=t^2+b t+c$ against the model.]

  #activity([7.12])[A different trolley satisfies $s''=-4s$ with time in seconds and position in metres. Test $s(t)=3cos(2t)$ and $s(t)=3sin(2t)$. Which starts 3 m from the origin at rest? What units must the coefficient 4 carry?]

  #h3[Looking ahead]

  The same derivative lets us read a rate from a formula, build a local prediction and check a proposed law of motion. In Unit 3 we will ask what signs of derivatives tell us about behaviour across an entire interval. Unit 4 will use further derivatives to improve local approximations. Systematic methods for solving differential equations are developed in MATH210.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 7]

  #panel([From rates to predictions])[
    - Each differentiation measures how the preceding quantity changes. Track its units and check that the derivative exists.
    - Membership of $C^k$ requires continuity through order $k$.
    - For $dif x=h$, the linear change is $dif y=f'(a)h$. The true change differs by an error $R(h)$ with $R(h)/h -> 0$.
    - A proposed solution must satisfy its differential equation throughout the interval and meet any extra conditions.
  ]

  #h2(numbered:false)[Exercises for Section 7]

  #prompt([7.1])[Find the first three derivatives of $f(x)=x^2 e^x$. Evaluate the third derivative at zero.]

  #prompt([7.2])[Give a formula for the derivative of order $n$ of $e^(-3x)$. Find the derivative of order 17 of $sin(2x)$ at zero.]

  #prompt([7.3])[A particle has position $s(t)=t^3-3t^2$ metres. Find its velocity and acceleration at $t=1.5$ seconds. Is its speed increasing?]

  #prompt([7.4])[Let $f(x)=0$ for $x<=0$ and $f(x)=x^2$ for $x>0$. Determine whether $f$ belongs to $C^1 (RR)$ or $C^2 (RR)$. Justify the answer at zero.]

  #prompt([7.5])[For $y=x^3$ at $x=2$, find $dif y$, $Delta y$ and their difference for step $h$. Verify the first-order error limit.]

  #prompt([7.6])[Linearise $ln x$ at 1. Estimate $ln(1.03)$ and $ln(0.97)$. Why do the exact values fail to cancel?]

  #prompt([7.7])[For $f(x)=abs(x)^(3/2)$ find the tangent at zero. Does the approximation error divided by $h^2$ stay bounded near zero?]

  #prompt([7.8])[A sphere has radius $6 plus.minus 0.03$ cm. Use $V=4pi r^3/3$ to estimate the absolute and percentage volume uncertainties.]

  #prompt([7.9])[Verify $T(t)=18+62e^(-0.2t)$ against $T'=-0.2(T-18)$ and $T(0)=80$. What value does $T$ approach?]

  #prompt([7.10])[For $y=A cos(3t)+B sin(3t)$, verify $y''+9y=0$. Choose $A,B$ so that $y(0)=2$ and $y'(0)=-6$.]
]
