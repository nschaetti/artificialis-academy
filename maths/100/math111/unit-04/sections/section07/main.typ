#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let diagram(name) = image("figures/"+name+".svg",width:100%)
#with-margin-notes(enabled:true)[
#h1(new-page:false)[From Integral Calculus to Differential Equations]
#h2[Recovering quantities from rates]

Can a flow meter tell you how much water is in a tank? For a quantity $Q$ with continuous rate $r=Q'$, the Fundamental Theorem gives the *net-change relationship*
$ Q(t)-Q(a)=integral_a^t r(u) dif u. $
The integral gives the change. Add the initial reading $Q(a)$ to recover the quantity at time $t$. The variable $u$ runs from $a$ to $t$.

#align(center,image("figures/rates.svg",width:87%))

#example("7.1",title:"One flow record, two tanks",solution:[
For $0<=t<=4$ minutes, $integral_0^t (8-4u) dif u=8t-2t^2$. Add 20 or 25 litres to obtain the two curves. The rate changes sign at minute 2, giving maxima of 28 and 33 litres. The curves stay five litres apart.
])[Two tanks start at 20 and 25 litres. Both gain $8-4t$ litres per minute. Find the volumes and their maxima, assuming no overflow.]

#activity([7.1])[A third tank has 30 litres at minute 3. Find its initial and peak volumes. Why does it return to its initial volume at minute 4?]

#pagebreak(weak:true)
#h3[An integral can be the answer]

Suppose a pump delivers water at $q(t)=e^(-t^2)$ litres per minute, where $t$ is the numerical time in minutes after switching on. With 2 litres initially and no outflow, the volume is
$ V(t)=2+integral_0^t e^(-u^2) dif u. $
There is no elementary antiderivative for this integrand. The integral still defines a function exactly. We can reason about the function before approximating any values.

#example("7.2",title:"Checking a volume without evaluating the integral",solution:[
At $t=0$ the integral has equal endpoints, so $V(0)=2$. By the Fundamental Theorem,
$ V'(t)=e^(-t^2), quad V''(t)=-2t e^(-t^2). $
For $t>0$ the tank keeps filling but at a decreasing rate. On $[0,1]$ the rate lies between $e^(-1)$ and 1, so
$ 2+e^(-1)<=V(1)<=3. $
Both inequalities are strict here because the rate is nonconstant. Section 7.6 will refine this estimate.
])[Check the initial reading and rate. Describe the shape of the volume graph and bound the volume after one minute.]

#activity([7.2])[A gauge is first read at minute 1 and shows $B$ litres. Write the volume at time $t$ using this reading. Express the volume at switch-on in terms of $B$. Check that your formula has the correct derivative even for $0<t<1$.]

#panel([Two descriptions of one process])[
Differentiating the integral recovers the local rule. Integrating the local rule recovers a change. Supplying an initial value makes the two descriptions agree on the absolute level.
]

#pagebreak(weak:true)
#h2[Understanding differential equations]

Change the outlet of the tank. Water enters at 6 litres per minute and leaves at a rate equal to one fifth of the current volume per minute. If the tank holds 20 litres, it loses 4 litres per minute. If it holds 40, it loses 8. The net rate now depends on the very quantity we want to predict.

#diagram("tank")

#example("7.3",title:"An unknown number or an unknown function?",solution:[
For a constant volume $v$ we need $6-v/5=0$, an algebraic equation giving $v=30$ litres.

For a changing volume we need a function $V$ satisfying
$ V'(t)=6-V(t)/5, quad V(0)=20. $
This is a *differential equation* with an *initial condition*. At the start $V'(0)=2$ litres per minute. The positive slope decreases as the volume increases. At 30 litres the flows match, so $V(t)=30$ is a constant solution of the equation, called an *equilibrium*.
])[Find the volume that would remain constant. Then model a tank starting at 20 litres. What is its initial rate of change?]

