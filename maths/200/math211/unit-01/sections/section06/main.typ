#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Partial derivatives]

At a weather station, pressure falls as you travel east and rises as you travel north. A colleague asks, “How fast is the pressure changing here?” You have at least two useful answers, even with the time fixed.

In Section 3 we cut a surface with vertical planes to obtain ordinary curves. We can now use the derivative from MATH110 on each of those curves. The first decision is which coordinate to change.

#h2[Move one coordinate at a time]

Let $P(x,y)$ be the pressure in hectopascals at a point $x$ kilometres east and $y$ kilometres north of a reference station. Start at $(a,b)$. After a signed eastward step $h$, you are at $(a+h,b)$. The average pressure change per kilometre over that step is
$ (P(a+h,b)-P(a,b))/h. $
A negative $h$ takes you west. The denominator also changes sign, so the quotient still measures change relative to increasing $x$.

If the quotient approaches a finite limit as $h$ approaches zero from both sides, we call it the *partial derivative with respect to* $x$. For a scalar function $f$ we write
$ f_x(a,b) = (partial f)/(partial x)(a,b)
  = lim_(h -> 0) (f(a+h,b)-f(a,b))/h. $
Holding the first coordinate fixed instead gives
$ f_y(a,b) = (partial f)/(partial y)(a,b)
  = lim_(h -> 0) (f(a,b+h)-f(a,b))/h. $
Read $partial$ as “partial”. The subscript identifies the input that varies. We use two-sided derivatives here, so the relevant short coordinate segment must lie in the domain.

#block(breakable:false)[
#example("6.1",title:"A first reading of the notation",solution:[
  The pressure at the station is $1012-6+2=1008$ hPa. Direct substitution gives $P(3+h,2)=1008-2h$. Subtracting 1008 and dividing by $h!=0$ leaves $-2$. For the second coordinate, $P(3,2+h)=1008+h$ gives the quotient 1. Both quotients are constant, so their limits are $-2$ and 1 hPa/km respectively.
])[Return to $P(x,y)=1012-2x+y$ from Section 2. Find $P_x(3,2)$ and $P_y(3,2)$ from the definitions.]
]

#activity("6.1")[For the same pressure field, start at $(3,2)$ and take $h=-0.5$ along the first coordinate. Compute the new pressure, the change and the signed quotient. Why is the quotient negative even though the pressure has risen?]

#h2[From secants to tangent lines]

A curved surface usually gives different average rates for different step sizes. Consider
$ f(x,y)=x^2+x y-y^2, quad f(1,2)=-1. $
Imagine walking east or north from the same point. Use $h$ to measure the signed distance along whichever axis you choose. Expanding the two profiles gives
$ f(1+h,2) &= (1+h)^2+2(1+h)-4 = -1+4h+h^2, \
  f(1,2+h) &= 1+(2+h)-(2+h)^2 = -1-3h-h^2. $

#diagram(image("../../figures/tangent-profiles.svg",width:99%),[Two profiles through the same graph point. The dashed lines are tangent at step zero. Both panels use the same scales.])

#block(breakable:false)[
#example("6.2",title:"Two slopes at one point",solution:[
  Subtract the common starting height $-1$ and divide by $h$. Along the first profile the secant slope is $(4h+h^2)/h=4+h$. Along the second it is $(-3h-h^2)/h=-3-h$. Their limits are 4 and $-3$.

  The tangent lines pass through $(h,z)=(0,-1)$, so they have equations $z=-1+4h$ and $z=-1-3h$. To express the first in the original coordinates use $h=x-1$ and $y=2$.
])[Find the two partial derivatives at $(1,2)$ and the tangent lines in the profile diagrams.]
]

The first tangent predicts $-0.6$ at $h=0.1$. The profile gives $-0.59$. The difference is $h^2=0.01$. Halving the step divides this error by four for this particular quadratic.

#activity("6.2")[Use the second tangent to predict $f(1,1.8)$. Find the exact value and the signed error, defined as actual minus predicted. Which curve lies above the other near the point of contact?]

#h2[Calculating partial derivatives as functions]

Instead of choosing a point first, freeze $y$ at an arbitrary value $b$. The first profile becomes $x^2+b x-b^2$. Its derivative is $2x+b$. Putting the letter $y$ back gives $f_x(x,y)=2x+y$. In the other profile $x$ is constant, so $f_y(x,y)=x-2y$. At $(1,2)$ these formulas recover 4 and $-3$.

