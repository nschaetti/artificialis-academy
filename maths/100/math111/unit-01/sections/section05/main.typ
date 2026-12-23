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
  #h1(new-page:false)[The Fundamental Theorem of~Calculus]
  #h2[Accumulation functions]

  In Section 1 we needed a sum of squares and a limit to find how much water a pump delivered in four minutes. In Section 4 we recovered the same answer by looking for a function with derivative $t^2$. Why should these two calculations agree?

  Imagine stopping the pump at a time of your choosing. For each stopping time $x$ you could repeat the rectangle calculation. Collect all the answers into a single function:
  $ A(x)=integral_0^x t^2 dif t. $
  The letter $t$ labels instants during the run. The letter $x$ tells you where to stop. Once you choose $x$, the integral gives a number. As you vary $x$, these numbers trace a graph.

  #example("5.1",title:"Moving the stopping time",solution:[
    At zero the interval has no length, so $A(0)=0$. From Section 1, $A(4)=64/3$ litres. Splitting the interval at 3 gives
    $ A(4)=A(3)+integral_3^4 t^2 dif t. $
    Thus $A(4)-A(3)$ is the delivery during the fourth minute. The rate there lies between 9 and 16 L/min, so the delivery lies between 9 and 16 litres.
  ])[Interpret $A(0)$, $A(4)$ and $A(4)-A(3)$. Bound the last quantity without evaluating a new integral.]

  #activity([5.1])[A second meter starts counting at minute 1. Write its reading $B(x)$ as an integral and express it in terms of $A$. Find $B(1)$. How do the two meters compare on the interval from minute 2 to minute 4?]

  For a general integrable function $f$ we call $A(x)=integral_a^x f(t) dif t$ an *accumulation function* with base point $a$. It records signed change since $a$. If the initial amount is $Q_0$, the amount at $x$ is $Q_0+A(x)$.

  #pagebreak(weak:true)
  #h3[Reading an accumulation graph]

  A tank now has a reversible pump. Its net flow is $f(t)=2-t$ litres per minute. A negative value means that water leaves the tank. Assume that the tank contains enough water for the entire five-minute experiment.

  #pair("flow","amount",[Positive and negative contributions],[Running total since time zero])

  #example("5.2",title:"Two different zeros",solution:[
    Up to minute 2 the flow is positive. The first triangle contributes $2 dot 2/2=2$ litres. From minute 2 onwards the flow is negative, so the accumulated change falls. At minute 4 a second triangle has removed exactly 2 litres. At minute 5 the total removed is $3 dot 3/2=4.5$ litres. Thus
    $ A(2)=2, quad A(4)=0, quad A(5)=-2.5. $
    The zero of $f$ marks the reversal of flow. The later zero of $A$ marks the return to the original water level.
  ])[When is the accumulated change greatest? When does the tank first return to its starting level after filling begins?]

  #activity([5.2])[Use trapezia or triangles on the left graph to find $A(1)$ and $A(3)$. At which of those times is the tank filling? If it starts with 8 litres, how much does it contain at minute 5?]

  Compare the graphs again. At minute 2 the right graph has a horizontal tangent. At minute 4 it crosses the axis with a negative slope. The height on the left appears to predict the slope on the right. We shall now investigate that observation.

  #pagebreak(weak:true)
  #h2[Differentiating accumulation functions]

  To investigate the slope of $A$ at $x$, move the stopping point from $x$ to $x+h$. Most of the accumulated quantity appears in both readings. Additivity removes the common part:
  $ A(x+h)-A(x)=integral_x^(x+h) f(t) dif t. $
  For $h!=0$, divide by the change in the stopping point:
  $ (A(x+h)-A(x))/h = 1/h integral_x^(x+h) f(t) dif t. $
  The left side is a difference quotient from MATH110. For $h>0$, the right side is the height of a rectangle of width $h$ with the same signed area as the new strip. It represents the average rate over that strip.

  #example("5.3",title:"A slope obtained from a trapezium",solution:[
    At minute 1 the rate is 1 L/min. At minute 1.2 it is 0.8 L/min. The extra delivery is the area of a trapezium:
    $ A(1.2)-A(1)=0.2 (1+0.8)/2=0.18. $
    The secant slope is $0.18/0.2=0.9$ L/min. From minute 1 to minute 1.02 the mean of the end heights is $(1+0.98)/2=0.99$ L/min. Both estimates are close to the rate of 1 L/min at the starting instant.
  ])[For the reversible pump, estimate the slope of $A$ at 1 using $h=0.2$ and $h=0.02$.]

  #activity([5.3])[Use $h=-0.2$ and $h=-0.02$ instead. Compute the signed change in $A$ and divide by $h$ in each case. From which side do the new slopes approach 1?]

  The trapezium calculation is exact for a straight line. For a curved graph we can still bound the quotient using two rectangles.

  #pagebreak(weak:true)
  #h3[Controlling the average from both sides]

  Consider the window height $f(t)=1+t^2$ near $x=1$. Each shaded strip lies between a shorter rectangle and a taller one. The dashed tops mark the smallest and largest heights on that strip.

  #pair("before","after",[$h=-0.5$],[$h=0.5$])

  #example("5.4",title:"A negative step still gives an average",solution:[
    For $h=0.5$ the heights on $[1,1.5]$ lie between 2 and 3.25. Divide the area bounds by 0.5 to obtain the same bounds on the quotient. For $h=-0.5$ reverse both the limits and the sign of the denominator:
    $ 1/(-0.5) integral_1^0.5 f(t) dif t
      = 1/0.5 integral_0.5^1 f(t) dif t. $
    The heights now lie between 1.25 and 2, so the quotient does too.
  ])[Bound the two difference quotients at $x=1$ using the diagrams.]

  #activity([5.4])[Shrink both steps to magnitude 0.1. Calculate the new bounds on each side. How far from 2 could either quotient be according to these bounds?]

  For a general curve the greatest height may occur inside the strip. Continuity at $x$ gives us another way to control *all* the heights. However small a band we draw around $f(x)$, a sufficiently short strip next to $x$ stays inside that band.

  #pagebreak(weak:true)
  #h2[The Fundamental Theorem — Differentiation of integrals]

  #panel([Fundamental Theorem of Calculus, Part 1])[
    Let $f$ be continuous on $[a,b]$, with $a<b$. Define
    $ A(x)=integral_a^x f(t) dif t quad (a<=x<=b). $
    Then $A$ is continuous on $[a,b]$ and differentiable on $(a,b)$, with $A'(x)=f(x)$. At the endpoints the corresponding one-sided derivatives are $f(a)$ and $f(b)$.
  ]

  #h3[Proof]

  Continuity on a closed bounded interval ensures that $f$ is integrable and bounded. Choose $K>=0$ with $abs(f(t))<=K$. For any $x,y$ in the interval, the integral inequality from Section 3 gives
  $ abs(A(y)-A(x))=abs(integral_x^y f(t) dif t)<=K abs(y-x). $
  When $y<x$ we first reverse the limits inside the absolute value. The bound tends to zero as $y$ tends to $x$, proving continuity of $A$.

  Fix an interior point $x$ and choose any $epsilon>0$. By continuity at $x$ there is a $delta>0$ such that
  $ abs(f(t)-f(x))<epsilon/2 quad "whenever" quad abs(t-x)<delta $
  for $t$ in the interval. Take $0<abs(h)<delta$ with $x+h$ still in the interval. Put $u=min(x,x+h)$ and $v=max(x,x+h)$. Then $v-u=abs(h)$. For either sign of $h$ the difference quotient is the integral from $u$ to $v$ divided by $v-u$.

  The average of the constant height $f(x)$ over this same interval is $f(x)$. Subtract it and bound the error:
  $ abs((A(x+h)-A(x))/h-f(x))
    &= abs(1/(v-u) integral_u^v (f(t)-f(x)) dif t) \
    &<= 1/(v-u) integral_u^v abs(f(t)-f(x)) dif t \
    &<= 1/(v-u) (epsilon/2)(v-u) < epsilon. $

  This proves $A'(x)=f(x)$. At $a$ use positive steps only and at $b$ negative steps only. The same estimate proves both endpoint claims.

  #pagebreak(weak:true)
  #h3[What happens at a jump?]

  The proof used continuity at the point where we wanted the derivative. To see why, return to the pump that switched from 1 to 2 L/min at minute 1 in Example 3.5.

  #pair("jump","corner",[An abrupt change in rate],[A corner in the accumulated delivery])

  #example("5.5",title:"Continuous delivery, changing slope",solution:[
    Before the switch, the amount delivered is $x$ litres. After the switch the first litre has already arrived and the next $x-1$ minutes contribute $2(x-1)$ litres. Thus
    $ A(x)=cases(x & "for " 0<=x<=1, 2x-1 & "for " 1<x<=2). $
    Both expressions approach 1 at the switch. The left derivative is 1 and the right derivative is 2. The delivery is continuous there but has no derivative at 1.
  ])[Find the accumulated delivery and decide whether $A'(1)$ exists.]

  #activity([5.5])[Suppose instead that the rate is 1 everywhere on $[0,2]$ except at $t=1$, where the displayed rate is 10. Use Section 3 to find $A(x)$ and $A'(1)$. Does the derivative recover the displayed value?]

  The continuity estimate in the proof used only boundedness and integrability. The derivative step needed control of the heights near the chosen point. An isolated change in a reading can leave the entire accumulation function unchanged.

  #pagebreak(weak:true)
  #h3[When the upper limit is itself a function]

  Consider $H(x)=integral_0^(x^2) cos t dif t$. If $x$ changes, the endpoint moves from $x^2$ to $(x+h)^2$. At $x=3$, for instance, the endpoint moves about six times as fast as $x$. That speed must enter the derivative.

  Write $A(u)=integral_0^u cos t dif t$. Part 1 gives $A'(u)=cos u$. Since $H(x)=A(x^2)$, the chain rule gives $H'(x)=2x cos(x^2)$.

  #example("5.6",title:"An integral we can differentiate directly",solution:[
    Put $A(u)=integral_0^u e^(-t^2) dif t$. The integrand is continuous on the real line. Part 1 gives $A'(u)=e^(-u^2)$. The upper limit is $u=3x+1$, whose derivative is 3. Hence
    $ H'(x)=3 e^(-(3x+1)^2). $
    At $x=-1/3$ the endpoint is zero. The integral itself vanishes there, while its derivative is 3.
  ])[Differentiate $H(x)=integral_0^(3x+1) e^(-t^2) dif t$ without first finding a formula for $H$.]

  #activity([5.6])[Find the derivative of $J(x)=integral_1^(x^3) sqrt(1+t^2) dif t$. Evaluate $J(1)$ and $J'(1)$. Explain the factor multiplying the height at the endpoint.]

  #panel([A moving upper limit])[
    If $f$ is continuous on an interval containing the fixed base point and all endpoint values, and $g$ is differentiable, then
    $ dif/(dif x) integral_a^(g(x)) f(t) dif t = f(g(x))g'(x). $
    Evaluate the height at the moving endpoint and multiply by the endpoint's rate of change.
  ]

  #pagebreak(weak:true)
  #h3[When both ends move]

  Imagine measuring the water delivered during the most recent two minutes. As the clock advances, a little water enters the time window at its right end and a little leaves the record at its left end.

  Choose a fixed point $c$ and put $A(u)=integral_c^u f(t) dif t$. By additivity and reversal of limits,
  $ integral_(p(x))^(q(x)) f(t) dif t=A(q(x))-A(p(x)). $
  If $f$ is continuous on a common interval containing all these points and $p,q$ are differentiable, the chain rule gives
  $ dif/(dif x) integral_(p(x))^(q(x)) f(t) dif t
    = f(q(x))q'(x)-f(p(x))p'(x). $
  A fixed endpoint contributes zero. The formula remains valid when the endpoints cross because the integral changes orientation.

  #example("5.7",title:"A two-minute record",solution:[
    At the upper end the flow is $x^2$. At the lower end it is $(x-2)^2$. Both endpoints advance at one minute per minute. Therefore
    $ W'(x)=x^2-(x-2)^2=4x-4. $
    At minute 3 the record is growing at 8 L/min. Water is entering the tank at 9 L/min, but the record is also losing the contribution from minute 1 at 1 L/min.
  ])[For the original pump let $W(x)=integral_(x-2)^x t^2 dif t$ for $2<=x<=4$. How quickly is the recorded volume changing at minute 3?]

  #activity([5.7])[Differentiate $K(x)=integral_x^(x^2) (1+t^2) dif t$. At $x=1$ the limits agree. Find $K(1)$ and $K'(1)$ and explain why the two answers differ.]

  These rules assume that the changing variable appears only in the limits. In $integral_0^x x t dif t$, for instance, the factor $x$ also occurs inside. You can first write the expression as $x integral_0^x t dif t$ and then use the product rule.


  #pagebreak(weak:true)
  #h2[The Fundamental Theorem — Evaluation of integrals]

  We can now answer the question that opened this section. The rectangle construction produces a particular antiderivative. Section 4 tells us how it is related to any other antiderivative we might find.

  #panel([Fundamental Theorem of Calculus, Part 2])[
    Suppose $f$ is continuous on $[a,b]$, with $a<b$. If $F$ is continuous on $[a,b]$ and $F'(x)=f(x)$ for $a<x<b$, then
    $ integral_a^b f(x) dif x=F(b)-F(a). $
  ]

  #h3[Proof]

  Define $A(x)=integral_a^x f(t) dif t$. Part 1 gives $A'=f$ in the interior. Thus $F-A$ has derivative zero there. Both functions are continuous on the closed interval, so the Mean Value Theorem shows that $F-A$ is constant throughout $[a,b]$.

  At $x=a$ the accumulated change is zero. The constant is therefore $F(a)-A(a)=F(a)$. Rearranging gives
  $ A(x)=F(x)-F(a). $
  Substitute $x=b$ to obtain the claimed evaluation formula.

  #example("5.8",title:"The pump calculation in one line",solution:[
    Since $(t^3/3)'=t^2$, Part 2 gives
    $ integral_0^4 t^2 dif t=4^3/3-0^3/3=64/3. $
    Choosing $F(t)=t^3/3+7$ gives $(64/3+7)-(0+7)$, the same delivery in litres. The constant cancels because the same primitive is evaluated at both ends.
  ])[Recover the answer from Example 1.11. What if the chosen primitive starts at 7 instead of zero?]

  #activity([5.8])[Find the delivery during the fourth minute. Compare it with the bounds in Example 5.1. What error would you make by evaluating the primitive only at the upper limit?]

  #pagebreak(weak:true)
  #h3[Reading the evaluation bar]

  The notation $[F(x)]_a^b$ abbreviates $F(b)-F(a)$. First find one primitive. Then substitute the upper endpoint into the whole primitive and subtract the whole expression obtained at the lower endpoint.

  #example("5.9",title:"Keeping the lower endpoint together",solution:[
    One primitive is $F(x)=x^3-2x^2+x$. Differentiation gives $3x^2-4x+1$ as required. Evaluate:
    $ integral_(-1)^2 (3x^2-4x+1) dif x
      &= [x^3-2x^2+x]_(-1)^2 \
      &= (8-8+2)-(-1-2-1) \
      &= 2-(-4)=6. $
    The parentheses around the lower value protect all three signs.
  ])[Evaluate the definite integral of $3x^2-4x+1$ from $-1$ to 2.]

  #activity([5.9])[Evaluate $integral_1^3 (2x-5) dif x$. Check the sign using the two triangles separated by the zero of the integrand. Then reverse the limits.]

  #h3[Check the whole interval first]

  Consider the tempting calculation $[ln abs(x)]_(-1)^1=0$. Both endpoint values exist. However, $1/x$ is undefined at zero and unbounded near it. The two endpoint values belong to different intervals of the logarithmic primitive. Part 2 does not apply across the gap.

  In contrast, $1/x$ is continuous throughout $[-2,-1]$. On that interval,
  $ integral_(-2)^(-1) 1/x dif x = ln 1-ln 2=-ln 2. $
  The sign agrees with the fact that the whole graph lies below the axis. Unit 2 will examine integrals involving singularities.

  #pagebreak(weak:true)
  #h2[Applying the Fundamental Theorem]

  In Example 3.9 we trapped an integral between 0.65 and 0.90 without knowing a primitive. A bound of this kind is valuable even after we learn an exact method. It can expose an incorrect sign, a missing factor or a calculator set to degrees.

  #example("5.10",title:"Returning to a bounded integral",solution:[
    The integrand is continuous on $[0,1]$. From Section 4, the derivative of $arctan x$ is $1/(1+x^2)$. Hence
    $ integral_0^1 1/(1+x^2) dif x
       = [arctan x]_0^1 = pi/4-0 = pi/4. $
    The value is approximately 0.7854, within our earlier bounds. A calculator returning 45 has expressed the angle in degrees. The derivative formula we used assumes radians.
  ])[Evaluate the integral from Example 3.9 and compare it with the earlier estimates.]

  #activity([5.10])[Evaluate $integral_0^(pi/2) (2+cos x) dif x$. First use $0<=cos x<=1$ to bound the answer. Then check your exact value against those bounds.]

  #h3[Which part of the theorem do you need?]

  Compare two tasks involving the same curve:
  $ dif/(dif x) integral_0^x 1/(1+t^2) dif t
    quad "and" quad integral_0^1 1/(1+t^2) dif t. $
  Part 1 answers the first question immediately. The slope is $1/(1+x^2)$. Part 2 answers the second using a primitive. Its result is the fixed number $pi/4$.

  If you were asked for the derivative of the second expression with respect to $x$, the answer would be zero. Neither endpoint nor the integrand depends on $x$.

  #pagebreak(weak:true)
  #h3[From rates to physical quantities]

  The reversible pump is connected to a tank initially holding 8 litres. The rate model is still $r(t)=2-t$ L/min. A technician wants to know both the change in storage and the total volume that passed through the pump. These questions require different integrands.

  #example("5.11",title:"One meter for storage, another for throughput",solution:[
    Use $F(t)=2t-t^2/2$, measured in litres. The net change is
    $ integral_0^5 (2-t) dif t=[2t-t^2/2]_0^5=-2.5. $
    The final volume is $8-2.5=5.5$ litres. For throughput the sign changes at $t=2$, so
    $ integral_0^5 abs(2-t) dif t
      &= (F(2)-F(0))-(F(5)-F(2)) \
      &= (2-0)-(-2.5-2)=6.5. $
    The pump moved 2 litres inwards and 4.5 litres outwards. Both values agree with the triangles in Example 5.2.
  ])[Find the final volume in the tank and the total throughput after five minutes.]

  #activity([5.11])[An electric storage device receives signed power $P(t)=6-3t$ kilowatts for four hours, with $t$ in hours. Positive power charges the device. Ignore losses and assume sufficient capacity. Find the net change in stored energy, the greatest increase above the starting level and the total energy transferred in either direction. Include units.]

  #panel([A final check on the units])[
    A derivative divides units by those of the independent variable. Integration restores the factor supplied by each strip width. A flow measured in litres per minute must be integrated against time in minutes, or converted before using another time unit.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  The two parts of the Fundamental Theorem connect the rectangle sums of Sections 1–3 with the antiderivatives of Section 4.

  #panel([Part 1 — Differentiate an accumulation])[
    For a continuous integrand and a fixed base point,
    $ dif/(dif x) integral_a^x f(t) dif t=f(x). $
    The key step is to recognise the difference quotient as the average of the integrand over a short interval. Continuity forces that average towards the height at the chosen point.
  ]

  #panel([Part 2 — Evaluate a definite integral])[
    If $f$ is continuous on $[a,b]$ and $F$ is a primitive there, then
    $ integral_a^b f(x) dif x=F(b)-F(a). $
    The accumulation function and $F$ have the same derivative. Their constant difference is determined at $a$.
  ]

  *When a limit moves*, evaluate the integrand at that endpoint and multiply by the derivative of the endpoint. Subtract the contribution from the lower limit. Check whether the independent variable also appears in the integrand.

  *Before evaluating*, check continuity across the interval. Verify the primitive by differentiation and keep the lower endpoint in parentheses. Compare the result with a sign, a bound or an estimate from a graph.

  *When interpreting a rate*, keep the initial amount separate from the net change. Integrate the magnitude of the rate if all movement counts positively.

  In Section 6 we shall use the chain rule in reverse. The factor $g'(x)$ that appeared with a moving limit will help us recognise primitives of expressions such as $2x cos(x^2)$.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 5]

  #prompt([5.1])[Let $A(x)=integral_0^x (3-t) dif t$ for $0<=x<=7$. Use geometry to find $A(0)$, $A(3)$, $A(6)$ and $A(7)$. Where is $A$ greatest? Verify by finding a formula for $A(x)$.]

  #prompt([5.2])[Let $B(x)=integral_2^x sqrt(1+t^2) dif t$. Find $B(2)$, $B'(2)$ and the equation of the tangent to the graph at 2. Estimate $B(2.01)$ using your tangent.]

  #prompt([5.3])[For $A(x)=integral_0^x t^2 dif t$, bound the difference quotient at $x=2$ for $0<abs(h)<0.1$. Give a bound on its error in terms of $abs(h)$ that tends to zero. Use the strip heights, without evaluating the integral.]

  #prompt([5.4])[A function $f$ takes the value $-1$ for $t<0$ and 2 for $t>=0$. On $[-1,1]$ sketch $A(x)=integral_(-1)^x f(t) dif t$. Is $A$ continuous at zero? Is it differentiable there?]

  #prompt([5.5])[Differentiate (a) $integral_1^(2x+1) e^(-t^2) dif t$, (b) $integral_(x^2)^3 cos t dif t$ and (c) $integral_(sin x)^x (1+t^2) dif t$.]

  #prompt([5.6])[Evaluate (a) $integral_(-2)^1 (3x^2-2x+1) dif x$, (b) $integral_1^4 1/x dif x$ and (c) $integral_0^pi sin x dif x$. Give a sign check for each.]

  #prompt([5.7])[A student claims $integral_(-1)^1 1/x^2 dif x=[-1/x]_(-1)^1=-2$. Identify a warning sign in the answer and the precise flaw in the argument.]

  #prompt([5.8])[A pipe supplies water at $r(t)=3t^2+2$ L/min. At minute 1 the tank holds 20 L. Find the volume at minute 3, assuming no losses. Compare the result with the volume delivered from minute 0 to minute 3.]

  #prompt([5.9])[A particle has velocity $v(t)=t^2-4$ m/s over $[0,3]$. Find its displacement and distance travelled. If it starts at position 7 m, where does it turn?]

  #prompt([5.10])[Suppose $f$ is continuous on the real line and $integral_1^x f(t) dif t=x^3-3x+2$ for every $x$. Recover $f$. Why would the same question with $x^3-3x+5$ on the right have no solution?]
]

