#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": rate-plot

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Applications of Local Approximation]
  #h2[Approximating scientific relationships]

  A designer replaces a sine by an angle. An engineer replaces a reciprocal by a line. How can either decide whether the simpler calculation is good enough? Start with the quantity that matters to the user of the model, including its units and the largest acceptable error.

  Consider a rigid arm of length $L$ pivoted at one end. When the arm turns through an angle $theta$ from the downward vertical, its tip moves horizontally by $s=L sin theta$. Near zero we can use $s approx L theta$ with the angle measured in radians.

  #example("7.1",title:"How small must the angle be?",solution:[
    The order-two sine polynomial at zero is simply $theta$. Since the third derivative has magnitude at most 1, Taylor's theorem gives
    $ abs(L sin theta-L theta) <= L abs(theta)^3/6. $
    For $L=600$ mm and a tolerance of 0.1 mm we require $100 abs(theta)^3<=0.1$. Thus $abs(theta)<=0.1$ radian, about $5.73 degree$, is sufficient. At the positive endpoint the linear model gives 60 mm. The actual displacement is between 59.9 and 60 mm because $sin theta<=theta$ there.
  ])[For a 600 mm arm, find an interval of angles on which the linear model is guaranteed accurate to within 0.1 mm.]

  #activity([7.1])[Double the arm length while keeping the same tolerance. Find the new certified angular radius. Would halving the original angular radius be necessary?]

  #panel([A small change needs a scale])[
    An angle of 0.1 radian gives the same fractional discrepancy for any positive length, but the absolute discrepancy doubles when the length doubles. A useful approximation domain depends on what is being measured.
  ]

  #pagebreak(weak:true)
  #h2[Linearising mathematical models]

  An instrument often operates near a chosen reference input $a$. If $y=f(x)$ and $u=x-a$, then
  $ y approx f(a)+f'(a)u. $
  This is an *affine model* in $u$, a constant plus a linear term. In terms of the output departure $v=y-f(a)$ the relation becomes $v approx f'(a)u$. The slope converts units of input change into units of output change.

  #example("7.2",title:"Calibrating a period sensor",solution:[
    Write the period $T$ in milliseconds. The frequency in hertz is $f(T)=1000/T$. At 10 ms we have $f(10)=100$ and $f'(10)=-1000/10^2=-10$ Hz per millisecond. Thus
    $ f(10+u) approx 100-10u. $
    A decrease of 0.2 ms means $u=-0.2$. The predicted frequency is 102 Hz. The negative slope explains why shortening the period increases the frequency.
  ])[Return to the sensor at the beginning of this unit. Derive a calibration line in milliseconds and predict the reading at 9.8 ms.]

  #activity([7.2])[Repeat the calculation at 20 ms. Estimate the frequency at 19.8 ms. Why does the same decrease in period produce a smaller predicted change?]

  #h3[Changing the input coordinate]

  In Section 1 the symbol $h$ denoted a fractional *decrease*. Here $u$ is a signed change measured in milliseconds. At the 10 ms reference, $h=-u/10$, so $100-10u=100(1+h)$. Both descriptions give the same line. The different slopes reflect the choice of units and direction.

  #pagebreak(weak:true)
  #h3[Predicting the next adjustment]

  Suppose a controller measures the fractional frequency error $F(h)-1$, where $F(h)=1/(1-h)$. At each step it subtracts a multiple of this measured error from the current fractional period decrease. With gain $k>0$ the new value is
  $ h_"new"=G(h)=h-k(F(h)-1)=h-k h/(1-h). $
  At $h=0$ the controller makes no change. Such a state is called a *fixed point*. Near zero the linearised update is $h_"new" approx (1-k)h$ because $G(0)=0$ and $G'(0)=1-k$.

  #example("7.3",title:"A correction that crosses the target",solution:[
    For $k=1.5$ the multiplier is $-0.5$. The linear model predicts a step from 0.02 to $-0.01$. The exact update gives
    $ 0.02-1.5 dot 0.02/0.98 approx -0.010612. $
    The sign changes and the magnitude decreases. The next small correction should cross the target again. With $k=0.5$ the multiplier would be positive and the linear prediction would stay on the original side.
  ])[Compare the linear and exact updates for $h=0.02$ and $k=1.5$. Interpret the sign of the result.]

  #activity([7.3])[Set $k=1$. What does the linear model predict? Simplify the exact update and evaluate it at $h=0.02$. Does the controller reach zero in one step?]

  #panel([From one step to a sequence])[
    If $abs(1-k)<1$, continuity of $G'$ gives a small interval around zero where $abs(G')<=q<1$. The Mean Value Theorem then gives $abs(G(h))<=q abs(h)$. Repeating shrinks the deviation. This local argument gives no guarantee for a starting state close to the singularity at 1.
  ]

  #pagebreak(weak:true)
  #h2[Quadratic approximations in optimisation]

  Suppose we want to minimise a cost $J(x)$. At a stationary point $a$ the tangent is horizontal, so it predicts the same cost on both sides. If $J$ has three continuous derivatives nearby, Taylor's theorem gives
  $ J(a+u)-J(a)=J''(a)/2 u^2+O(u^3). $
  Dividing by $u^2$ gives a limit of $J''(a)/2$. When this limit is positive, the cost rises on both sides for sufficiently small nonzero steps. A negative limit gives a local maximum.

  #example("7.4",title:"The cost of a setting error",solution:[
    At $u=0$ the first derivative vanishes and the second derivative is 8. The predicted increase is $4u^2$, equal to 0.04 at either setting. The actual increases are
    $ 4(0.1)^2+(0.1)^3=0.041, $
    $ 4(-0.1)^2+(-0.1)^3=0.039. $
    The cubic term explains the asymmetry. The centre is a strict local minimum, yet at $u=-5$ the increase is $100-125=-25$. On a domain containing that setting the minimum at zero cannot be global.
  ])[A cost is $J(u)=50+4u^2+u^3$. Use the quadratic model at zero to compare setting errors of $plus.minus 0.1$. Check against the exact cost.]

  #activity([7.4])[For $J(u)=10+9u^2+2u^3$ find the largest symmetric radius for which the quadratic model predicts an increase of at most 0.09. Does the exact cost meet this limit at both endpoints?]

  #panel([When the second derivative vanishes])[
    At zero, $u^4$, $-u^4$ and $u^3$ share the same zero quadratic model. Their graphs have a minimum, a maximum and neither respectively. A flat quadratic model leaves the classification open.
  ]

  #pagebreak(weak:true)
  #h3[Using a parabola to choose a step]

  Away from a stationary point, keep the slope as well as the curvature. At a current setting $a$ the local model is
  $ Q(u)=J(a)+J'(a)u+J''(a)/2 u^2. $
  If $J''(a)>0$, the minimum of this parabola occurs where $Q'(u)=0$. The proposed step is
  $ u_"min" = - (J'(a))/(J''(a)). $
  This is Newton's method from Unit 3 applied to the equation $J'(x)=0$. The step minimises the model. Check what happens to the original cost.

  #example("7.5",title:"A promising step that goes too far",solution:[
    The derivatives are $J'(x)=e^x-3$ and $J''(x)=e^x$. At zero the model is $1-2u+u^2/2$, with minimum at $u=2$. It predicts a decrease from 1 to $-1$. In fact
    $ J(2)=e^2-6 approx 1.389. $
    The full step increases the cost. Halving it gives $J(1)=e-3 approx -0.282$, a genuine improvement. The actual minimiser solves $e^x=3$, so $x=ln 3 approx 1.099$.
  ])[For $J(x)=e^x-3x$, start at zero. Test the step proposed by the quadratic model, then try half that step.]

  #activity([7.5])[For the same objective start at $a=1$. Compute the proposed step, the new setting and the new cost. Compare with $J(1)$ and explain why the parabola has a minimum.]

  A practical algorithm can test a proposed step against the objective and shorten it when necessary. In several variables the analogous calculation uses first and second partial derivatives, a topic for later courses.

  #pagebreak(weak:true)
  #h2[Taylor approximation in computational science]

  A simulation may evaluate the same nonlinear expression at millions of nearby inputs. Before replacing it by a polynomial, specify the input range and the error allowed in the final output. We will use a simple model of a signal travelling through a material. Its transmitted amplitude is $A(z)=80e^(-z)$ in millivolts, with dimensionless attenuation parameter $0<=z<=0.1$.

  #example("7.6",title:"An error budget in millivolts",solution:[
    Every derivative of $e^(-z)$ has magnitude at most 1 on this interval. Multiplying the Taylor bound by 80 converts it into millivolts. For the quadratic and cubic the respective bounds are
    $ 80(0.1)^3/6 approx 0.01333, quad 80(0.1)^4/24 approx 0.000333. $
    The cubic meets the tolerance. The quadratic bound is inconclusive. Evaluate the cubic in nested form as
    $ 80(1-z(1-z(1/2-z/6))). $
    At $z=0.1$ this gives approximately 72.38667 mV.
  ])[Choose between the quadratic and cubic Maclaurin models using a truncation tolerance of 0.001 mV. Write the chosen model for efficient evaluation.]

  #activity([7.6])[The simulation now admits $0<=z<=0.2$. Find the first order certified by the same bound for 0.001 mV. Check the previous order as well.]

  #panel([Before changing the implementation])[
    Test the polynomial against a reference implementation at the endpoints and at interior values. Check the input range at run time and provide a method for values outside it. Measure the time on the target hardware. A polynomial with a proven truncation bound may still incur rounding error, and a library function may already be fast.
  ]

  #pagebreak(weak:true)
  #h3[Returning to the calibration decision]

  The question at the beginning of Unit 4 concerned a 100 Hz sensor whose period fell by 2%. We now need a method that works for every fractional decrease $h$ with $abs(h)<=0.02$, including negative values. The instrument displays readings to the nearest hundredth of a hertz.

  #example("7.7",title:"Certifying the displayed reading",solution:[
    For the exact frequency $100/(1-h)$, the linear prediction at $h=0.02$ is 102 Hz. Its error is $100(0.02)^2/0.98 approx 0.04082$ Hz. It already fails at that endpoint.

    For the quadratic $P(h)=100(1+h+h^2)$, multiplication by $1-h$ gives the exact signed remainder $100h^3/(1-h)$. Hence, uniformly over the range,
    $ abs(R_2)<=100(0.02)^3/0.98 < 0.000817 " Hz". $
    Rounding to the nearest 0.01 Hz adds at most 0.005 Hz. The total discrepancy is below 0.005817 Hz, inside tolerance. At the original setting the display reads 102.04 Hz.
  ])[Which of the linear and quadratic models can guarantee a displayed absolute error below 0.01 Hz throughout the range? Assume exact inputs and exact evaluation before display rounding.]

  #activity([7.7])[Suppose the implementation contributes at most 0.002 Hz of additional error before rounding. Does the guarantee survive? Can the same calculation certify a tighter tolerance of 0.007 Hz?]

  #panel([What the certificate covers])[
    The bound compares the displayed frequency with the model evaluated at the supplied input. A period measurement can itself be inaccurate. To include that effect, use a derivative bound on the interval of possible true inputs.
  ]

  #pagebreak(weak:true)
  #h2[Course synthesis]

  The same function can connect the four units of MATH110. Consider the sensor frequency $f(T)=1000/T$ on positive periods in milliseconds. We will use a limit to construct a derivative, the derivative to describe the whole curve and a local model to predict a reading.

  #example("7.8",title:"One function through four units",solution:[
    *Unit 1.* For $u != 0$ with $T+u>0$, combine the fractions before taking the limit.
    $ (f(T+u)-f(T))/u = -1000/(T(T+u)) -> -1000/T^2. $
    The denominator tends to a nonzero value because $T>0$.

    *Unit 2.* The limit gives a new function $f'(T)=-1000/T^2$. Its value at 10 is $-10$ Hz per millisecond. Differentiating again gives $f''(T)=2000/T^3$.

    *Unit 3.* The first derivative is negative throughout the domain, so the Mean Value Theorem makes $f$ strictly decreasing. The positive second derivative makes the graph concave up. Its tangent underestimates the frequency away from the point of contact.

    *Unit 4.* At 10 the second derivative is 2. The local model is $100-10u+u^2$. At $u=-0.2$ it gives $102.04$ Hz, precisely the prediction we certified on the previous page.
  ])[Starting from the difference quotient, explain why the linear prediction is low and recover the quadratic correction at 10 ms.]

  #activity([7.8])[Repeat the four steps for the area $A(r)=pi r^2$ of a disc with $r>0$. Find the derivative from its definition, describe the graph and construct the quadratic model at $r=3$. What is its remainder?]

  The distinction between a derivative at one point and a derivative known on an interval is central. A single slope gives local information. A sign condition throughout an interval can establish a global comparison on that interval.

  #pagebreak(weak:true)
  #h2[Preparing for integral calculus]

  #h3[Reconstructing a quantity from its rate]

  A frequency measures cycles per second. Suppose $N(t)$ records accumulated cycles, including the fractional part of the current cycle. Now $t$ is time in seconds. The instantaneous frequency is $N'(t)$. If a sensor supplies that rate at every time, can we recover $N(t)$?

  #example("7.9",title:"What a rate cannot tell us",solution:[
    Differentiating $100t+t^2$ gives $100+2t$. Adding a constant changes none of the rates. If $N(0)=12$, the function
    $ N(t)=12+100t+t^2 $
    has both the required rate and the correct initial value. At $t=4$ the counter reads 428 cycles. The increase over these four seconds is $428-12=416$ cycles.
  ])[A counter has rate $N'(t)=100+2t$ for $0<=t<=4$. Check the proposed model $100t+t^2$ by differentiation. Adjust it to fit an initial reading of 12 cycles and find the final reading.]

  #activity([7.9])[Another counter has the same rate but starts at 35 cycles. Find its reading at 4 s. How much do the counters differ at any time? Compare the increases over the interval.]

  #panel([Why one initial value is enough])[
    If two functions have the same derivative throughout an interval, their difference has derivative zero. By the Mean Value Theorem the difference is constant. One shared value forces that constant to be zero. This explains both the freedom to choose the initial reading and the uniqueness once it is fixed.
  ]

  Finding a function with a prescribed derivative is one of the main questions of MATH111. A second question arises when we want only the total change over an interval.

  #pagebreak(weak:true)
  #h3[From readings to accumulated change]

  A rate of 100 cycles per second sustained for two seconds contributes 200 cycles. For a changing rate, a rectangle with width equal to elapsed time and height equal to one sampled rate estimates the contribution. The graph uses the rate from Example 7.9 and one-second intervals. The vertical scale starts at 98 to show the changes in rate.

  #rate-plot

  #example("7.10",title:"Bracketing a total",solution:[
    The rate increases throughout each second. The left endpoints give the lower estimate
    $ (100+102+104+106) dot 1=412 " cycles". $
    The right endpoints give the upper estimate
    $ (102+104+106+108) dot 1=420 " cycles". $
    The true increase of 416 cycles lies between them. On each interval the Mean Value Theorem expresses the actual change as its duration times a rate somewhere inside, justifying both bounds.
  ])[Use the four one-second intervals to bound the total increase from time 0 to time 4. Check against Example 7.9.]

  #activity([7.10])[Use eight half-second intervals instead. Find the lower and upper totals. How does the gap compare with the one-second calculation? Explain why the duration factor matters.]

  MATH111 will ask how these accumulated estimates behave as the time intervals shrink, and why their limiting value is tied to a function whose derivative is the given rate.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 7]

  Choose a reference point, state the units and test a local model over the required range. A slope predicts a small change. Curvature helps assess the prediction and select a step in optimisation. Derivative information across an interval also connects local rates to total changes.

  #h2(numbered:false)[Exercises for Section 7]

  #prompt([7.1])[An arm of length 1.5 m turns through at most 0.08 radian from vertical. Bound the error in the linear horizontal displacement in millimetres. Is 0.15 mm guaranteed?]

  #prompt([7.2])[Linearise $f(T)=1000/T$ at 8 ms. Predict the frequency at 8.08 ms. Find the exact signed error and explain its sign.]

  #prompt([7.3])[For the controller $G(h)=h-k h/(1-h)$ find all positive gains with $abs(G'(0))<1$. Which give a negative linear multiplier? What can this strict test conclude at $k=2$?]

  #prompt([7.4])[A cost is $J(u)=20+5u^2-4u^3$. Classify zero and compare the exact and quadratic costs at $u=0.2$. Is zero a global minimum on $[-2,2]$?]

  #prompt([7.5])[For $J(x)=x^4+2x^2-4x$ compute the quadratic model at zero and its proposed minimising step. Test the step against the actual cost. Is the new point stationary?]

  #prompt([7.6])[For $50e^(-z)$ with $0<=z<=0.1$, bound the cubic truncation error. If final rounding adds at most 0.0005, can we guarantee a total error below 0.001?]

  #prompt([7.7])[For $abs(h)<=0.03$ compare the exact remainder bounds of the quadratic and cubic models for $100/(1-h)$. Which can certify an error below 0.001 Hz before rounding?]

  #prompt([7.8])[A reported period and its true value both lie in $[9,11]$ ms and differ by at most 0.001 ms. Use the Mean Value Theorem to bound the induced frequency error.]

  #prompt([7.9])[A position has velocity $v(t)=6-2t$ in m/s. Verify $6t-t^2$ by differentiation and adjust it to start at 5 m. When is the position greatest on $[0,5]$?]

  #prompt([7.10])[The rate of a counter is $20+3t$ cycles per second. Bound its increase from 0 to 2 s using four equal time steps. Check using the derivative of $20t+1.5t^2$.]
]
