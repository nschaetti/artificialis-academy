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
  #h1(new-page:false)[Numerical Integration]
  #h2[Why numerical integration is necessary]

  How much water does the laboratory pump deliver in its first minute? The first programme in the introduction gives a flow rate $r(t)=e^(-t^2)$ in litres per minute. The volume in litres is
  $ V=integral_0^1 e^(-t^2) dif t. $
  This function has no elementary antiderivative. We can still evaluate the rate at any chosen time. A numerical integration rule, also called a *quadrature rule*, combines a finite number of such values to estimate the integral.

  Now imagine that the formula is unavailable. A sensor reports only these rounded readings.

  #readings(6,[$t$ (min)],[0],[0.25],[0.50],[0.75],[1],
    [Rate],[1.000],[0.939],[0.779],[0.570],[0.368])

  #example("6.1",title:"Turning readings into a volume",solution:[
    Each reading covers a quarter of a minute. The estimate is
    $ 0.25(1.000+0.939+0.779+0.570)=0.822 " L". $
    The reading at one minute has no time left to cover. Multiplying a rate by a duration gives the correct unit of volume.
  ])[Assume that each reading remains valid until the next measurement. Estimate the volume delivered.]

  #activity([6.1])[Suppose instead that each reading describes the preceding quarter minute. Calculate the new estimate. Could the table alone rule out a short burst of flow between readings?]

  With a formula we can request more values at a computational cost. With a fixed record we must state what we assume between observations. Extra decimal places cannot recover an unobserved event.

  #pagebreak(weak:true)
  #h2[Rectangle and midpoint methods]

  Split $[a,b]$ into $n$ equal subintervals of width $h=(b-a)/n$. The nodes are $x_i=a+i h$ for $i=0,...,n$. Write $y_i=f(x_i)$. On each strip replace the function by a constant height. The signed area of the strip is that height multiplied by $h$.

  #pair("left","right",[Left endpoints],[Right endpoints])

  The orange curve shows the pump rate. The dots mark the selected heights. Summing the blue rectangles gives
  $ L_n=h sum_(i=0)^(n-1) y_i, quad R_n=h sum_(i=1)^n y_i. $

  #example("6.2",title:"How far apart are the estimates?",solution:[
    All interior heights cancel in the difference. Hence
    $ L_n-R_n=h(y_0-y_n)=1/4(1-e^(-1)) approx 0.15803. $
    The rate decreases on the entire interval. Every left rectangle covers its strip and every right rectangle fits inside it. Thus $R_n<=V<=L_n$.
  ])[Find the gap between the endpoint estimates without summing either list. Use the pump formula with $n=4$.]

  #activity([6.2])[How many equal strips guarantee a gap of at most 0.01 litre? What happens to the inequalities for an increasing function?]

  For a function that rises and falls, equal endpoint sums can still both be wrong. The gap formula uses just two values of the function.

  #pagebreak(weak:true)
  #h3[Sampling halfway across each strip]

  Choosing the centre of a strip gives the midpoint rule
  $ M_n=h sum_(i=0)^(n-1) f(x_i+h/2). $
  On a straight line the two triangular discrepancies on either side of the midpoint have equal areas and opposite signs. This explains why the rule integrates every linear function exactly.

  #pair("mid","trap",[Midpoint rectangles],[Joining adjacent readings])

  Compare the four new sample times on the left with the five original nodes on the right. We will use the right drawing in the next subsection.

  #example("6.3",title:"Measuring an error exactly",solution:[
    The endpoint rules give $L_2=1/8$ and $R_2=5/8$. The midpoint rule gives
    $ M_2=1/2 ((1/4)^2+(3/4)^2)=5/16. $
    Its absolute error is $1/3-5/16=1/48$. The endpoint errors are $5/24$ and $7/24$, respectively.
  ])[Approximate $I=integral_0^1 x^2 dif x$ with two strips using left, right and midpoint heights. Compare with $I=1/3$.]

  #activity([6.3])[Which midpoint estimate on $[0,1]$ can you form using just the readings at 0.25 and 0.75? Calculate it. Which four readings would you need for $M_4$?]

  

  #pagebreak(weak:true)
  #h2[The trapezoidal rule]

  In the right drawing on the preceding page, each straight segment connects two consecutive samples. Its average height is the mean of the two endpoint heights. For a strip starting at $x_i$, the area is therefore
  $ h/2 (y_i+y_(i+1)). $
  This is also the integral of the linear function $y_i+(y_(i+1)-y_i)(x-x_i)/h$ over that strip. Adding the strips shows why the interior samples count twice.
  $ T_n=h/2 (y_0+2y_1+...+2y_(n-1)+y_n). $
  Equivalently, $T_n=(L_n+R_n)/2$. This last identity holds for any function sampled on the same uniform grid.

  #example("6.4",title:"Using every reading",solution:[
    The weighted sum gives
    $ T_4=0.25(1.000/2+0.939+0.779+0.570+0.368/2) $
    which equals $0.743$ litres. The mean of 0.822 and 0.664 gives the same result. Using the formula at full precision gives approximately 0.742984 litres.
  ])[Apply the composite trapezoidal rule to the five rounded sensor readings. Check your answer using the two estimates from the opening page.]

  #activity([6.4])[A sensor records 2, 6 and 4 litres per minute at times 0, 1 and 3 minutes. Join neighbouring samples by straight lines and estimate the volume. Why is a common width inappropriate?]

   #panel([Irregular observations])[For ordered times $t_i$, multiply each endpoint average by its own duration $t_(i+1)-t_i$. This is often the first calculation to try with an experimental record.]

  #pagebreak(weak:true)
  #h3[Reading the sign of an error]

  Let $I$ denote the exact integral and $Q$ an estimate. We will use the signed error $Q-I$, so a positive sign means an overestimate.

  When $f''(x)>=0$ on a strip, its graph is convex. The chord lies above the graph and the tangent at the midpoint lies below it. Integrating the chord gives the trapezoidal estimate. Integrating the tangent gives exactly the midpoint estimate because its slope term cancels.

  If the whole interval is convex, $M_n<=I<=T_n$. For a concave function the inequalities reverse.

  #example("6.5",title:"Two bounds from curvature",solution:[
    Here $f''=2$. We already have $M_2=5/16$. The trapezoidal estimate is $(1/8+5/8)/2=3/8$, giving
    $ 5/16<=1/3<=3/8. $
    The signed errors are $-1/48$ and $1/24$. The trapezoidal error in this example is twice as large in magnitude.
  ])[Bracket $integral_0^1 x^2 dif x$ using $M_2$ and $T_2$. How large are the signed errors?]

  #activity([6.5])[Differentiate $r(t)=e^(-t^2)$ twice. Locate the change of curvature in the first minute. Can the same argument certify $T_4$ as a lower bound for the whole minute?]

  Monotonicity and curvature answer different questions. The pump rate decreases throughout the minute even though its curvature changes sign.

  #pagebreak(weak:true)
  #h2[Simpson's rule]

  A quadratic curve can follow a bend. Take three equally spaced nodes $m-h,m,m+h$ with heights $A,B,C$. Use the scaled coordinate $u=(x-m)/h$, so the nodes become $-1,0,1$.

  #pair("line","quad",[One chord],[Quadratic through three samples])

  Write the interpolating polynomial as $q(u)=B+d u+c u^2$. The two outer samples give $A=B-d+c$ and $C=B+d+c$, hence $c=(A+C-2B)/2$. The odd term integrates to zero. Since $dif x=h dif u$,
  $ h integral_(-1)^1 q(u) dif u=h(2B+(2c)/3)=h/3 (A+4B+C). $

  #example("6.6",title:"One panel spans two subintervals",solution:[
    The spacing is $h=0.5$, half the panel width. Thus
    $ S_2=1/6(1+4e^(-1/4)+e^(-1)) approx 0.747180. $
    The middle reading carries four times the weight of either endpoint.
  ])[Apply this formula to the pump using the exact rates at 0, 0.5 and 1 minute.]

  #activity([6.6])[Apply the same rule to $x^3$ on $[0,2]$. Why does it work exactly even though the interpolating polynomial is quadratic? Expand $(1+u)^3$ about the midpoint.]

  

  #pagebreak(weak:true)
  #h3[Assembling the panels]

  For $n=4$ the first panel uses nodes 0, 1, 2 and the second uses 2, 3, 4. The shared endpoint contributes once to each panel. Adding gives
  $ S_4=h/3 (y_0+4y_1+2y_2+4y_3+y_4). $
  Each new panel adds two subintervals. For any positive even $n$, the composite rule is
  $ S_n=h/3 (y_0+4 sum_(i " odd") y_i+2 sum_(i " even") y_i+y_n), $
  where both sums include only interior indices $1<=i<=n-1$.

  #readings(6,[Index],[0],[1],[2],[3],[4],
    [Weight],[1],[4],[2],[4],[1],
    [Rate],[1.000],[0.939],[0.779],[0.570],[0.368])

  #example("6.7",title:"Working with rounded observations",solution:[
    The common factor is $0.25/3=1/12$. The weighted sum is $1+4(0.939)+2(0.779)+4(0.570)+0.368=8.962$. Dividing by 12 gives about 0.746833 litres. Using unrounded samples gives 0.746855 litres.
  ])[Use the table to estimate the volume. Compare with the result from the rate formula.]

  #activity([6.7])[A file contains eight equally spaced readings, including both ends. Can you apply the composite rule to the entire record? Suggest a way to use all the data without inventing a reading.]

   #panel([A quick check on the weights])[For a constant rate of 1 the weighted sum for four subintervals is 12. Multiplying by $h/3$ gives $4h$, exactly the length of the interval.]

  #pagebreak(weak:true)
  #h2[Approximation errors]

  Why do midpoint errors shrink faster than endpoint errors? On one strip of width $h$ centred at $m$, put $s=x-m$. For a sufficiently smooth function the Taylor expansion starts with
  $ f(m+s) approx f(m)+s f'(m)+s^2/2 f''(m). $
  Integration from $-h/2$ to $h/2$ cancels the linear term. The constant gives the midpoint rule. Since the integral of $s^2$ is $h^3/12$, the first correction to the midpoint area is $h^3 f''(m)/24$.

  This is a *local* correction. Across the interval there are $n=(b-a)/h$ strips. Adding $n$ errors of size proportional to $h^3$ gives an overall error of order $h^2$.

  #example("6.8",title:"From one strip to the entire interval",solution:[
    The Taylor polynomial is exact and the second derivative is 2. Each rectangle misses $h^3/12$. Since $h=1/n$,
    $ M_n-I=-n h^3/12=-1/(12n^2). $
    With two strips this gives $-1/48$, as in Example 6.5.
  ])[Derive the exact signed midpoint error for $x^2$ on $[0,1]$ with $n$ strips.]

  #activity([6.8])[For $x^2$ the endpoint heights on one strip are $(m-h/2)^2$ and $(m+h/2)^2$. Average them and multiply by $h$. Subtract the exact area to obtain the composite trapezoidal error on $[0,1]$.]

  Simpson’s rule integrates all terms through degree three exactly. The fourth power contributes on the scale of $h^5$ per panel, leading to fourth order overall for a sufficiently smooth function.

  #pagebreak(weak:true)
  #h3[Turning smoothness into a guarantee]

  Assume $f$ has continuous derivatives through the order needed on $[a,b]$. Write $D=b-a$ and let $K_j$ be an upper bound for $abs(f^((j))(x))$ throughout the interval. The following standard bounds use $h=D/n$.

  #readings(3,[Rule $Q$],[Bound for $abs(Q-I)$],[Order],
    [$L_n$, $R_n$],[$(D K_1 h)/2$],[1],
    [$M_n$],[$(D K_2 h^2)/24$],[2],
    [$T_n$],[$(D K_2 h^2)/12$],[2],
    [$S_n$ (even $n$)],[$(D K_4 h^4)/180$],[4])

  For example, Taylor’s theorem bounds the difference from the tangent at $m$ by $(K_2 s^2)/2$. Integrating that bound gives $(K_2 h^3)/24$ per strip. Adding yields the midpoint entry. We use the other standard bounds without proof.

  #example("6.9",title:"Choosing a grid for the pump",solution:[
    Since $abs(4t^2-2)<=2$ and $e^(-t^2)<=1$ on $[0,1]$, we can take $K_2=2$. Thus $1/(6n^2)<=10^(-6)$ suffices. We need $n>=sqrt(10^6/6) approx 408.25$, so take 409 strips.
  ])[Guarantee a trapezoidal error of at most $10^(-6)$ litre over the first minute, assuming exact samples.]

  #activity([6.9])[Repeat for the midpoint rule. For Simpson use $K_4=76$, obtained by bounding the absolute coefficients of $(16t^4-48t^2+12)e^(-t^2)$ on this interval. Round to an admissible grid.]

  These are sufficient counts. The bounds allow the worst permitted derivative on every strip, so a smaller grid may already meet the target.

  #pagebreak(weak:true)
  #h2[Computational integration]

  The Python function below returns the midpoint, trapezoidal and Simpson estimates together. It expects a positive even integer because it computes all three rules in one call.

  #code-listing("6.1",read("quadrature.py").trim(),title:"Three rules on a uniform grid")

  #code-line("6.1",7) builds $n+1$ endpoint values. The slice `y[1:-1:2]` starts at index 1, stops before the last element and advances by two. The next slice selects the remaining interior values. The midpoint sum needs separate samples.

  #example("6.10",title:"Testing the implementation",solution:[
    The midpoint and trapezoidal values were computed in Example 6.5. Simpson integrates a quadratic exactly. Expect the three numbers $0.3125$, $0.375$ and approximately $0.3333333333$, in that order.
  ])[What should `rules(lambda x: x*x, 0, 1, 2)` return?]

  #activity([6.10])[Run the function on $f(x)=3x+1$ over $[0,2]$ with four strips. Predict all three outputs first. What happens with three strips?]

  The function uses $n+1$ grid values and $n$ midpoint values. If evaluations are expensive and only one estimate is required, skip the samples that rule does not use.

  #pagebreak(weak:true)
  #h3[Measuring convergence]

  First use an integral whose exact answer is known. The fourth power is useful because Simpson’s rule is no longer exact. The following loop uses the function from Code 6.1.

  #code-listing("6.2",title:"Absolute errors for the fourth power",```python
