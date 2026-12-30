#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let diagram(name) = image("figures/"+name+".svg",width:100%)
#with-margin-notes(enabled:true)[
#h1(new-page:false)[Physical and Probabilistic Applications]
#h2[Work and variable forces]

A constant 12 N push along a track moves a trolley 3 m. Its work is $12 dot 3=36$ joules. One joule (J) is one newton metre. Only the force component along the track contributes.

Let $F(x)$ be the signed component along the positive axis. Over a short displacement $Delta x_i$, the work is approximately $F(x_i^*) Delta x_i$. For a continuous force, adding the contributions and taking the limit gives
$ W=lim_(max Delta x_i ->0) sum_(i=1)^n F(x_i^*) Delta x_i=integral_a^b F(x) dif x. $

#align(center,image("figures/work.svg",width:88%))

#example("6.1",title:"When a force changes direction",solution:[
The force changes sign at $x=2$. The triangles give $2 dot 8/2=8$ J and $-1 dot 4/2=-2$ J. Check by integration.
$ integral_0^3 (8-4x) dif x=24-18=6 "J". $
Beyond 2 metres this force opposes the motion. 
])[Find the work of $F(x)=8-4x$ newtons from 0 to 3 metres.]

#activity([6.1])[Find the work by this force on the return leg and on the round trip. What does integrating $abs(F(x))$ from 0 to 3 give?]

#pagebreak(weak:true)
#h3[Stretching a spring]

Let $x$ measure extension from a spring's natural length. In its linear range an ideal spring exerts the restoring force $-k x$, where $k>0$ is the stiffness in newtons per metre. To extend it slowly, an external agent applies approximately $+k x$. We neglect friction and changes in kinetic energy.

The work supplied in increasing the extension from $a$ to $b$ is
$ W_"ext"=integral_a^b k x dif x=k/2 (b^2-a^2). $
This is the change in stored elastic energy. The spring does the opposite work on the agent.

#example("6.2",title:"Two equal stretches",solution:[
At $x=0.10$ m the required force is 20 N, so $k=20/0.10=200$ N per metre. For the first 10 cm,
$ W_1=100(0.10)^2=1 "J". $
For the next 10 cm,
$ W_2=100((0.20)^2-(0.10)^2)=3 "J". $
The mean applied forces are 10 N and 30 N respectively. The second stretch costs three times as much work even though it covers the same distance.
])[A force of 20 N holds a spring 10 cm beyond its natural length. Compare the work needed for the first and second 10 cm of extension. Assume the linear model remains valid.]

#activity([6.2])[Starting at 20 cm extension, let the spring shorten slowly to 5 cm. Find the change in stored energy, the work done by the spring and the work done by the external agent.]

#panel([Check the reference length])[
If a spring is already stretched, the additional work depends on both endpoints. Using $k(b-a)^2/2$ would treat the initial position as the natural length.
]

#pagebreak(weak:true)
#h2[Pressure and distributed forces]

Consider a vertical gate holding back still water. At depth $h$ below the free surface, a column of water with base area $A$ has volume $A h$ and weight $rho g A h$. Dividing by $A$ gives the pressure above atmospheric pressure,
$ p(h)=rho g h. $
This *gauge pressure* acts normally to the gate. We assume atmospheric pressure acts on the other side, so the atmospheric contributions cancel. Use $rho=1000$ kilograms per cubic metre and $g=9.81$ metres per second squared. One pascal (Pa) is one newton per square metre.

#example("6.3",title:"From local pressure to total force",solution:[
A strip of height $Delta h$ spans 2 metres, so it receives approximately $9810h dot 2 Delta h$ newtons. Add the strips from the waterline to the bottom.
$ F=integral_0^3 9810h dot 2 dif h=88290 "N". $
The bottom pressure is 29430 Pa. Applying that pressure to all 6 square metres would double the answer. Here the width is constant and pressure grows linearly, so the average pressure is half the bottom value.
])[A rectangular gate is 2 m wide and 3 m high. Its upper edge lies at the waterline. Calculate the horizontal force exerted by the pressure difference.]

#activity([6.3])[Lower the same vertical gate until its upper edge is 1 m below the surface. Calculate the force using the new depth limits. Check by finding the extra pressure on every square metre.]

#panel([Force or work?])[
Pressure times area gives force. A stationary gate can sustain a large force while the water does zero mechanical work on it because the gate does not move.
]

#pagebreak(weak:true)
#h3[When the width varies with depth]