The term $x y$ deserves attention. Its derivative with respect to $x$ is $y$, just as the derivative of $7x$ is 7. A fixed factor remains as a coefficient. Only a term that is entirely independent of the varying input differentiates to zero.

#block(breakable:false)[
#example("6.3",title:"An adjustable signal",solution:[
  When differentiating in $t$, keep $A$ and $omega$ fixed. The inner argument $omega t$ has derivative $omega$, giving
  $ S_t=A omega cos(omega t). $
  When varying $A$, the sine is a fixed coefficient. When varying $omega$, the inner argument has derivative $t$. Hence
  $ S_A=sin(omega t), quad S_omega=A t cos(omega t). $
  At $t=0$ every choice of frequency gives the same signal value, so $S_omega=0$ there. The time derivative at that instant is $A omega$.
])[A signal has the form $S(t,A,omega)=A sin(omega t)$. Differentiate it with respect to each input. Compare changing time with changing angular frequency at $t=0$.]
]

For a function of $n$ inputs, $partial f/partial x_i$ varies coordinate $i$ while keeping the other $n-1$ fixed. If $e_i$ is the vector with a 1 in slot $i$ and zeros elsewhere, the definition becomes
$ (partial f)/(partial x_i)(a) = lim_(h -> 0) (f(a+h e_i)-f(a))/h. $
For instance, $(2,3,5)+h e_2=(2,3+h,5)$. This notation will help us replace the coordinate vector by a more general direction in Section 7.

#activity("6.3")[Let $L(a,b,c)=(a b+c)^2$. Find all three partial derivatives before substituting $(2,-1,5)$. Check the derivative with respect to $b$ by differentiating the single-variable profile $L(2,b,5)$.]

#h2[Interpreting sensitivity and units]

The units of a partial derivative are the output units divided by the units of the input being varied. If the inputs have different units, comparing the numerical sizes of two derivatives can be misleading. To compare two proposed adjustments, first turn each rate into a predicted change in the output.

#block(breakable:false)[
#example("6.4",title:"Which adjustment saves more energy?",solution:[
  Energy in kilowatt-hours is $E(P,t)=P t$. At $P=2$ kW and $t=3$ hours,
  $ E_P=t=3 "h", quad E_t=P=2 "kW". $
  The first rate is 3 kWh per kilowatt. The second is 2 kWh per hour. A reduction of $0.2$ kW at fixed time saves $3 times 0.2=0.6$ kWh. A reduction of 20 minutes, or $1/3$ hour, at fixed power saves $2/3$ kWh. Shortening the run saves slightly more.
])[A heater draws a constant 2 kW for three hours. Compare reducing the power by 0.2 kW with shortening the run by 20 minutes. Make only one adjustment at a time.]
]

These predictions are exact because each coordinate profile of $P t$ is a straight line. For a curved profile we generally use a local approximation,
$ f(a+h,b)-f(a,b) approx f_x(a,b) h. $
The derivative describes a rate at the starting point. The finite change also depends on how far you move. If both coordinates change, neither of the two single-coordinate profiles describes the entire move.

#activity("6.4")[Express the heater model using time $m$ in minutes, so $E(P,m)=P m/60$. Find $E_m$ at $P=2$. Repeat the calculation for a 20-minute reduction. Which quantities changed when you switched units?]

A final check is to ask whether the fixed quantities can really stay fixed. If a controller automatically extends the run whenever power falls, the fixed-time calculation describes a different experiment from the one the controller performs.

#pagebreak(weak:true)
#h2[Estimating slopes from a grid]

A field team often has readings instead of a formula. The diagram gives pressure at nine stations at a single instant. The centre is the reference point. Adjacent columns are 2 km apart, whereas adjacent rows are 1 km apart.

#diagram(image("../../figures/pressure-grid.svg",width:90%),[Pressure in hPa. The horizontal and vertical pairs give two different baselines through the central station.])

#block(breakable:false)[
#example("6.5",title:"Calculating centred differences",solution:[
  For the eastward rate, subtract the western reading from the eastern reading. The total distance is 4 km. For the northward rate, subtract the southern reading from the northern reading over 2 km.
  $ P_x(0,0) &approx (999.0-1001.4)/4 = -0.6 "hPa/km", \
    P_y(0,0) &approx (1000.8-999.6)/2 = 0.6 "hPa/km". $
  The second rate is positive because the map places increasing $y$ upwards. Reading the rows from top to bottom would reverse its sign.
])[Estimate the two partial derivatives at the centre of the grid.]
]

