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
  #h1(new-page:false)[Elementary Consequences of Integration]
  #h2[Geometric area]

  A machine cuts a sheet along the curve $y=x^2-1$ from $x=-2$ to $x=2$. A second cut follows the horizontal axis. The operator wants the total area of the three pieces between the cuts. Would the integral of $x^2-1$ give the right figure?

  #pair("signed","area",[Signed contributions],[All heights measured positively])

  At each position the vertical distance between the cuts is $abs(x^2-1)$. The orange region lies below the axis on the left. Reflecting it preserves its area and makes its contribution positive.

  #example("7.1",title:"Three pieces from two cuts",solution:[
    The zeros are $-1$ and 1. Between them the curve lies below the axis. Outside them it lies above. Use $F(x)=x^3/3-x$. The central piece has area
    $ -[F(x)]_(-1)^1=-(-2/3-2/3)=4/3. $
    The right piece has area $F(2)-F(1)=2/3-(-2/3)=4/3$. By symmetry the left piece has the same area. The total is 4 square units. The signed integral is only $4/3$, since it subtracts the central piece.
  ])[Find the total area and compare it with the signed integral.]

  #activity([7.1])[A colleague takes the absolute value of the signed integral and obtains $4/3$. Explain why this misses twice the area of the central piece. Would that procedure work on $[-1,1]$ alone?]

  #pagebreak(weak:true)
  #h3[Area between two curves]

  Imagine sliding a vertical ruler along the region between the graphs $y=f(x)$ and $y=g(x)$. At any fixed $x$ the length between the two readings is the higher reading minus the lower one. This remains true even if both readings are negative.

  If $f$ and $g$ are continuous on $[a,b]$, the area between their graphs and the vertical boundaries is
  $ A=integral_a^b abs(f(x)-g(x)) dif x. $
  To remove the absolute value, locate the intersections and check the order on each intervening interval. At a point of tangency the order can stay the same.

  #example("7.2",title:"When the upper curve changes",solution:[
    Solve $x=x^2$ to obtain $x=0$ and $x=1$. For $0<x<1$ the line is higher. For $1<x<=2$ the parabola is higher. Thus
    $ A &= integral_0^1 (x-x^2) dif x + integral_1^2 (x^2-x) dif x \
        &= [x^2/2-x^3/3]_0^1+[x^3/3-x^2/2]_1^2 \
        &= 1/6+(2/3-(-1/6))=1. $
    The second piece is five times as large as the first. A sketch should show the gap widening rapidly near 2.
  ])[Calculate the area between $y=x$ and $y=x^2$ from $x=0$ to $x=2$.]

  #activity([7.2])[Shift both graphs down by 3 units. Identify the upper graph at $x=1/2$ and at $x=3/2$. Find the new area without repeating the integrations. Would the same argument work if you added $sin x$ to both functions?]

  In Unit 4 we shall extend this method to regions for which the choice of horizontal or vertical strips makes a substantial difference to the calculation.

  #pagebreak(weak:true)
  #h2[The average value of a function]

  The pump of Section 1 delivers water at $r(t)=t^2$ litres per minute for four minutes. A replacement pump has only one speed. What constant rate would deliver the same total volume in the same time?

  Before answering, think about how you average a list of readings. For $n$ equally spaced intervals choose one sample $xi_i$ in each. The arithmetic mean of the sampled heights is
  $ (f(xi_1)+dots+f(xi_n))/n=1/n sum_(i=1)^n f(xi_i). $
  Each interval has width $Delta x=(b-a)/n$. Replace $1/n$ by $Delta x/(b-a)$ to obtain
  $ 1/(b-a) sum_(i=1)^n f(xi_i) Delta x. $
  The sum is now a Riemann sum. If $f$ is integrable, letting $n$ tend to infinity gives the following definition.

  #panel([Average value])[
    For an integrable function $f$ on $[a,b]$, with $a<b$, its average value is
    $ f_"av"=1/(b-a) integral_a^b f(x) dif x. $
    Dividing by the interval length gives the average the same units as the original function.
  ]

  #example("7.3",title:"Choosing the replacement pump",solution:[
    We already know that the delivery is $64/3$ litres. Divide by four minutes to obtain $16/3$ L/min. As a check, a constant flow of $16/3$ L/min for four minutes delivers exactly $64/3$ litres.
  ])[Find the constant setting that reproduces the original delivery.]

  #activity([7.3])[Average the two endpoint rates and compare the result with $16/3$. How much extra water would the replacement pump deliver if you used the endpoint average? Why was the endpoint average exact for a straight line in Section 2?]

  #pagebreak(weak:true)
  #h3[Equal area and unequal intervals]

  Return to the window of Section 2. If you could reshape it into a rectangle with the same base and the same area, how tall would that rectangle be?

  #pair("window","rectangle",[A varying height],[The same area at constant height])

  The window has area $14/3$ square metres and width 2 metres. The required height is $7/3$ metres. The space above the curve and below the dashed line on the left exactly compensates for the glass above that line on the right.

  #example("7.4",title:"Readings that last for different times",solution:[
    The readings represent unequal durations. The three contributions are $2 dot 2$, $5 dot 1$ and $8 dot 1$ litres. The average rate is
    $ (2 dot 2+5 dot 1+8 dot 1)/(2+1+1)=17/4=4.25 $
    litres per minute. The ordinary mean of the three settings, 5 L/min, gives the slow setting too little weight.
  ])[A pump runs at 2 L/min for two minutes, 5 L/min for one minute and 8 L/min for one minute. Find its average rate.]

  #activity([7.4])[A room is held at 18 degrees Celsius for six hours and at 22 degrees for two hours. Find the average temperature over the eight hours. Split the first period into three equal records and check that weighting by duration leaves your answer unchanged.]

  For unequal widths the weights are $Delta x_i/(b-a)$. They add to 1 because the widths add to $b-a$. For an arbitrary integrable function the weighted sum approaches the average as the mesh tends to zero.

  #pagebreak(weak:true)
  #h2[The Mean Value Theorem for integrals]

  The replacement pump ran at $16/3$ L/min. Did the original pump ever run at precisely this rate? The window diagram suggests the same question. Does a continuous curve always meet the horizontal line representing its average height?

  #panel([Mean Value Theorem for integrals])[
    If $f$ is continuous on $[a,b]$ and $a<b$, there is at least one $c in [a,b]$ such that
    $ integral_a^b f(x) dif x = f(c)(b-a). $
    Equivalently, $f(c)=f_"av"$.
  ]

  #h3[Proof]

  By the Extreme Value Theorem, the continuous function $f$ attains a minimum $m$ and a maximum $M$ on the closed interval. Let the corresponding points be $p$ and $q$. For every $x$ in the interval, $m<=f(x)<=M$. Integrating the inequalities gives
  $ m(b-a)<=integral_a^b f(x) dif x<=M(b-a). $
  Since $b-a>0$, division preserves the inequalities. Hence $m<=f_"av"<=M$.

  If $m=M$, the function is constant and every point works. Otherwise, follow the graph between $p$ and $q$, whichever occurs first. The Intermediate Value Theorem ensures that $f$ takes every value between $m$ and $M$ on that segment. In particular, it takes the value $f_"av"$ at some point $c$. Multiplying by $b-a$ proves the formula.

  #example("7.5",title:"Locating the point",solution:[
    Solve $c^2=16/3$. The negative root lies outside the time interval. The required time is $4/sqrt(3)$ minutes, about 2.31 minutes. The flow increases strictly, so there is only one such time.
  ])[When does the original pump deliver at its average rate?]

  #activity([7.5])[Locate the marked point on the window graph exactly by solving $1+c^2=7/3$ on $[0,2]$. Is it at the midpoint of the interval?]

  #pagebreak(weak:true)
  #h3[Existence, uniqueness and continuity]

  The theorem guarantees at least one point. It gives no general rule for choosing it. A symmetric graph may reach its average on both sides of the axis, and a constant graph reaches it everywhere.

  #example("7.6",title:"Two points with the same average height",solution:[
    Symmetry gives
    $ f_"av"=1/4 integral_(-2)^2 x^2 dif x
      =1/2 integral_0^2 x^2 dif x=4/3. $
    The equation $c^2=4/3$ has two solutions in the interval, $c=-2/sqrt(3)$ and $c=2/sqrt(3)$. The midpoint gives height zero and misses the average altogether.
  ])[Find every average-value point for $f(x)=x^2$ on $[-2,2]$.]

  #activity([7.6])[A switch has value 0 on $[0,1)$ and value 1 on $[1,2]$. Calculate its average. Does the function take that value? Identify exactly which step of the proof breaks down.]

  #h3[Two mean value theorems]

  In MATH110 the Mean Value Theorem related the slope of a secant to the slope of a tangent. Here the corresponding quantities are the average height and an individual height. The two results meet when we form the accumulation function $A(x)=integral_a^x f(t) dif t$.

  For continuous $f$, the Fundamental Theorem gives $A'=f$ in the interior. Applying the differential Mean Value Theorem to $A$ gives a point $c in (a,b)$ such that
  $ f(c)=A'(c)=(A(b)-A(a))/(b-a)=1/(b-a) integral_a^b f(t) dif t. $
  This second proof even locates a suitable point in the open interval. The first proof shows directly why a jump can prevent the average from being attained.

  #pagebreak(weak:true)
  #h2[Net change and total accumulation]

  A trolley moves along a straight rail with velocity $v(t)=(t-1)(t-3)$ metres per second for $0<=t<=4$. The left graph gives the velocity. The right graph records displacement from the starting point.

  #pair("velocity","change",[Rate of change],[Accumulated displacement])

  #example("7.7",title:"A journey with two reversals",solution:[
    The velocity changes sign at 1 s and 3 s. Integrating the expanded expression $t^2-4t+3$ gives the displacement
    $ D(t)=[u^3/3-2u^2+3u]_0^t=t^3/3-2t^2+3t. $
    At the four boundaries $0,1,3,4$ the values of $D$ are $0,4/3,0,4/3$ metres. The three changes are therefore $4/3,-4/3,4/3$ metres. Adding them gives a net displacement of $4/3$ m. Adding their magnitudes gives a distance of 4 m.
  ])[Find the displacement and the total distance travelled. Explain why the graph on the right falls between 1 s and 3 s.]

  #activity([7.7])[Calculate the average velocity and the average speed for the whole journey. At what times is the trolley back at its starting point? If it starts at the 10 m mark, how does this affect your answers?]

  A zero of velocity is a possible turning point. Check the sign on each side. For instance, $v(t)=(t-1)^2$ vanishes at 1 but stays non-negative, so no reversal occurs there.


  #pagebreak(weak:true)
  #h3[Which quantity does a meter record?]

  A tank has two separate pipes. Water enters at $p(t)=2+t$ L/min and leaves at $q(t)=4$ L/min during a four-minute test. The tank initially contains 12 litres. Both pipes operate throughout.

  #example("7.8",title:"A steady level can hide a large flow",solution:[
    The net rate is $r(t)=p(t)-q(t)=t-2$. The change from the beginning of the test is
    $ D(t)=integral_0^t (u-2) dif u=t^2/2-2t. $
    At minute 2 the tank has lost 2 litres. At minute 4 the level is restored. The total amount by which the contents have fallen and risen is $2+2=4$ litres.
    
    The inlet meter records $[2t+t^2/2]_0^4=16$ litres and the outlet meter records $4 dot 4=16$ litres. Together they record 32 litres passing through the two pipes.
  ])[Compare the net change in storage, the total variation in storage and the combined readings of the two pipe meters.]

  #activity([7.8])[Suppose both pipes run at 5 L/min for the next three minutes. How much does each meter advance? Calculate the integral of the absolute net rate over these three minutes and interpret it.]

  #panel([Choose the rate that answers the question])[
    For non-negative inlet and outlet rates $p$ and $q$ over $[a,b]$,
    - $integral_a^b (p-q) dif t$ gives the net change in storage.
    - $integral_a^b abs(p-q) dif t$ counts all rises and falls in storage.
    - $integral_a^b (p+q) dif t$ counts all movement through the two pipes.
  ]

  In the reversible single pipe of Section 5 the flow had only one direction at a time. With separate pipes, simultaneous flows can cancel in the rate of change of the contents.

  #pagebreak(weak:true)
  #h2[Connecting differentiation and integration]

  Differentiation asks a local question. How rapidly is a quantity changing here? Integration asks how many small contributions accumulate over an interval. We can express both operations using the same base point $a$.

  #panel([Two orders of operation])[
    For continuous $f$, at interior points,
    $ dif/(dif x) integral_a^x f(t) dif t=f(x). $
    For a continuously differentiable function $F$,
    $ integral_a^x F'(t) dif t=F(x)-F(a). $
  ]

  The second identity leaves out one number. All vertical translates of a graph have the same derivative, so a rate record alone cannot specify the starting height. Supply one reading and we recover the whole function.

  #example("7.9",title:"Reconstructing a record in both directions",solution:[
    Anchor the integral at the known time:
    $ Q(t)&=10+integral_2^t (u-2) dif u \
          &=10+[u^2/2-2u]_2^t \
          &=10+(t-2)^2/2. $
    This gives $Q(0)=12$ and $Q(4)=12$ litres. To go back to time zero we reverse the limits. The negative change from 0 to 2 becomes a positive correction when we work backwards.
  ])[The storage sensor from Example 7.8 retained only the reading $Q(2)=10$ litres and the rate $Q'(t)=t-2$. Recover the contents at any time in the test.]

  #activity([7.9])[A different sensor gives $T'(t)=3t^2-2$ degrees Celsius per hour and $T(1)=15$ degrees Celsius. Recover $T(t)$, then find $T(0)$ and $T(2)$. Check both the derivative and the given reading.]

  #pagebreak(weak:true)
  #h3[When the rate depends on the unknown quantity]

  So far the right side of a rate equation has usually been a known function of time. In many models the present amount influences its own rate of change. Imagine a tank draining through an outlet. A simple model assumes that each minute the outflow rate in litres per minute is half the current numerical volume in litres.

  #example("7.10",title:"From a differential equation to an integral equation",solution:[
    Integrate the rate from zero to $t$ and restore the starting amount:
    $ Q(t)=12-1/2 integral_0^t Q(s) dif s. $
    The letter $s$ represents earlier times during the experiment. The integral contains the unknown function itself, so we cannot yet evaluate it from a table of known rates.
    
    Try $Q(t)=12e^(-t/2)$. At zero it gives 12. Its derivative is $-6e^(-t/2)$, exactly $-Q(t)/2$. We can also check the integral equation directly:
    $ 12-1/2 [-24e^(-s/2)]_0^t=12e^(-t/2). $
  ])[A tank satisfies $Q'(t)=-Q(t)/2$ and $Q(0)=12$, with $t$ in minutes. Express the model using an integral and check the proposed solution $12e^(-t/2)$.]

  #activity([7.10])[Someone uses the initial outflow rate for the entire experiment and predicts $Q(t)=12-6t$. Check the initial reading and initial slope. Test the differential equation at minute 1. What does each model predict at minute 2?]

  The coefficient $1/2$ has units of inverse minutes. In the exponential model the amount falls, so the outflow slows. Unit 4 returns to equations of this kind and develops methods for finding solutions.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 7]

  The same integral can describe an area, a net change or a total delivery. Write down what each strip measures before choosing the integrand. Throughout this summary $a<b$.

  #readings(2,[Question],[Calculation],
    [Area between two graphs],[$integral_a^b abs(f(x)-g(x)) dif x$],
    [Average height],[$1/(b-a) integral_a^b f(x) dif x$],
    [Displacement],[$integral_a^b v(t) dif t$],
    [Distance along a line],[$integral_a^b abs(v(t)) dif t$],
    [Final amount from a rate],[$Q(a)+integral_a^b Q'(t) dif t$])

  For geometric area, locate intersections and check the order of the graphs. For distance, locate zeros of velocity and check the direction. In either case the absolute value belongs inside the integral.

  A continuous function on a closed interval attains its average value. The proof first traps the average between the extreme values and then uses the Intermediate Value Theorem. Several points may work. A discontinuous function can skip its average entirely.

  #panel([Looking back at Unit 1])[
    You began with a pump and a broken gauge. Finite sums let you estimate the delivery. Limits made the estimate exact. The Fundamental Theorem explained why a primitive gives the same answer. Substitution extended the range of primitives you could find.

    You can now determine which questions a rate record answers by itself, which require an initial reading and which require a separate measurement of each flow.
  ]

  *Looking ahead to Unit 2.* What if the integrand is a product such as $x e^x$ and no inner derivative appears? Integration by parts will let us use the product rule in reverse, just as substitution used the chain rule.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 7]

  #prompt([7.1])[Find the signed integral and geometric area for $f(x)=x^2-4$ on $[-2,3]$. Compare the area with the magnitude of the signed integral.]

  #prompt([7.2])[Find the area between $y=x^2$ and $y=2x$ on $[0,3]$. Show where the upper graph changes and calculate each contribution separately.]

  #prompt([7.3])[A heater draws 1 kW for 30 minutes, 3 kW for 15 minutes and 2 kW for 45 minutes. Find the energy consumed in kWh and the average power. Explain why averaging the three settings gives a different answer.]

  #prompt([7.4])[Find the average of $f(x)=1/x$ on $[1,e]$ and locate every point where it is attained. Explain why there is only one.]

  #prompt([7.5])[A continuous function $g$ on $[2,6]$ satisfies $integral_2^6 g(x) dif x=12$. Prove that $g(c)=3$ somewhere. Give one example with exactly one such point and another with infinitely many.]

  #prompt([7.6])[Construct a function on $[0,4]$ that takes only the values 1 and 5, has a single jump and has average value 2. Does it attain its average? Which hypothesis of the theorem is missing?]

  #prompt([7.7])[A particle starts at position 5 m with velocity $v(t)=t^2-4$ m/s on $[0,3]$. Find its final position, total distance, average velocity and average speed. Find a time when the instantaneous velocity equals the average velocity.]

  #prompt([7.8])[A vessel initially holds 20 litres. For four minutes the inflow is $1+t$ L/min and the outflow is 3 L/min. Find the minimum and final volumes, the total variation of the contents and the combined volume passing through the two pipes.]

  #prompt([7.9])[You know $F'(x)=2x/(1+x^2)$ and $F(1)=4$. Reconstruct $F$ using an integral with a variable upper limit. Find $F(0)$ and check the derivative.]

  #prompt([7.10])[A population model satisfies $P(t)=50+0.2 integral_0^t P(s) dif s$, where $P$ is continuous and $t$ is measured in hours. Recover the differential equation and initial value. Verify $P(t)=50e^(0.2t)$ and find the average population over the first five hours.]
]