Imagine a sealed gate with the outline of our original window, without the vent. The arch is $y=4-x^2$ above the sill. Place the waterline at $y=4$. Then $h=4-y$ and the horizontal strip at depth $h$ extends from $-sqrt(h)$ to $sqrt(h)$.

#diagram("gate")

#example("6.4",title:"Two checks on a parabolic gate",solution:[
Each strip of area $2sqrt(h) dif h$ carries pressure $9810h$. All forces are parallel, so their magnitudes add.
$ F=9810 integral_0^4 2h^(3/2) dif h
=9810 dot 128/5=251136 "N". $
Section 5 gave the area $32/3$ square metres and centroid height $8/5$ metres above the sill. Its depth is $4-8/5=12/5$. Multiplying $9810 dot 12/5 dot 32/3$ gives the same force.
])[Find the total force on the gate. Check it using the centroid.]

This check follows from the first moment of area. If $A$ is the submerged area and $overline(h)$ its centroid depth, then $integral h dif A=A overline(h)$. Hence $F=rho g A overline(h)$. This gives the magnitude. Finding the line of action requires a further moment calculation.

#activity([6.4])[What fraction of the gate's area lies in the first metre below the waterline? What fraction of its total force acts there? Explain the difference.]

#pagebreak(weak:true)
#h2[Accumulation in scientific models]

A tank starts with 20 litres. Water enters at $18-4t$ litres per minute and leaves at 10 litres per minute for $0<=t<=4$. In a short time $Delta t$, the stored volume changes by approximately $(8-4t) Delta t$. Adding the changes gives
$ V(t)=20+integral_0^t (8-4u) dif u=20+8t-2t^2. $

#diagram("flow")

Both horizontal axes show time in minutes. On the left the blue line gives inflow and the orange line gives outflow. The shaded regions have equal areas. On the right the curve records what is in the tank.

#example("6.5",title:"An unchanged final reading",solution:[
The net rate changes from positive to negative at $t=2$. The maximum volume is $V(2)=28$ litres. At four minutes $V(4)=20$ litres again. Yet the total inflow is
$ integral_0^4 (18-4t) dif t=72-32=40 "L". $
The same amount has left. A zero net change is compatible with a large throughput.
])[When is the tank fullest? How much water has entered by the time the volume returns to its starting value? Assume sufficient capacity.]

#activity([6.5])[Suppose capacity is only 26 litres and overflow is lost. Find the first time the tank fills, the total overflow and the final volume. Assume both specified rates continue unchanged.]

#pagebreak(weak:true)
#h3[Energy and resource consumption]

Power measures the rate of energy transfer. If $P(t)$ is in watts and $t$ in seconds, $integral P(t) dif t$ gives joules. Using kilowatts and hours gives kilowatt-hours. Since one hour is 3600 seconds, one kilowatt-hour is $3.6 times 10^6$ joules.

#example("6.6",title:"A pump with two operating phases",solution:[
During the first hour the energy used is
$ E_1=integral_0^1 (1+2t) dif t=2 "kWh". $
The following two hours use $E_2=3 dot 2=6$ kWh. Total energy is 8 kWh, or 28.8 million joules. At a constant tariff of CHF 0.25 per kWh the energy charge is CHF 2.00.

The peak power of 3 kW multiplied by three hours would give 9 kWh. It would charge the first hour at full power throughout.
])[A pump draws $1+2t$ kW for the first hour, then 3 kW until hour 3. Find the total energy and the charge at the stated illustrative tariff of CHF 0.25 per kWh. Ignore fixed fees.]

#activity([6.6])[A revised tariff charges CHF 0.20 per kWh before hour 2 and CHF 0.35 per kWh thereafter. Split at both the power change and the price change. What is the bill?]

#panel([When two rates are involved])[
A price per unit of energy multiplied by energy per hour gives expenditure per hour. If the price varies with time, accumulate $c(t)P(t) dif t$ over the operating period. A time average of the price gives each hour equal weight even when the consumption differs.
]

#pagebreak(weak:true)
#h3[Production, expenditure and model limits]

A workshop uses glass continuously. Let $p(t)$ and $q(t)$ denote production and use in square metres per hour. For a short interval the inventory changes by approximately $(p(t)-q(t)) Delta t$. Integrating gives the model prediction
$ B(t)=B(0)+integral_0^t (p(u)-q(u)) dif u. $
If the prediction becomes negative, a physical interpretation is needed. Demand might go unmet, be backlogged or be covered from another store.