#activity([7.3])[For a tank starting at 40 litres, find the initial rate of change. Explain which curve on the right represents this tank. Why is $V(t)=30$ an incorrect answer for this initial condition?]

The left graph takes volume as its input. The right graph takes time as its input. A height on the left gives a slope on the right.

#pagebreak(weak:true)
#h3[Checking a proposed solution]

A first-order differential equation relates a function to its first derivative. Together with a specified value at one time it forms an *initial-value problem*. A proposed solution must be defined and differentiable on the interval under consideration, satisfy the equation throughout it and match the given reading.

#example("7.4",title:"Two plausible predictions",solution:[
Both functions start at 20 and have initial slope 2. For the straight line $A$, however,
$ A'(t)=2, quad 6-A(t)/5=2-2t/5. $
These agree only at zero. For $B$,
$ B'(t)=2e^(-t/5), quad 6-B(t)/5=2e^(-t/5). $
Thus $B$ passes both tests for every $t>=0$. It approaches 30 litres from below. The linear prediction holds the initial rate fixed even as the outlet flow changes.
])[Test $A(t)=20+2t$ and $B(t)=30-10e^(-t/5)$ against the initial-value problem in Example 7.3.]

#activity([7.4])[Verify that every member of $V(t)=30+C e^(-t/5)$ satisfies the differential equation. Find the value of $C$ for a starting volume of 40 litres. Which value gives equilibrium?]

#panel([What verification establishes])[
Checking a candidate shows that it is a solution. Proving that a solution exists for a general problem or that no other solution fits requires further reasoning. MATH210 takes up those questions.
]

#pagebreak(weak:true)
#h2[Elementary separable relationships]

A relationship is *separable* if it can be written as $y'=p(t)q(y)$. Where $q(y)!=0$, choose $H$ with $H'(y)=1/q(y)$. The chain rule gives
$ (dif)/(dif t) H(y(t))=(y'(t))/(q(y(t)))=p(t). $
Integrating from the starting time $a$ and substituting $z=y(u)$ on the left gives
$ integral_(y(a))^(y(t)) 1/q(z) dif z=integral_a^t p(u) dif u. $
This explains the familiar shorthand of moving the $y$ terms to one side and the $t$ terms to the other.

#example("7.5",title:"A solution with a limited time interval",solution:[
The factor $1+y^2$ is always positive. Separating gives
$ integral_0^(y(t)) 1/(1+z^2) dif z=integral_0^t 2u dif u, $
so $arctan(y(t))=t^2$. On the interval containing zero,
$ y(t)=tan(t^2), quad abs(t)<sqrt(pi/2). $
Differentiation gives $2t sec^2(t^2)=2t(1+y^2)$. At $t=0$ the value is zero. At the two endpoints the tangent function is undefined, so this solution cannot pass through them.
])[Solve $y'=2t(1+y^2)$ with $y(0)=0$. Give the interval around zero on which your answer works.]

#activity([7.5])[Solve $y'=3t^2(1+y^2)$, $y(0)=1$. Find the first positive time at which the formula breaks down. Check the initial value and derivative.]

#pagebreak(weak:true)
#h3[What disappears when we divide?]

Before dividing by $q(y)$, look for values $c$ with $q(c)=0$. For such a value the constant function $y(t)=c$ has derivative zero and satisfies $y'=p(t)q(y)$ wherever $p$ is defined. Division would have excluded exactly this possibility.

#example("7.6",title:"Recovering a missing solution",solution:[
First, $y=2$ gives a constant solution. On an interval avoiding 2, divide by $y-2$ and integrate. For $y(0)=y_0!=2$,
$ ln abs(y(t)-2)-ln abs(y_0-2)=-t^2/2. $
The difference $y-2$ keeps its sign on this interval. Exponentiating and restoring that sign gives
$ y(t)=2+(y_0-2)e^(-t^2/2). $
With $y_0=1$ we obtain $2-e^(-t^2/2)$, which stays below 2. With $y_0=2$ the final expression also gives the separately checked equilibrium.
])[Solve $y'=-t(y-2)$ for initial values 1 and 2. Explain why dividing immediately could lose one answer.]

#activity([7.6])[For $y'=y^2$, find the constant solution before dividing. Solve the problem with $y(0)=2$ and identify the interval containing zero. Why can you not continue the same solution through $t=1/2$?]

#panel([Recognising the product])[
The right side $t(1+y)$ is already a product of a function of time and a function of the state. A sum such as $t+y$ generally does not separate in these variables. A useful first check is to factor the right side before moving any terms.
]