for n in (4, 8, 16):
    values = rules(lambda x: x**4, 0, 1, n)
    print(n, [abs(q - 0.2) for q in values])
```)

  #readings(4,[$n$],[Midpoint],[Trapezoidal],[Simpson],
    [4],[0.010303],[0.020703],[$5.2083 dot 10^(-4)$],
    [8],[0.002597],[0.005200],[$3.2552 dot 10^(-5)$],
    [16],[0.000651],[0.001302],[$2.0345 dot 10^(-6)$])

  #example("6.11",title:"Reading an order from a table",solution:[
    Halving $h$ divides the leading error by $2^p$. From 8 to 16 strips the first two errors fall by factors close to 4, suggesting $p=2$. The last falls by a factor close to 16, suggesting $p=4$.
  ])[If an error behaves like $C h^p$ for a nonzero constant $C$, what ratio should we expect when doubling $n$? Estimate the orders in the table.]

  #activity([6.11])[Use `from math import exp` and replace the integrand by `lambda t: exp(-t*t)`. Record the Simpson estimates for 8, 16 and 32 strips. Why must you also remove the subtraction of 0.2?]

   #panel([Numerical precision])[The function `fsum` reduces rounding error in sums. The sampled values and arithmetic still have finite precision. Once rounding errors dominate, further refinement can give an unchanged or even a less accurate result.]

  #pagebreak(weak:true)
  #h3[Refining where the curve bends]

  A uniform grid spends the same number of evaluations on equal lengths. An adaptive method estimates the difficulty on each piece and spends more evaluations where needed.

  Start with one Simpson panel on an interval, then split it into two panels. Let $S$ be the first estimate and $F$ the sum of the two refined estimates. If the leading fourth-order error dominates, $S-I approx 16(F-I)$. Subtracting gives an estimated error for the finer answer of
  $ abs(F-I) approx abs(F-S)/15. $

  #example("6.12",title:"Dividing a tolerance between two pieces",solution:[
    The estimated error is $0.0078125/15 approx 0.000521$. This exceeds the tolerance. Split at 0.5 and allow each half an error of 0.00005. Repeat the test separately on each half. If both actual errors meet their shares, the triangle inequality gives the requested overall accuracy.
  ])[For $x^4$ on $[0,1]$ use $S_2 approx 0.208333333$ and $S_4 approx 0.200520833$. Would the refined estimate pass a tolerance of 0.0001?]

  #activity([6.12])[Suppose a continuous triangular pulse is zero outside $[0.10,0.15]$ and rises to height 4 at 0.125. What will $S_2$ and $S_4$ report on $[0,1]$? Calculate the true area and suggest a remedy.]

   #panel([An estimate can miss a feature])[The factor 15 relies on a model of the error. If both grids miss the same feature, they agree for the wrong reason. Use known breakpoints, inspect the data and impose a limit on refinement in practical programs.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  #h3(numbered:false)[Choose a rule that fits the data]

  For a uniform grid of $n$ strips let $h=(b-a)/n$. First count the intervals. A record with $n+1$ endpoint readings covers $n$ intervals.

  - Endpoint rectangles use the first or last reading on each strip. They bracket the integral when the function is monotone.
  - Midpoint rectangles sample the centre of each strip. For a linear function the two triangular errors cancel.
  - Trapezoids join adjacent readings by straight lines. Use each interval’s own width if readings are irregularly spaced.
  - Simpson panels use a quadratic through three equally spaced readings. The composite rule needs an even number of strips. Its weights are $1,4,2,4,...,2,4,1$ with common factor $h/3$.

  #h3(numbered:false)[Check the accuracy]

  For a convex function the midpoint estimate lies below the integral and the trapezoidal estimate above it. For a concave function reverse the inequalities. Check curvature across the whole interval.

  #readings(3,[Rule],[Order],[Typical error factor on halving $h$],
    [Endpoints],[1],[$1/2$],
    [Midpoint and trapezoids],[2],[$1/4$],
    [Simpson],[4],[$1/16$])

  These factors describe a dominant error term for sufficiently smooth functions. To guarantee a tolerance, use derivative bounds and account for measurement uncertainty and rounding.

  #panel([Back to the pump])[With the rate formula, Simpson’s rule with 32 strips gives about 0.746824 litres. For actual measurements, the useful precision depends on the sensor and on what happened between readings. Exercise 6.12 brings these two sources of error together.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 6]

  Keep extra digits until the final step. Give units for physical quantities.

  #prompt([6.1])[The speed of a trolley at times 0, 2, 4 and 6 seconds is 1, 3, 4 and 6 metres per second. Find the two endpoint estimates for distance. What assumption turns them into bounds?]

  #prompt([6.2])[For $f(x)=x(1-x)$ on $[0,1]$ find $L_2$, $R_2$ and the exact integral. Explain the agreement of the sums.]

  #prompt([6.3])[Use $M_2$ and $T_2$ to bracket $integral_1^3 1/x dif x$. Check against $ln 3$.]

  #prompt([6.4])[A power meter records 2, 4, 3 and 1 kilowatts at times 0, 1, 1.5 and 3 hours. Estimate the energy in kilowatt-hours by linear interpolation.]

  #prompt([6.5])[Show by collecting weights that $T_(2n)=(T_n+M_n)/2$. Why is this useful when function evaluations are expensive?]

  #prompt([6.6])[Use $S_4$ to approximate $integral_0^2 x^4 dif x$. Compute the signed error and compare with the fourth derivative bound.]

  #prompt([6.7])[A colleague uses weights $1,4,2,4,2,1$ on six equally spaced nodes. Test the proposed Simpson rule on the constant function 1.]

  #prompt([6.8])[For $integral_0^pi sin x dif x$, find the smallest even $n$ that the Simpson bound certifies for absolute error at most $10^(-4)$.]

  #prompt([6.9])[Each pump reading in Example 6.7 is rounded to the nearest 0.001 litre per minute. Bound the effect of rounding on $S_4$. Can this alone certify the true volume?]

  #prompt([6.10])[Compute $S_4$, $S_8$ and $S_16$ for $integral_0^1 1/(1+x^2) dif x$ in Python. Compare with $pi/4$. Does the error ratio always equal 16?]

  #prompt([6.11])[A panel gives 1.24 before refinement and 1.237 after refinement. Estimate the finer Simpson error. Would you accept the panel with tolerance 0.0001?]

  #prompt([6.12])[The pump controller must report the first-minute volume within 0.001 litre. Use the rounded $S_4$, Exercise 6.9 and $K_4=76$. Does the bound certify this result? Would eight strips suffice with equally precise readings?]
]