#example("6.7",title:"Enough production for the day?",solution:[
Inventory is $B(t)=3+integral_0^t (2u-4) dif u=3+t^2-4t$. It reaches its minimum at hour 2, where $B(2)=-1$. The roots are 1 and 3. Even though $B(4)=3$, the model predicts a shortage between hours 1 and 3.

The greatest cumulative deficit is $4$ square metres at hour 2. Starting with 4 instead of 3 would keep the store non-negative throughout.
])[Over four hours the workshop produces $2t$ square metres per hour and needs 4 per hour. It starts with 3 square metres. Can it meet demand immediately throughout the shift?]

#activity([6.7])[Suppose unmet demand is permanently lost and the stock cannot be negative. For how long is the store empty? How much demand is lost and how much stock is left at hour 4?]

#panel([Decide what the model counts])[
A flow is a useful approximation when individual items are small compared with the scale of observation. For a single large pane delivered at a specified time, the inventory jumps. Treat the delivery separately when integrating the other rates.
]

#pagebreak(weak:true)
#h2[Continuous probability distributions]

A sensor records a waiting time $T$ between 0 and 2 minutes. If we record only the half-minute bin containing the reading, there are four possible categories. For a discrete distribution, the probabilities of separate categories add. Suppose the four probabilities in order are $1/16,3/16,5/16,7/16$.

#diagram("bins")

The horizontal coordinate is time in minutes. On the left each bar has height equal to its probability divided by its width. The first height is $(1/16)/(1/2)=1/8$ per minute. On the right, a continuous model uses the density $f(t)=t/2$ for $0<=t<=2$, zero elsewhere.

#example("6.8",title:"Reading probability as area",solution:[
The last two bins have combined probability $5/16+7/16=3/4$. For the continuous model the shaded area is
$ P(1<=T<=2)=integral_1^2 t/2 dif t=1-1/4=3/4. $
Both models agree on this event. The four bin probabilities alone do not specify how the observations are distributed within each bin.
])[Find the probability of a waiting time in the last minute using each diagram.]

#activity([6.8])[Check that the continuous model gives the stated probability in each bin. For the first quarter-minute, compare the area under the first flat bar with the area under the sloping density.]

For a continuous density, including or excluding a single endpoint makes no difference to an integral. In a discrete model a single outcome can have positive probability.

#pagebreak(weak:true)
#h3[What makes a valid density?]

A probability density $f$ must be non-negative and have total integral 1. The probability of an interval is
$ P(a<=X<=b)=integral_a^b f(x) dif x. $
A small interval of width $Delta x$ near a continuity point carries approximately $f(x) Delta x$ probability. The units cancel. A density for a time in minutes has units of inverse minutes. Its height can exceed 1.

#example("6.9",title:"Normalising a proposed model",solution:[
The proposed function is non-negative for $c>=0$. Its total area must satisfy
$ 1=c integral_0^1 x^2 dif x=c/3, $
so $c=3$. The density at 1 is 3. For the upper half of the interval,
$ P(X>=1/2)=integral_(1/2)^1 3x^2 dif x=1-1/8=7/8. $
The probability of $X=1$ is zero because the interval from 1 to 1 has zero width. A large density is compatible with zero probability at that exact point.
])[Let $f(x)=c x^2$ for $0<=x<=1$ and zero elsewhere. Find $c$, the probability of the upper half of the range and the probability of the endpoint 1.]

#activity([6.9])[A proposed density is $g(x)=2x$ on $[-1,1]$ and zero elsewhere. Can multiplication by a constant repair it? Try using $abs(g(x))$ instead and normalise the result.]

#panel([Avoid integrating outside the model])[
For Example 6.9, $P(1/2<=X<=2)$ is still $7/8$. Beyond 1 the density is zero. Always state the interval on which a formula applies.
]

#pagebreak(weak:true)
#h3[What does choosing at random mean?]

Choose a depth uniformly between 0 and 4 metres. Alternatively, choose a point uniformly by area on the parabolic gate and record its depth $H$. The range is the same. Do the two experiments give the same probabilities?

#diagram("sampling")

In each drawing the horizontal coordinate is depth and the shaded part covers the first metre. The scale on the vertical axis is probability per metre.

#example("6.10",title:"Sampling the parabolic gate",solution:[
A uniform depth has density $1/4$ because the four-metre interval must have total probability 1. Hence the first metre has probability $1/4$.