#pagebreak(weak:true)
#h2[Elementary growth and decay models]

Suppose equal amounts of a material contribute equally to the rate of change. Doubling the amount doubles the instantaneous rate. With a constant proportionality factor $k$, this gives $Q'=k Q$. For $Q(0)=Q_0>0$, separation yields
$ ln(Q(t)/Q_0)=k t, quad Q(t)=Q_0 e^(k t). $
The exponent must be dimensionless, so $k$ has reciprocal time units. The zero state is also a solution. For positive amounts, $k>0$ gives growth and $k<0$ gives decay.

#diagram("growth")

#example("7.7",title:"What does doubling every three hours imply?",solution:[
With hours as time units, $e^(3k)=2$, so $k=(ln 2)/3$ per hour. Hence $Q(t)=2^(t/3)$ when $Q_0=1$. The amount after nine hours is 8 units.

For halving, $e^(3k)=1/2$, so $k=-(ln 2)/3$. Starting with 8 gives $Q(t)=8 dot 2^(-t/3)$, leaving 1 unit at hour 9.
])[The graphs show amounts against hours. Determine both proportionality constants and predict the amounts at hour 9.]

#activity([7.7])[Find when the two curves cross and the amount there. For the growing quantity, compare $k$ with the fractional increase over one hour. Why are they different?]

#pagebreak(weak:true)
#h3[Finding an exponentially changing difference]

The tank in Example 7.3 has a constant inflow. Its volume does not halve in equal time intervals. But the difference between its volume and the equilibrium obeys a pure proportional law.

#example("7.8",title:"How long until the tank is almost steady?",solution:[
Set $D(t)=V(t)-30$. Then
$ D'=V'=6-(D+30)/5=-D/5. $
With $D(0)=-10$, the decay formula gives $D(t)=-10e^(-t/5)$. This derives the prediction we verified in Example 7.4.

To be within one litre we need $10e^(-t/5)<=1$. Taking logarithms yields $t>=5ln 10 approx 11.51$ minutes. The gap halves every $5ln 2 approx 3.47$ minutes. It never becomes zero at a finite time in this ideal model.
])[Starting at 20 litres, find the first time the volume is within one litre of equilibrium. When does the gap halve?]

#activity([7.8])[A different tank receives 6 litres per minute and loses one quarter of its volume per minute. It starts with 40 litres. Find its equilibrium and volume function. When does it reach 26 litres?]

#panel([Check the model against the container])[
The formula assumes the inflow and outlet law remain valid. If the first tank holds only 25 litres, it fills after $5ln 2$ minutes. Thereafter a model with an overflow must account for the extra water. The formula for an unlimited tank would predict impossible readings.
]

#pagebreak(weak:true)
#h2[Integral representations of models]

A sensor on a moving carriage records acceleration $a(t)$. Since acceleration is the derivative of velocity and velocity is the derivative of position, we can use net change twice.
$ v(t)=v_0+integral_0^t a(u) dif u, quad
x(t)=x_0+integral_0^t v(u) dif u. $
Each integration needs its own initial reading. Two carriages can have identical acceleration records and still move at different speeds or start at different positions.

#diagram("motion")

#example("7.9",title:"When the carriage turns back",solution:[
Integrating $-2$ gives $v(t)=6-2t$. Integrating again gives $x(t)=2+6t-t^2$. The velocity vanishes at $t=3$ seconds and changes from positive to negative. The carriage reaches $x(3)=11$ m, then returns to $x(5)=7$ m.

