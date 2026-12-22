#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": comparison

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Linear and Quadratic Approximations]
  #h2[First-order approximation]

  In Section 1 we found a polynomial for the sensor by multiplying out a product. How could we find one for a function such as $ln x$, where that trick gives us no obvious starting point?

  Imagine that a laboratory supplies just two numbers, a reading $f(a)$ and a rate of change $f'(a)$. Write the new input as $x=a+h$. A line $A+B h$ passes through the known reading when $A=f(a)$. Its slope agrees with the measured rate when $B=f'(a)$. These two requirements determine the line uniquely.

  #definition("First-order approximation")[
    If $f$ is differentiable at $a$, its linear model in the displacement $h$ is
    $ P_1(h)=f(a)+f'(a)h. $
    In the original coordinate the tangent has equation $y=f(a)+f'(a)(x-a)$. The predicted change in the output is $f'(a)h$.
  ]

  #example("2.1",title:"A change and a reading",solution:[
    The displacement is $h=19.7-20=-0.3$ °C. The predicted voltage change is $(-0.08)(-0.3)=0.024$ V. Adding this to the original voltage gives 2.424 V. Cooling raises the voltage because the slope is negative.
  ])[At 20 °C a probe reads 2.4 V and its response has slope $-0.08$ V per degree Celsius. Estimate the change and the reading at 19.7 °C.]

  #activity([2.1])[The same probe is warmed to 20.5 °C. Estimate the voltage. Write the tangent as a function of temperature $T$ and check its value at 20 °C.]

  #pagebreak(weak:true)
  #h3[What makes the tangent special?]

  Many lines pass through the same point. To distinguish them, divide the signed error of a candidate line by the step. For $h != 0$,
  $ (f(a+h)-(f(a)+B h))/h = (f(a+h)-f(a))/h - B. $
  By the definition of the derivative, the right side tends to $f'(a)-B$. Only the tangent makes this limit zero. Thus for the tangent error $E_1(h)=f(a+h)-P_1(h)$,
  $ lim_(h -> 0) abs(E_1(h))/abs(h)=0. $

  This says more than convergence of the prediction to $f(a)$. The error becomes small even when measured in units of the step.

  #example("2.2",title:"Two lines through the same point",solution:[
    Expanding gives $(2+h)^2=4+4h+h^2$. Both lines have the right height. The signed errors are $h+h^2$ and $h^2$. Divide by $h$ to obtain $1+h$ and $h$. Their limits are 1 and 0. Only the second line captures the first-order change.
  ])[Compare $4+3h$ and $4+4h$ as models for $(2+h)^2$ near $h=0$.]

  #activity([2.2])[For $(1+h)^3$ try the line $1+B h$. Expand the cube, divide the error by $h$ and find the only slope for which the result tends to zero.]

  #panel([A corner at the centre])[
    For $f(x)=abs(x)$ at zero the quotient $abs(h)/h$ is 1 on the right and $-1$ on the left. No single choice of $B$ can cancel both. Sketch the graph and draw the two one-sided lines.
  ]

  #pagebreak(weak:true)
  #h2[Applications of linear approximation]

  #h3[Choosing a convenient centre]

  For a root, look for a nearby perfect power. At a positive centre $a$, differentiating $x^p$ gives
  $ (a+h)^p approx a^p+p a^(p-1) h. $
  An alternative is to factor out $a^p$ and work with the fractional change $u=h/a$. The same formula becomes $a^p(1+p u)$. This form makes the scale of the change visible.

  #example("2.3",title:"Taking a cube root",solution:[
    Choose $a=8$ and $h=0.12$. The function $x^(1/3)$ has slope $1/(3 x^(2/3))$, which is $1/12$ at 8. Hence
    $ root(3,8.12) approx 2+0.12/12=2.01. $
    Cubing gives $2.01^3=8.120601$. Since cubing preserves order, the prediction is slightly high.
  ])[Estimate $root(3,8.12)$ and check the direction of the error without a root key.]

  #activity([2.3])[Use a centre of 16 to estimate $sqrt(15.84)$. Square the prediction to test it. Then use $u=-0.01$ in the fractional-change formula and compare.]

  #panel([Choosing between possible centres])[
    For $root(3,8.12)$ we could also start at 1. The tangent there would give $1+7.12/3 approx 3.37$. We already know this is too large since $8.12<27$. At 8 the fractional step is only $0.12/8=0.015$. A convenient centre should also be close to the target on the scale of the problem.
  ]

  #pagebreak(weak:true)
  #h3[Sensitivity to input changes]

  If a sensor measures a radius, how accurately can we infer a volume? The derivative measures output change per unit of input. To compare percentages instead, divide the predicted change by the original output. For $a != 0$ and $f(a) != 0$ this gives
  $ (f(a+h)-f(a))/f(a) approx (a f'(a))/f(a) dot h/a. $
  The first factor is the *relative sensitivity* at $a$. It tells us how a small fractional input change is amplified, reduced or reversed. For $f(x)=k x^p$ with $x>0$ and $k != 0$, the factor simplifies to $p$.


  #example("2.4",title:"From radius to volume",solution:[
    For $V(r)=4 pi r^3/3$, dividing $V'(r)h$ by $V(r)$ gives $3h/r$. A 1% radius increase therefore predicts a 3% volume increase. The exact fraction is $1.01^3-1=0.030301$, or 3.0301%.
  ])[How does a 1% increase in the radius of a sphere affect its volume?]

  #activity([2.4])[A disc has radius 50 mm with a possible deviation of 0.2 mm either way. Estimate the largest percentage change in area. Check the prediction at 50.2 mm. Is the estimate a guaranteed upper bound?]

  #panel([Checking an engineering tolerance])[
    Suppose a sphere must remain within 3% of its nominal volume. Example 2.4 shows that allowing a 1% increase in radius would exceed that limit. To find the exact upper limit solve $(1+u)^3<=1.03$ for the fractional increase $u$. This gives $u<=root(3,1.03)-1 approx 0.009902$. Keep the exact expression when deciding whether a proposed setting passes.
  ]

  #pagebreak(weak:true)
  #h3[Angles and the size of a step]

  For $f(x)=sin x$ the slope at $a$ is $cos a$ when angles are in radians. In a question stated in degrees, convert the change to radians before using the slope. A step of one degree is only $pi/180$ radians.

  #example("2.5",title:"One degree past a known angle",solution:[
    Take $a=pi/6$ and $h=pi/180$. The value and slope at the centre are $1/2$ and $sqrt(3)/2$. We obtain
    $ sin(31 degree) approx 1/2+sqrt(3)/2 dot pi/180 approx 0.515115. $
    The sine curve is concave down between these angles, so its tangent lies above it. A calculator gives about 0.515038.
  ])[Estimate $sin(31 degree)$ using the tangent at $30 degree$. Predict whether the estimate is high or low.]

  #activity([2.5])[Use $cos(60 degree)$ to estimate $cos(59 degree)$. Explain the sign of each factor in the predicted change. Why does the result agree with Example 2.5?]

  #h3[Exponential and logarithmic changes]

  #example("2.6",title:"Reversing a small change",solution:[
    At zero the exponential has value 1 and slope 1. At 1 the natural logarithm has value 0 and slope 1. Thus $e^h approx 1+h$ and $ln(1+h) approx h$. The estimates are 1.03 and 0.03. The exponential bends upwards, so the first estimate is low. The logarithm bends downwards, so the second is high.
  ])[Estimate $e^(0.03)$ and $ln(1.03)$ by using the tangent to each function at a convenient centre.]

  #activity([2.6])[Estimate $e^(-0.04)$ and $ln(0.96)$. Decide whether the directions of the two errors reverse when the step becomes negative. Explain using concavity.]

  #pagebreak(weak:true)
  #h2[Second-order approximation]

  At the top of a ball's flight the vertical velocity is zero. A tangent model predicts no change in height. Yet the ball drops on either side of the highest point. What information did the tangent omit?

  Let $P_2(h)=A+B h+C h^2$. Matching the value and slope at $h=0$ again gives $A=f(a)$ and $B=f'(a)$. We can now require the slope to change at the correct rate. Differentiate twice with respect to $h$.
  $ P_2'(h)=B+2C h, quad P_2''(h)=2C. $
  To obtain $P_2''(0)=f''(a)$ we must choose $C=f''(a)/2$. The factor of two comes from differentiating the square.

  #definition("Second-order approximation")[
    For a function twice differentiable at $a$, the unique polynomial of degree at most two matching its value and first two derivatives there is
    $ P_2(h)=f(a)+f'(a)h+f''(a)/2 h^2. $
    The sign of the last coefficient determines which way the parabola opens when that coefficient is nonzero.
  ]

  #example("2.7",title:"At the highest point",solution:[
    Measure time $h$ in seconds from the peak. The position, velocity and acceleration give
    $ P_2(h)=12+0h-9.8/2 h^2=12-4.9h^2. $
    At $h=plus.minus 0.2$ the height is 11.804 m. Under constant acceleration this quadratic is exact. The tangent misses the entire 0.196 m drop.
  ])[A ball reaches 12 m with zero vertical velocity. Assume constant vertical acceleration of $-9.8$ m/s². Find the heights 0.2 s before and after the peak.]

  #activity([2.7])[At $t=3$ a moving particle has position 5 m, velocity 2 m/s and acceleration $-6$ m/s². Write its quadratic position model. Estimate the positions at 2.9 s and 3.1 s. Which term has the same effect on both sides?]

  #pagebreak(weak:true)
  #h3[Recovering the sensor model]

  The sensor frequency factor is $F(h)=1/(1-h)$ for $h<1$. Earlier we discovered its quadratic model by algebra. We can now predict all three coefficients before calculating any error.

  #example("2.8",title:"A coefficient from a derivative",solution:[
    Differentiating gives $F'(h)=(1-h)^(-2)$ and $F''(h)=2(1-h)^(-3)$. At zero these give 1 and 2, while $F(0)=1$. Thus
    $ P_2(h)=1+h+2/2 h^2=1+h+h^2. $
    Multiplying by $1-h$ gives $1-h^3$. Subtraction from the exact factor then gives $E_2(h)=h^3/(1-h)$, as in Section 1.
  ])[Construct the quadratic model at zero by matching derivatives. Check the result by multiplication.]

  #activity([2.8])[Repeat the calculation for $G(h)=1/(1+h)$ at zero. Which coefficient changes sign? Find the exact signed error by multiplying by $1+h$.]

  #h3[How small is the remaining error?]

  Suppose $f$ is twice continuously differentiable near $a$. Put $E_2(h)=f(a+h)-P_2(h)$. Both $E_2(0)$ and $E_2'(0)$ vanish. Applying l'Hôpital's rule to the first quotient below gives
  $ lim_(h->0) E_2(h)/h^2
    = lim_(h->0) (f'(a+h)-f'(a)-f''(a)h)/(2h) = 0. $
  The last limit follows from the definition of $f''(a)$. In the sensor example we can see this directly since $E_2(h)/h^2=h/(1-h)$.

  #panel([A useful distinction])[
    A limit describes what happens as the step shrinks. To certify a tolerance at a specified step, we still need an error bound or an exact remainder.
    For a quick check, divide the error from Activity 2.8 by $h^2$. You should obtain $-h/(1+h)$, which tends to zero from opposite sides as the sign of $h$ changes.
  ]

  #pagebreak(weak:true)
  #h2[Comparing approximation orders]

  #h3[Reading the gaps between curves]

  The graph shows the frequency factor and three models centred at zero. At a fixed $h$, read the vertical distance from a model to the blue curve. This distance is the absolute error in the factor.

  #comparison

  #example("2.9",title:"From the graph to a calculation",solution:[
    At $h=0.4$ the true factor is $5/3$. The predictions are 1, 1.4 and 1.56. Their absolute errors are approximately 0.6667, 0.2667 and 0.1067. The quadratic is closest, but its error still exceeds 0.1. At a base frequency of 100 Hz this means a discrepancy of more than 10 Hz.
  ])[Rank the models at $h=0.4$. Does the best one have absolute error below 0.1 in the factor?]

  #activity([2.9])[At $h=-0.4$, read off which models are above the blue curve. Check by calculating all three signed errors. Is the ranking by absolute error the same?]

  #pagebreak(weak:true)
  #h3[When does the extra term help?]

  For a twice continuously differentiable function, subtracting the linear model leaves
  $ E_1(h)=f''(a)/2 h^2+E_2(h). $
  Divide by $h^2$. If $f''(a) != 0$, the scaled linear error tends to a nonzero number while the scaled quadratic error tends to zero. Consequently $abs(E_2(h))/abs(E_1(h)) -> 0$. The quadratic wins for all sufficiently small nonzero steps. How small depends on the function.

  #example("2.10",title:"A tangent that wins away from the centre",solution:[
    At zero the value, slope and second derivative are 1, 1 and 2. Thus $P_1=1+h$ and $P_2=1+h+h^2$. Subtracting gives
    $ E_1=h^2(1-4h), quad E_2=-4h^3. $
    At $h=0.01$ the magnitudes are 0.000096 and 0.000004. At $h=1/4$ the linear error vanishes while the quadratic error is $-1/16$. Here the square and cube cancel in the original function.
  ])[Compare the two models for $f(h)=1+h+h^2-4h^3$ at zero, first at $h=0.01$ and then at $h=1/4$.]

  #activity([2.10])[For the function in Example 2.10 find every positive step for which the quadratic model is more accurate. Divide the inequality by $h^2$ and compare $4h$ with $abs(1-4h)$.]

  #panel([When the correction vanishes])[
    For $sin h$ at zero the second derivative is zero. Both models give $h$. Matching one more derivative can leave the polynomial unchanged. In Section 3 we will see how the next derivative supplies the missing term.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 2]

  Choose a centre $a$ with known values and set $h=x-a$. The tangent predicts a change $f'(a)h$. Add $f''(a)h^2/2$ to match the rate at which the slope changes. For a smooth function this reduces the error near the centre if $f''(a) != 0$. At a particular input, check the actual errors or use a bound.

  #h2(numbered:false)[Exercises for Section 2]

  #prompt([2.1])[Given $f(4)=7$ and $f'(4)=-3$, write the tangent in terms of $x$. Estimate the change and the value at 3.96.]

  #prompt([2.2])[For $f(x)=1/x$ at 2, find the slope $B$ for which the signed error of $1/2+B h$ divided by $h$ tends to zero. Simplify the quotient directly.]

  #prompt([2.3])[Estimate $root(3,26.73)$ using a tangent at 27. Decide whether the estimate is high or low.]

  #prompt([2.4])[Use a tangent at $45 degree$ to estimate $sin(44 degree)$. Give the answer in terms of $pi$ and then to four decimal places.]

  #prompt([2.5])[A fixed distance is travelled at a speed 2% below plan. Estimate the percentage increase in travel time and compare it with the exact increase.]

  #prompt([2.6])[Construct the quadratic model for $ln x$ at 1. Estimate $ln(1.08)$ and compare the linear and quadratic errors using $ln(1.08) approx 0.07696104$.]

  #prompt([2.7])[Find the quadratic model of $sqrt(x)$ at 4. Estimate $sqrt(4.16)$. Square both predictions to compare the linear and quadratic models with the target.]

  #prompt([2.8])[For $f(x)=x^3$ at 2 find the three models of orders 0, 1 and 2. Evaluate their signed errors at $h=-0.1$.]

  #prompt([2.9])[For $f(h)=e^h$ at zero, determine the quadratic model. Use the scaled quadratic error limit to find the limit of $(e^h-1-h)/h^2$ as $h -> 0$.]

  #prompt([2.10])[For $f(h)=1+h-2h^2+5h^3$ centred at zero, find the positive step at which the first- and second-order errors have equal magnitude. Which model wins on each side?]
]