For a point uniform by area, the strip from $h$ to $h+Delta h$ has approximate area $2sqrt(h) Delta h$. Divide by the gate area $32/3$ to obtain
$ f_H(h)=(3sqrt(h))/16, quad 0<=h<=4. $
It is zero elsewhere. The probability in the first metre is
$ integral_0^1 (3sqrt(h))/16 dif h=1/8. $
A point chosen by area is more likely to fall at a depth where the gate is wide.
])[Compare the chances of recording a depth at most one metre under the two sampling rules.]

#activity([6.10])[Verify that the area-based density integrates to 1. Calculate the probability of a point in the deepest metre under both rules. Explain the direction of the difference.]

#pagebreak(weak:true)
#h2[Expectations of continuous random variables]

For a discrete variable taking values $x_i$ with probabilities $p_i$, its *expectation* is the weighted average $sum_i x_i p_i$. With continuous measurements, place each observation in a narrow bin and replace it by a representative value $x_i^*$. The contribution from that bin is approximately
$ x_i^* P(X " in bin " i) approx x_i^* f(x_i^*) Delta x_i. $
As the bins shrink, the sum gives the expectation, or mean,
$ mu=E[X]=integral_(-infinity)^infinity x f(x) dif x, $
provided the absolute first moment is finite. This is the centre-of-mass formula from Section 5 with total mass 1.

#example("6.11",title:"The mean depth of a point on the gate",solution:[
Using the density from Example 6.10,
$ E[H]=3/16 integral_0^4 h^(3/2) dif h
=3/16 dot 2/5 dot 32=12/5 "m". $
Uniform depth sampling would give 2 metres. Uniform area sampling gives the centroid depth, 2.4 metres. The mean gauge pressure over the gate is therefore $9810 dot 2.4=23544$ Pa. Multiplying by the area $32/3$ recovers the force of 251136 N.
])[Calculate the expected depth under uniform area sampling. Use it to check the force calculation in Example 6.4.]

#activity([6.11])[Calculate the mean waiting time under the continuous model $f(t)=t/2$ on $[0,2]$. Then estimate it using the four bin midpoints and probabilities in Example 6.8. Why is the midpoint estimate slightly smaller?]

An expectation describes a probability-weighted average. It need not be the most likely outcome or even a possible individual reading.

#pagebreak(weak:true)
#h3[Measuring variation about the mean]

The signed deviations have average zero, since $E[X-mu]=E[X]-mu=0$. Squaring removes the cancellation. For a variable with finite second moment, its *variance* is
$ "Var"(X)=integral_(-infinity)^infinity (x-mu)^2 f(x) dif x. $
It is the analogue of a moment of inertia about the centre. Expanding the square and using $integral f(x) dif x=1$ over the full range gives
$ "Var"(X)=E[X^2]-2mu E[X]+mu^2=E[X^2]-mu^2. $
Here $E[X^2]=integral x^2 f(x) dif x$ over the range. The *standard deviation* is the square root of the variance and has the original measurement units.

#example("6.12",title:"How much do waiting times vary?",solution:[
The mean is $integral_0^2 t^2/2 dif t=4/3$ minutes. The second moment is
$ E[T^2]=integral_0^2 t^3/2 dif t=2 "min"^2. $
Thus $"Var"(T)=2-16/9=2/9$ square minutes. The standard deviation is $sqrt(2)/3$ minutes, or about 28.3 seconds. The mean is 80 seconds.
])[For the waiting time from Example 6.8, find the variance and express the standard deviation in seconds.]

#activity([6.12])[For a waiting time uniform on $[0,2]$, calculate the mean, variance and standard deviation. Compare its spread with that of Example 6.12. What happens to each variance when time is expressed in seconds?]

#panel([Keep the units consistent])[
A conversion from minutes to seconds multiplies each deviation by 60. Squaring the deviation also squares the conversion factor. This is why a variance and a standard deviation respond differently to a change of units.
]

#pagebreak(weak:true)
#h3[Can a probability distribution have no finite mean?]

For an unbounded range, normalisation alone cannot guarantee a finite mean. For a finite expectation require $integral_(-infinity)^infinity abs(x) f(x) dif x<infinity$. This prevents divergent contributions on opposite tails from being cancelled by an artificial choice of limits.

#diagram("tail")

#example("6.13",title:"Small probabilities at very large values",solution:[
For $b>=1$, the probability accumulated up to $b$ is
$ integral_1^b 1/x^2 dif x=1-1/b -> 1. $
The density is non-negative and normalised. But the first moment accumulated up to $b$ is
$ integral_1^b x dot 1/x^2 dif x=ln b -> infinity. $
Each interval $[a,2a]$ contributes probability $1/(2a)$ and first moment $ln 2$. The bars show the first four contributions. The probabilities halve, yet each new interval adds just as much to the first moment as the preceding one.
])[Test the density $f(x)=1/x^2$ on $[1,infinity)$, zero elsewhere. Does it have a finite mean?]