The displacement is $7-2=5$ m. The distance travelled is $(11-2)+(11-7)=13$ m. Equivalently, integrate $abs(6-2t)$ after splitting at 3.
])[A carriage starts at 2 m with velocity 6 m/s. Its acceleration is $-2$ metres per second squared for five seconds. Find its position, displacement and distance travelled.]

#activity([7.9])[Keep the acceleration and starting position but change the initial velocity to 4 m/s. Locate the turn and compute the final position, displacement and distance travelled over five seconds.]

#pagebreak(weak:true)
#h3[An unknown function inside the integral]

For a continuous rate law $y'=F(t,y)$ and initial value $y(a)=b$, net change gives
$ y(t)=b+integral_a^t F(u,y(u)) dif u. $
This is an *integral equation*. The unknown appears inside the integral. Conversely, if a continuous function satisfies this equation, the integral vanishes at $a$, and the Fundamental Theorem gives the derivative $F(t,y(t))$. The two descriptions encode the same initial-value problem.

#example("7.10",title:"Checking the tank balance directly",solution:[
The initial reading and rate law give
$ V(t)=20+integral_0^t (6-V(u)/5) dif u. $
Substituting the proposed volume into the right side gives
$ 20+integral_0^t 2e^(-u/5) dif u
=20+10(1-e^(-t/5))=30-10e^(-t/5). $
The accumulated net inflow reproduces the proposed volume. Replacing $V(u)$ by the initial 20 inside the integral would instead give the straight line rejected earlier.
])[Express the tank problem of Example 7.3 as an integral equation. Verify $V(t)=30-10e^(-t/5)$ using the integral alone.]

#activity([7.10])[Starting with $y(t)=3+integral_1^t u y(u) dif u$, recover the differential equation and initial value. Solve by separation and substitute back into the integral.]

#panel([Why keep the integral description?])[
The integral displays the entire balance over a time interval. It also suggests a way to improve a trial function. Insert it on the right, calculate the accumulated change and use the resulting function as a new trial.
]

#pagebreak(weak:true)
#h2[Course synthesis]

#h3[From repeated integration to an infinite series]

Consider $y'=y$, $y(0)=1$, with dimensionless time. We know the answer is $e^t$. Can we recover its power series by adding the change predicted by successively better trial functions?

#example("7.11",title:"Building an exponential one term at a time",solution:[
Start with $y_0(t)=1$ and define
$ y_(n+1)(t)=1+integral_0^t y_n(u) dif u. $
The first three updates are
$ y_1=1+t, quad y_2=1+t+t^2/2, $
$ y_3=1+t+t^2/2+t^3/6. $
Each term $u^k/k!$ integrates from 0 to $t$ to give $t^(k+1)/(k+1)!$. By induction, $y_n(t)=sum_(k=0)^n t^k/k!$. From Unit 3 the series converges to $e^t$ for every real $t$. The limit satisfies both the differential equation and the initial condition.
])[Apply the integral equation repeatedly, starting from the constant initial value. Identify the finite sums and their limit.]

#activity([7.11])[Repeat the first three updates for $y'=-y$, $y(0)=1$. At $t=1$ use the alternating-series estimate to bound the error after the cubic term. Which side of the exact answer is your approximation on?]

#panel([What justifies the limit?])[
Here we have identified a series whose convergence and sum are already known. A few similar-looking updates alone would not establish convergence for an arbitrary rate law. General conditions for such methods belong to differential equations.
]

#pagebreak(weak:true)
#h3[Exact description, numerical answer and error control]

Return to the pump of Example 7.2. The left drawing uses four strips to approximate the added volume during the first minute. The right shows the accumulated addition, starting at zero. The two litres initially present are still to be added.

#diagram("pump")