For a horizontal step $h>0$, the *centred difference* is
$ (P(a+h,b)-P(a-h,b))/(2h). $
It is the average of the forward and backward quotients. If the partial derivative exists, both quotients tend to it as $h$ shrinks. A single grid gives estimates at a fixed spacing. It cannot establish existence of a derivative.

#activity("6.5")[Compute the forward and backward eastward quotients separately at the central station. Check their average. If each pressure reading can be wrong by up to 0.1 hPa, bound the error in the centred eastward estimate due to measurement alone.]

#pagebreak(weak:true)
#h2[What can two partial derivatives miss?]

Suppose both coordinate profiles are flat through a point. You might expect the surface to be nearly flat around it. In fact, the function can even fail to be continuous there.

#block(breakable:false)[
#example("6.6",title:"Two flat profiles and a missing limit",solution:[
  Both coordinate axes give zero everywhere. In particular,
  $ (f(h,0)-f(0,0))/h=0, quad (f(0,h)-f(0,0))/h=0 $
  for every $h!=0$. Both partial derivatives exist and equal zero.

  On the diagonal $f(t,t)=t^2/(2t^2)=1/2$ whenever $t!=0$. These values stay half a unit away from $f(0,0)$ however small the step. Hence the function is discontinuous at the origin.
])[Set $f(0,0)=0$ and $f(x,y)=(x y)/(x^2+y^2)$ elsewhere. Use the definitions to find both partial derivatives at the origin. Is the function continuous there?]
]

#diagram(image("../../figures/axis-test.svg",width:96%),[The two coordinate profiles agree everywhere. The diagonal profile has a hole at height one half and an assigned value of zero at the origin.])

#activity("6.6")[Consider $g(x,y)=abs(x)+y^2$. Explain why it is continuous at the origin. Use both signed steps to investigate $g_x(0,0)$ and calculate $g_y(0,0)$. Which converse does this example rule out?]

A partial derivative tests one coordinate line. Continuity tests the whole neighbourhood. In the next section we will ask what a traveller measures along an arbitrary straight route, and when the coordinate rates are enough to predict that reading.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]
- To find a partial derivative, change one input and keep the others fixed. The result is the slope of the corresponding profile.
- Differentiate before substituting the value of the varying coordinate. Keep fixed factors as coefficients.
- Multiply a rate by a proposed step to estimate an output change. Check units and signs.
- For a centred difference, divide by the full distance between the two measurement points.
- Existence of both partial derivatives at a point does not guarantee continuity there. Continuity alone does not guarantee either derivative.

#h2(numbered:false)[Exercises]
#prompt("6.1")[Use the limit definitions to find both partial derivatives of $f(x,y)=x^2 y+3y$ at $(2,-1)$. Check by deriving formulas at a general point.]
#prompt("6.2")[For $z=x^2+x y-y^2$ at $(1,2)$, write the two tangent lines as triples parametrised by the step $h$. Identify the fixed coordinate in each case.]
#prompt("6.3")[Find the partial derivatives of $F(x,y)=e^(x y)+ln(x+2y)$ on its real domain. Evaluate them at $(1,0)$.]
#prompt("6.4")[The volume of a cylinder is $V(r,h)=pi r^2 h$. At radius 3 cm and height 10 cm, estimate the increase from adding 0.1 cm to the radius alone. Compare with the exact change. Explain the sign of the error.]
#prompt("6.5")[A model predicts $a x+b$ for a fixed input $x$. The squared error for target $t$ is $E(a,b)=(a x+b-t)^2$. Find $E_a$ and $E_b$ for $x=3$, $t=8$, $a=2$, $b=1$. Which way should $b$ move to reduce the error locally?]
#prompt("6.6")[At $x=-2,0,2$ km on one east–west line, the pressures are 1003, 1000 and 999 hPa. Compute the centred slope at zero. Find a quadratic $P(x)=a x^2+b x+c$ fitting the data and compare $P'(0)$ with your estimate.]
#prompt("6.7")[At the origin, the centred quotient for the first coordinate of $f(x,y)=abs(x)+2y$ is zero for every positive step. Does $f_x(0,0)$ exist? Explain the danger of using centred estimates alone.]
#prompt("6.8")[Define $q(0,0)=0$ and $q(x,y)=(x^2 y)/(x^4+y^2)$ elsewhere. Find both partial derivatives at the origin. Check continuity along every straight line through the origin and then test $y=x^2$.]