#activity([6.13])[Consider $g(x)=2/x^3$ for $x>=1$, zero elsewhere. Check normalisation, find its mean and decide whether its variance is finite. Identify the improper integral that settles each question.]

MATH140 develops probability distributions systematically. Here the essential step is deciding which integral must converge for the quantity under discussion.

#pagebreak(weak:true)
#h2(numbered:false)[Summary of Section 6]

#h3(numbered:false)[Identify the small contribution]

Before integrating, describe a short displacement, a narrow strip, a short time interval or a narrow range of outcomes. Decide what is approximately constant across that piece. Multiply by the size of the piece, then add and take the limit.

#align(center,table(columns:(1.15fr,1.25fr,1fr),stroke:none,inset:5pt,fill:(i,j)=>if j==0 or calc.even(j) {rgb("#e4eff9")},
[*Quantity*],[*Contribution*],[*Typical unit*],
[Work],[$F(x) dif x$],[joules],
[Fluid force],[$rho g h w(h) dif h$],[newtons],
[Net volume change],[$(q_"in"-q_"out") dif t$],[litres],
[Energy],[$P(t) dif t$],[kWh for kW and h],
[Probability],[$f(x) dif x$],[dimensionless],
[Mean],[$x f(x) dif x$],[units of $X$],
[Variance],[$(x-mu)^2 f(x) dif x$],[squared units]))

#h3(numbered:false)[Interpret the result]

- Work depends on direction. Pressure depends on depth, while the force also depends on the area exposed.
- Net change must be added to the initial amount. Check capacity and availability throughout the interval.
- A density is non-negative and integrates to one. An interval probability is an area. A finite mean requires a finite absolute first moment, and finite variance requires a finite second moment.

#panel([One gate, two calculations])[
The area-weighted mean depth of a gate is its centroid depth. Multiplying the corresponding pressure by the area gives the total force. Uniform sampling in depth would generally give a different mean.
]

In Section 7 we ask what happens when the rate itself depends on the quantity that is accumulating.

#pagebreak(weak:true)
#h2(numbered:false)[Exercises for Section 6]

State your assumptions and units. Use $g=9.81$ metres per second squared and water density 1000 kilograms per cubic metre.
#set par(leading:0.42em)

#prompt([6.1])[A force $F(x)=6-3x$ newtons acts along a track from 0 to 5 metres. Find the positive and negative contributions and the net work.]

#prompt([6.2])[A spring needs 15 N to hold an extension of 6 cm. Find the work to extend it from 4 to 12 cm and the mean applied force over this interval.]

#prompt([6.3])[A vertical rectangular hatch 1.5 m wide extends from depths 2 to 5 m. Find the resultant water force and check it using the mean depth.]

#prompt([6.4])[A triangular gate has its tip at the waterline and a horizontal base 4 m wide at depth 3 m. Derive its width function and calculate the force.]

#prompt([6.5])[A tank starts with 12 litres and receives a net flow $6-2t$ litres per minute for six minutes. Find the smallest capacity avoiding overflow and the final volume.]

#prompt([6.6])[A machine uses $P(t)=2+t$ kW for three hours. The tariff is CHF 0.30 per kWh for the first hour and CHF 0.15 thereafter. Find energy and cost.]

#prompt([6.7])[An account starts with 50 credits. Income is $4t$ credits per day and expenditure is 12 per day for five days. Find the minimum balance and final balance.]

#prompt([6.8])[Let $f(x)=c(2-x)$ for $0<=x<=2$, zero elsewhere. Normalise it, calculate $P(1/2<X<3/2)$ and find the mean.]

#prompt([6.9])[A point is uniform by area on the triangular gate in Exercise 6.4. Find its depth density, the probability of depth exceeding 2 m and its expected depth.]

#prompt([6.10])[For $f(x)=3x^2$ on $[0,1]$, zero elsewhere, find the mean, variance and standard deviation.]

#prompt([6.11])[A waiting time in minutes has density $f(t)=2e^(-2t)$ for $t>=0$, zero elsewhere. Check normalisation, find $P(T>1)$ and compute the mean.]

#prompt([6.12])[For $p>1$ consider $f(x)=c x^(-p)$ on $[1,infinity)$, zero elsewhere. Find $c$. For which $p$ are the mean and variance finite?]

]