#example("7.12",title:"How many digits can we trust?",solution:[
For $I=integral_0^1 e^(-u^2) dif u$, the midpoint sum with width $1/4$ gives $0.748747$. Simpson's rule with two subintervals gives
$ (1+4e^(-1/4)+e^(-1))/6 approx 0.747180. $
To certify digits, integrate the exponential series term by term on $[0,1]$, inside its infinite radius of convergence.
$ I=sum_(k=0)^infinity (-1)^k/(k!(2k+1)). $
The magnitudes decrease to zero. The sum through $k=8$ is approximately 0.74682426574. The next term is negative with magnitude $1/(9! dot 19)<1.46 times 10^(-7)$. Thus $0.74682411<I<0.74682427$. Both bounds give the same volume to six decimal places, $V(1) approx 2.746824$ litres.
])[Compare the numerical methods of Unit 2 with the series method of Unit 3. Give a justified rounded value for the final volume.]

#activity([7.12])[Calculate the partial sums through $k=3$ and $k=4$. Use them to bracket $I$. Can these bounds alone certify the answer to three decimal places? Explain.]

#pagebreak(weak:true)
#h3[Final investigation — filling the parabolic tank]

Imagine a tank two metres long with identical vertical end plates shaped like the window from Section 1. The bottom is flat and four metres wide. The roof has profile $y=4-x^2$. The tank is vented, the water surface stays level and the incoming flow is 4 cubic metres per minute. There is no outlet.

#diagram("arch")

#example("7.13",title:"A steady inflow and a changing rise rate",solution:[
Measure $h$ downwards from the roof. At depth $h$ the width is $2sqrt(h)$, so a horizontal layer contributes $2 dot 2sqrt(h) dif h$ cubic metres. If the surface lies $d$ metres below the roof, the water occupies $d<=h<=4$. Hence
$ V(d)=integral_d^4 4sqrt(h) dif h=8/3 (8-d^(3/2)). $
An empty start gives $V=4t$, so $d(t)=(8-3t/2)^(2/3)$ and water height is $4-d(t)$. The tank fills at $t=16/3$ minutes. Its capacity $64/3$ cubic metres equals the end area $32/3$ times the length 2.
])[Find the water height as a function of time from an empty start until the tank fills. Check the capacity independently.]

#activity([7.13])[Differentiate $V(d(t))=4t$ to find the rise rate of the water surface for $d>0$. Compare the rates at $d=4$ and $d=1$. What does the model predict as $d$ approaches zero?]

#pagebreak(weak:true)
#h3[Final investigation — the force on an end plate]

In Section 6 the gate was submerged to its top. For a partially full tank the depth measured from the roof and the depth below the waterline are different. A strip labelled by $h$ lies only $h-d$ below the free surface.

#example("7.14",title:"A force prediction from a volume reading",solution:[
The water height is 3 m when $d=1$. Example 7.13 gives $V=56/3$ cubic metres, so $t=14/3$ minutes. At that instant a strip has width $2sqrt(h)$ and pressure difference $9810(h-1)$ pascals. Only one end plate is being loaded, so the tank length does not enter its area.
$ F=9810 integral_1^4 2(h-1)sqrt(h) dif h $
$ =19620 (2/5 (32-1)-2/3 (8-1)) $
$ =9810 dot 232/15=151728 "N". $
This lies below the full-tank value of 251136 N from Section 6. The force at the waterline is zero, while both pressure and width increase towards the sill.
])[When is the water three metres high? Find the horizontal force on one end plate at that time, assuming atmospheric pressure outside and the still-water approximation of Section 6.]

#activity([7.14])[For general $0<=d<=4$, write the force integral. Recover the empty and full values. At $d=1$ divide force by the submerged end area to find the mean pressure and infer the submerged centroid's depth below the waterline.]

#panel([Where the next courses begin])[
MATH210 studies how to solve and analyse rate laws beyond separation. In MATH211 a density or pressure may vary in two spatial directions independently. The short strips used here then give way to small area elements, each with its own local contribution.
]

