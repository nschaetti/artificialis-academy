#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": interval, models

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[The Mathematical Meaning of Approximation]
  #h2[Exact values and approximate values]

  On the sensor display, the reading 102 Hz looks quite precise. Yet three different statements about this number are possible. It could be the exact frequency of a signal, a rounded display value or a prediction from a simplified formula. The digits alone do not tell us which.

  #definition("Equality and approximation")[
    Write $u=v$ when two expressions have the same value. Write $u approx v$ to indicate that one value is being used as an approximation to the other. The symbol $approx$ alone specifies neither a tolerance nor a rounding convention.
  ]

  #example("1.1",title:"Where should the equality sign change?",solution:[
    A 2% reduction multiplies the period by 0.98. Assuming the stated inputs are exact, the frequency in hertz is
    $ F=1/(0.01 dot 0.98)=10000/98=5000/49 approx 102.04. $
    Each equality preserves the exact value. The final step rounds to the nearest hundredth. Multiplying back gives $49 dot 102.04=4999.96$, so the decimal cannot equal the fraction.
  ])[Write the sensor calculation as a chain of equalities and approximations. Check whether 102.04 is exact.]

  #activity([1.1])[A second instrument emits 120 pulses per second. Its period decreases by exactly 5%. Find the exact new frequency as a fraction, then report it to two decimal places. Is the rounded answer high or low?]

  #panel([Exact within a model])[
    An exact solution of an equation can still describe a real instrument imperfectly. Our calculation assumes a perfectly regular pulse train and an exactly known period. Measurement uncertainty is a separate source of error.
  ]

  #pagebreak(weak:true)
  #h3[Decimals, fractions and rounding]

  A terminating decimal represents a rational number exactly. For instance, $0.125=125/1000=1/8$. An infinite repeating decimal can also specify an exact number when the repetition is stated. The finite display $0.3333$ is different from $0.overline(3)$, which denotes a 3 repeated forever.

  #example("1.2",title:"A small difference exposed by subtraction",solution:[
    Write $d=0.overline(3)$. Then $10d-d=3$, so $d=1/3$. For the four-place display,
    $ 1/3-0.3333=1/3-3333/10000=1/30000. $
    The fraction gives the exact difference. Replacing both numbers by the same short decimal before subtracting would hide it.
  ])[Find the exact gap between one third and the decimal 0.3333.]

  #activity([1.2])[A calculator shows 1.4142 for $sqrt(2)$. Square the displayed value exactly to decide which is larger. Without finding more digits, explain why $sqrt(2)$ itself is an exact answer.]

  #h3[What does the last digit promise?]

  If a number is correctly rounded to the nearest 0.01, the rounding error has magnitude at most 0.005. Truncating instead simply discards digits. For a positive number truncated to hundredths the discarded part lies in $[0,0.01)$.

  For example, $2/3$ rounds to 0.67 but truncates to 0.66. The rounding error has magnitude $1/300$ and the truncation error has magnitude $1/150$. Both displays have two digits after the decimal point.

  #pagebreak(weak:true)
  #h2[Measuring approximation quality]

  A prediction of 102 Hz misses the true sensor frequency by about 0.04 Hz. Was the prediction above or below the target? We keep the sign until we know which question we want to answer.

  #definition("Signed and absolute error")[
    Let $Q$ be the exact quantity and $P$ the approximation. Throughout this unit the *signed error* is $E=Q-P$ and the *absolute error* is $abs(E)=abs(Q-P)$. A positive signed error means that the approximation is too low. Absolute error has the same units as $Q$.
  ]

  #example("1.3",title:"Checking the engineer's prediction",solution:[
    Work with the exact fraction until the last step. In hertz,
    $ E=5000/49-102=(5000-4998)/49=2/49. $
    The prediction is low. Its absolute error is about 0.04082 Hz. It satisfies a tolerance of 0.05 Hz but exceeds a tolerance of 0.01 Hz.
  ])[Find the signed and absolute errors of 102 Hz. Test the result against two absolute tolerances, 0.05 Hz and 0.01 Hz.]

  #activity([1.3])[For the same exact frequency compare predictions of 102.04 Hz and 102.05 Hz. Find each signed error as a fraction. Which predictions meet an absolute tolerance of 0.001 Hz?]

  #panel([A convention worth checking])[
    In a measurement report the error may instead be defined as reading minus reference. This reverses the sign of $E$. The absolute error is unchanged. Here $Q=P+E$, so the signed error is exactly the correction to add to the prediction.
  ]

  #pagebreak(weak:true)
  #h3[Measuring error relative to the quantity]

  A one-metre error may be small compared with a railway journey and enormous compared with the length of a workbench. To compare errors across different scales, divide by the magnitude of the reference quantity.

  #definition("Relative error")[
    For $Q!=0$, the *relative error* is
    $ (abs(Q-P))/(abs(Q)). $
    Express both quantities in the same units before dividing. The units cancel. Multiply the ratio by 100 to give the numerical percentage.
  ]

  #example("1.4",title:"A percentage of what?",solution:[
    Using the result from Example 1.3, the relative frequency error is
    $ (2/49)/(5000/49)=2/5000=0.0004=0.04%. $
    The 2% figure describes the change in the input period. The 0.04% figure measures how far the predicted output is from the exact output. The two percentages answer different questions.
  ])[Find the percentage error of the 102 Hz estimate. How does it differ from the 2% in the question?]

  #activity([1.4])[Two distance estimates each have absolute error 2 cm. The exact distances are 50 cm and 5 km. Express each error as a percentage of the true distance. What happens to the ratios if all lengths are converted to metres?]

  #h3[At or near zero]

  For $Q=0$ relative error is undefined, even for a perfect prediction. When $Q$ is small, a modest absolute discrepancy can produce a large percentage. Predicting 0.002 V instead of 0.001 V gives an absolute error of 0.001 V and a relative error of 100%. A voltage tolerance may be more useful near zero.

  #pagebreak(weak:true)
  #h3[From an error bound to an interval]

  An exact error requires the true value. A useful *error bound* can often be obtained without knowing that value exactly. If $abs(Q-P)<=B$ for some $B>=0$, then
  $ P-B<=Q<=P+B. $
  Conversely, every value in this interval satisfies the bound.

  #interval

  #example("1.5",title:"Reading a tolerance band",solution:[
    The allowed interval extends from 101.99 to 102.01 Hz. The reference value 102.006 Hz lies inside. The signed error is $+0.006$ Hz and the absolute error is 0.006 Hz. The limit 0.01 Hz is the largest permitted discrepancy.
  ])[A separate calibration test uses a reported value of 102 Hz and a tolerance of 0.01 Hz. Does a reference value of 102.006 Hz pass?]

  #activity([1.5])[Suppose $1.4142<sqrt(2)<1.4143$. Use the midpoint of this interval as an estimate. Give an absolute error bound and then a relative error bound using only the interval endpoints.]

  #panel([A bound on the rounded result])[
    Suppose a model gives $P$ with error at most 0.004 Hz and printing replaces $P$ by $D$ with error at most 0.005 Hz. By the triangle inequality,
    $ abs(Q-D)<=abs(Q-P)+abs(P-D)<=0.009 "Hz". $
    The errors may partly cancel, but this guarantee does not rely on cancellation.
  ]

  #pagebreak(weak:true)
  #h3[One input or a whole interval?]

  A laboratory may test an approximation at the standard setting while a controller uses it at every setting in a range. A bound for that whole range is stronger than a test at a few selected inputs.

  #example("1.6",title:"An interval-wide guarantee",solution:[
    Subtract the tangent from the exact area.
    $ x^2-(4+4(x-2))=(x-2)^2. $
    At $x=2$ the error is zero. Throughout $[1.9,2.1]$ we have $abs(x-2)<=0.1$, so the absolute error is at most 0.01. Both endpoints attain it. On $[1,3]$ the largest absolute error rises to 1. Over $RR$ there is no finite upper bound.
  ])[Compare $x^2$ with its tangent $4+4(x-2)$ near 2, on a wider interval and over the whole real line.]

  #activity([1.6])[A square has side length $x$ metres. Using the same tangent at 2, determine the largest interval centred on 2 that guarantees an absolute area error at most 0.0025 m². Would checking only the centre justify that interval?]

  #panel([Local and global accuracy])[
    A *local* approximation describes behaviour near a chosen input. A *global* claim covers the entire specified domain. Name the domain when making a global claim. In the example the estimate has a useful uniform bound on a small interval and unbounded error over the real line.
  ]

  A plot can suggest a range to investigate. A guarantee requires an argument covering every point of that range, such as the squared-error identity above or a maximum calculation using Unit 3.

  #pagebreak(weak:true)
  #h2[Local behaviour of functions]

  To study a function near a chosen input $a$, write
  $ x=a+h, quad h=x-a. $
  We call $a$ the *centre* or *expansion point* and $h$ the *increment*. The centre stays fixed while $h$ varies. In calculations, a nearby centre where values and derivatives are simple can save considerable work.

  #example("1.7",title:"Two centres for one target",solution:[
    At a positive centre $a$ the tangent estimate is
    $ sqrt(a+h) approx sqrt(a)+h/(2sqrt(a)). $
    With $a=25$ the step is $0.2$ and the estimate is $5.02$. With $a=16$ the step is $9.2$ and the estimate is $4+9.2/8=5.15$.

    We can compare these without computing the target. Squaring the smaller estimate gives $25.2004>25.2$. Both estimates are high, so the smaller one is closer.
  ])[Estimate $sqrt(25.2)$ from the centres 25 and 16. Which gives the smaller error?]

  #activity([1.7])[Estimate $sqrt(24.8)$ using $a=25$. What is the sign of $h$? Square your estimate to decide whether it lies above or below the target. Compare the direction of the error with Example 1.7.]

  #h3[Small relative to which scale?]

  A period change of 0.2 ms represents 2% of a 10 ms period but 20% of a 1 ms period. For the sensor, it is convenient to measure the decrease as a fraction of the original period. The input $h$ in $1/(1-h)$ then has no units. Its centre $h=0$ represents an unchanged period.

  #pagebreak(weak:true)
  #h3[Comparing changes close to the centre]

  For the sensor let $F(h)=1/(1-h)$, where $h<1$ so the period remains positive. The original frequency corresponds to the factor $F(0)=1$. Compare this with two simple models, the constant 1 and the line $1+h$.

  #models

  #example("1.8",title:"Equal heights, different slopes",solution:[
    At zero all three values equal 1. The derivative of $F$ is $1/(1-h)^2$, giving slope 1 at zero. The line matches this slope, while the constant has slope zero. At $h=0.1$ the exact factor is $10/9$. The constant misses by $1/9$, whereas the line misses by $1/90$.
  ])[Which model reproduces the first change away from zero? Compare the absolute errors at a 10% reduction in period.]

  #activity([1.8])[Now let the period increase by 10%, so $h=-0.1$. Calculate $F(h)$ and both signed errors. Which model changes from an underestimate to an overestimate when $h$ changes sign?]

  The height comparison at zero cannot distinguish the models. Comparing the slopes reveals which one also captures the initial response.

  #pagebreak(weak:true)
  #h2[Polynomial approximation]

  A polynomial in the increment $h$ combines a finite number of powers of $h$. The first few terms have particularly simple roles. A constant sets the height at the centre, a linear term sets the slope and a quadratic term allows the graph to bend.

  #definition("Constant and linear models")[
    Near $x=a$, write $x=a+h$. For a differentiable function $f$, the constant and tangent models are
    $ P_0(h)=f(a), quad P_1(h)=f(a)+f'(a)h. $
    The subscript gives the highest power allowed in the model. If a coefficient is zero, the actual degree may be lower.
  ]

  #example("1.9",title:"A controller that reuses its coefficients",solution:[
    For $f(x)=x^3$ and $a=2$ we obtain $P_0(h)=8$ and $P_1(h)=8+12h$. At $x=2.01$, $h=0.01$, so the predictions are 8 and 8.12. The exact value is 8.120601. The linear model leaves an error of 0.000601.

    Expanding $(2+h)^3$ shows exactly where this comes from. The omitted terms are $6h^2+h^3$.
  ])[Construct both models of $x^3$ near 2. Use them to estimate $2.01^3$ and account for the error.]

  #activity([1.9])[Construct $P_0$ and $P_1$ for $f(x)=x^2$ at $a=0$. Compare them at $h=0.1$. Which extra power of $h$ would recover the true value for every input?]

  When the same centre is used repeatedly, its coefficients can be calculated once. Each new input then needs only the increment and a short sequence of arithmetic operations.

  #pagebreak(weak:true)
  #h3[An exact way to measure what was left out]

  For the sensor factor we can find the error without long division. Multiply the proposed polynomial by $1-h$ and see what remains.
  $ (1-h)(1+h+h^2)=1-h^3. $
  Since $h<1$, division by $1-h$ is valid. Moving the missing term to the other side gives the exact identity
  $ 1/(1-h)=1+h+h^2+h^3/(1-h). $
  The polynomial $P_2(h)=1+h+h^2$ contains three terms. The last fraction in the identity is the *remainder*, the signed error of this finite model.

  #example("1.10",title:"Checking the calibration tolerance",solution:[
    At $h=0.02$ the prediction in hertz is
    $ 100P_2(0.02)=100(1+0.02+0.0004)=102.04. $
    Its signed error is
    $ 100 (0.02)^3/(1-0.02)=1/1225 "Hz" approx 0.000816 "Hz". $
    The prediction is below the true value and meets the 0.01 Hz requirement. The identity gives this guarantee without evaluating the true frequency as a long decimal.
  ])[Does the quadratic prediction meet the calibration requirement in the introduction?]

  #activity([1.10])[A different setting has $h=-0.02$. Calculate the quadratic prediction in hertz and use the remainder to determine the sign and magnitude of its error. Does the same tolerance hold?]

  #panel([A finite calculation])[
    The identity follows by multiplying two finite polynomials. It is valid for every $h!=1$ algebraically. No convergence of an infinite series has been assumed. The physical model separately requires $h<1$.
  ]

  #pagebreak(weak:true)
  #h3[How much does another term improve accuracy?]

  Repeating the same multiplication for the constant and linear models gives the first two rows below. Since $F(h)>0$ on the physical domain, divide the absolute error by $F(h)=1/(1-h)$ to obtain the last column.

  #align(center,table(columns:3,align:center,stroke:none,inset:6pt,
    fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
    [Model],[Signed error],[Relative error],
    [$1$],[$h/(1-h)$],[$abs(h)$],
    [$1+h$],[$h^2/(1-h)$],[$abs(h)^2$],
    [$1+h+h^2$],[$h^3/(1-h)$],[$abs(h)^3$]))

  #example("1.11",title:"Selecting the least expensive model",solution:[
    At $abs(h)<=0.05$, the worst relative errors of the three models are $0.05$, $0.0025$ and $0.000125$. As percentages these are 5%, 0.25% and 0.0125%. Each bound is attained at the ends of the interval. Only the quadratic model meets a 0.1% requirement throughout.
  ])[Choose the lowest degree among these three models that guarantees relative error at most 0.1% for period changes up to 5% in either direction.]

  #activity([1.11])[For a relative tolerance of 1%, find the largest allowed value of $abs(h)$ for each of the three models. Express the results as percentages of the original period.]

  #h3[When an extra term hurts]

  At $h=-2$ the period triples and $F(-2)=1/3$. The relative errors are 2, 4 and 8. Each new term makes this prediction worse. For this family each new power multiplies the preceding relative error by $abs(h)$. Improvement requires $0<abs(h)<1$. At the centre all three models are exact.

  #pagebreak(weak:true)
  #h3[Returning to the exponential]

  The reciprocal model let us write its remainder exactly. For other functions it may be easier to compare errors through limits. Unit 3 gave
  $ lim_(h -> 0) (e^h-1-h)/h^2=1/2. $
  This means that $h^2/2$ describes the leading error of the line. Subtracting this correction from the error gives
  $ lim_(h -> 0) (e^h-(1+h+h^2/2))/h^2=0. $

  #example("1.12",title:"A numerical check at two scales",solution:[
    Compare $e^h$ with $P_1=1+h$ and $P_2=1+h+h^2/2$. Using extra digits before rounding gives
    #align(center,table(columns:3,stroke:none,align:center,inset:5pt,
      fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
      [$h$],[Absolute error of $P_1$],[Absolute error of $P_2$],
      [0.1],[0.00517092],[0.00017092],
      [0.05],[0.00127110],[0.00002110]))
    Halving the step divides the first error by about 4.07 and the second by about 8.10. The second column agrees with a leading error proportional to $h^2$. The last column suggests a cubic error, but two observations cannot prove that pattern.
  ])[How do the two errors change when the positive step is halved from 0.1 to 0.05?]

  #activity([1.12])[In Unit 3 we found that $(ln(1+h)-h)/h^2 -> -1/2$ as $h -> 0$. Suggest a polynomial of degree two for $ln(1+h)$. Show that its signed error divided by $h^2$ tends to zero. State the real domain of the original function.]

  Section 2 will connect the quadratic coefficient to the second derivative. Later we will use Taylor's theorem to obtain explicit error bounds.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  State the exact quantity, approximation, error measure and required tolerance. Distinguish a check at one input from a guarantee on an interval. Write $x=a+h$ to separate the centre from the step. A finite polynomial captures selected features near the centre. The remainder tells us how much the model leaves out.

  #h2(numbered:false)[Exercises for Section 1]

  #prompt([1.1])[A signal has period 0.03 s. Write its frequency exactly and rounded to two decimal places. Find the signed error of the rounded result.]

  #prompt([1.2])[Compare $22/7$ and 3.14 as estimates of $pi$. Use $3.14159<pi<3.14160$ to decide which is closer and whether each is high or low.]

  #prompt([1.3])[A model predicts 498 g for a true mass of 500 g. Find the signed, absolute and percentage errors. Repeat in kilograms.]

  #prompt([1.4])[A computation gives 7.846 with a guaranteed absolute error at most 0.003. Give the possible interval of true values. If the display reads 7.85, what is the largest possible absolute display error?]

  #prompt([1.5])[A reference quantity lies in $[79,81]$. For the estimate 80, determine the greatest possible absolute and relative errors. Where is each attained?]

  #prompt([1.6])[For $f(x)=x^2$ centred at 3, construct the constant and linear models. Find the largest symmetric interval on which the linear absolute error is at most 0.04.]

  #prompt([1.7])[Estimate $sqrt(8.9)$ using a tangent at 9. Decide the sign of the error by squaring your estimate.]

  #prompt([1.8])[For $F(h)=1/(1-h)$, calculate the three polynomial predictions and their relative errors at $h=0.2$.]

  #prompt([1.9])[Find the maximum absolute error of $1+h+h^2$ as a model of $1/(1-h)$ on $[-0.1,0.1]$. Prove that your bound is attained.]

  #prompt([1.10])[Use multiplication to obtain an exact remainder for $1+h+h^2+h^3$ as an approximation to $1/(1-h)$. Does it guarantee relative error at most 0.01% on $[-0.1,0.1]$?]
]