#pagebreak(weak:true)
#h2(numbered:false)[Summary of Section 7]

#h3(numbered:false)[Move between local and accumulated change]

For a continuous rate law, the following two forms describe the same problem.
$ y'(t)=F(t,y(t)), quad y(a)=b, $
$ y(t)=b+integral_a^t F(u,y(u)) dif u. $

If the rate is given as a function of time alone, integrate directly. If the unknown appears on the right, the integral is itself an equation for a function.

#h3(numbered:false)[Check each step of a solution]

+ State the variable, units, initial value and interval. Check that the rate has the units of the quantity per unit time.
+ For $y'=p(t)q(y)$ test constant solutions before dividing by $q(y)$. The chain rule justifies separation on intervals where the divisor stays nonzero.
+ Substitute the result into the equation and the initial condition. Check signs, limiting values and physical restrictions.
+ Distinguish an exact integral from its numerical evaluation. A justified error bound tells you which digits survive rounding.

#panel([A final check across MATH111])[
In Unit 1, sums of small changes became definite integrals. Unit 2 gave ways to evaluate or approximate those integrals. Unit 3 made it possible to control an infinite sum by bounding its remainder. In Unit 4, the geometry or the physical law determined what to add.

For the tank, a layer gives volume, a strip on the end gives force and a short time interval gives a change in volume. The same water appears in all three calculations. The contribution changes because the question changes.
]

#pagebreak(weak:true)
#h2(numbered:false)[Exercises for Section 7]

For each problem, state the initial information, construct the equation or integral and interpret your result. Include units where appropriate.
#set par(leading:0.44em)

#prompt([7.1])[A store receives a net flow $12-3t$ kg per hour for six hours. It holds 50 kg at hour 2. Find the opening stock, peak stock and closing stock.]

#prompt([7.2])[A sensor reports $Q'(t)=1/(1+t^2)$ and $Q(1)=5$. Recover $Q(t)$ for $t>=0$. What limiting value does it approach?]

#prompt([7.3])[Test $y=1+t^2$ and $y=(1+t)^2$ against $y'=2sqrt(y)$, $y(0)=1$ on $t>=0$. Does the working formula also satisfy the equation for $t<-1$?]

#prompt([7.4])[Solve $y'=2t(y-3)$ for $y(0)=1$. Identify the constant solution that division could remove and verify both answers.]

#prompt([7.5])[An idealised stock loses mass at a rate proportional to its current mass. It falls from 80 kg to 60 kg in four days. Estimate its half-life and mass after 12 days.]

#prompt([7.6])[A room stays at 20 degrees Celsius. A drink at 80 degrees cools at a rate proportional to its excess temperature. It reaches 50 degrees after 10 minutes. When will it reach 25 degrees?]

#prompt([7.7])[A carriage starts at 1 m with velocity 3 m/s and acceleration $-2t$ metres per second squared. Find its position and total distance travelled during the first three seconds.]

#prompt([7.8])[Write $y'=2y+1$, $y(0)=0$ as an integral equation. Starting with zero, compute three updates. Check the proposed exact answer $(e^(2t)-1)/2$.]

#prompt([7.9])[A pump delivers $e^(-t^2)$ litres per minute for half a minute. Use the first three nonzero integrated series terms and bound the error. Is the result reliable to the nearest millilitre?]

#prompt([7.10])[A tank initially holds 10 litres. It receives 8 litres per minute and loses one fifth of its volume per minute. Capacity is 25 litres. Find when it fills and how much spills by minute 8.]

#prompt([7.11])[The parabolic tank of Example 7.13 now receives $2+t$ cubic metres per minute from empty. Find the filling time and the water height at minute 2.]

#prompt([7.12])[For the tank in Exercise 7.11, find the force on one end plate when the depth below the roof is $d=2$. Determine the time of that reading. Check the force using the wet area and centroid depth.]

]
