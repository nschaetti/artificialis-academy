#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let readings(n, ..cells) = align(center, table(columns:n, align:center, stroke:none,
  inset:5pt, fill:(x,y)=>if y==0 or x==0 {rgb("#e4eff9")}, ..cells.pos()))
#let pair(a,b,left,right) = block(breakable:false)[
  #grid(columns:(1fr,1fr),gutter:7pt,
    image("figures/"+a+".svg",width:86%),image("figures/"+b+".svg",width:86%),
    align(center,left),align(center,right))
]

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Applications of Sequences and Series]
  #h2[Approximating mathematical constants]

  How many terms do you need to calculate $e$ correctly to five decimal places? A calculator displays digits immediately. To certify those digits using a series, we need to know how much the missing terms can change the answer.

  From Section 6, $e=sum_(k=0)^infinity 1/(k!)$. Let $E_N$ stop at $k=N$. The first missing term is $1/((N+1)!)$. Each subsequent term is at most $1/(N+2)$ times the previous one. A geometric series therefore gives
  $ 0<e-E_N<=1/((N+1)!) dot (N+2)/(N+1). $
  The terms are positive, so the partial sum is always a lower bound.

  #example("7.1",title:"Certifying the last digit",solution:[
    Summing the nine terms gives $E_8=109601/40320 approx 2.718278770$. The remaining part is at most $10/(9 dot 9!)<0.000003063$. Rounding the two bounds outwards gives
    $ 2.7182787<e<2.7182819. $
    The whole interval rounds to 2.71828. We can therefore trust all five places after the decimal point.
  ])[Use $E_8$ to find $e$ to five decimal places.]

  #activity([7.1])[Try $E_7$ with the same bound. Does it certify the same rounded value? Explain why the number of terms is one more than the final index.]

  #panel([A rounding check])[To justify a rounded answer, put both endpoints of your error interval through the same rounding operation. If they disagree, refine the estimate or improve the bound.]

  #pagebreak(weak:true)
  #h3[Computing pi with smaller arguments]

  Section 5 gave $pi/4=1-1/3+1/5-...$. After $m$ terms, the bound for the error in $pi$ is $4/(2m+1)$. Getting this below $10^(-5)$ requires 200000 terms. We can change the argument of the inverse tangent to gain speed.

  Let $A=arctan(1/2)$ and $B=arctan(1/3)$. Both angles lie between 0 and $pi/4$, and
  $ tan(A+B)=(1/2+1/3)/(1-1/6)=1. $
  Since $0<A+B<pi/2$, the sum is $pi/4$. Each new series now has a geometric factor.

  #example("7.2",title:"Trading one slow sum for two fast ones",solution:[
    Write $T_m(x)=sum_(k=0)^(m-1) (-1)^k x^(2k+1)/(2k+1)$. We obtain
    $ 4(T_7(1/2)+T_7(1/3)) approx 3.141599341. $
    The two first omitted terms give a combined bound of
    $ 4/15 (1/2^15+1/3^15)<0.00000816. $
    Thus 14 terms suffice. The tiny rounding error in the displayed estimate still leaves room within the tolerance.
  ])[Approximate $pi$ with absolute error below $10^(-5)$ using seven terms for each angle.]

  #activity([7.2])[Are the two seven-term estimates high or low? Use this fact to give a one-sided interval for $pi$. Does the interval certify rounding to five decimal places?]

  The distinction matters. An approximation can meet an absolute tolerance and still round differently from the exact number.

  #pagebreak(weak:true)
  #h2[Evaluating non-elementary integrals]

  Return to the laboratory pump from Unit 2. With $t$ in minutes its rate is $e^(-t^2)$ litres per minute. To find the first-minute volume we need a primitive on $[0,1]$. The Maclaurin series for the exponential has infinite radius, so substitution and termwise integration are valid throughout this interval.

  #pair("pump1","pump3",[Two terms],[Four terms])

  The blue curve is the rate. The orange dashed polynomial approximates it. The area between them controls the error in the volume.

  #example("7.3",title:"Replacing the integrand by powers",solution:[
    Each power $t^(2k)$ contributes $1/(2k+1)$ after integration. Hence
    $ V=sum_(k=0)^infinity (-1)^k/((2k+1)k!)
       =1-1/3+1/10-1/42+... $
    The magnitudes decrease to zero. Through $k=8$ we obtain 0.746824266 litres. The first omitted term is negative and has magnitude $1/(19 dot 9!)<0.000000146$ litre. The result agrees to six decimal places with the Simpson estimate in Unit 2.
  ])[Find an infinite series for $V=integral_0^1 e^(-t^2) dif t$ and use nine terms to estimate the volume.]

  #activity([7.3])[Stop at $k=7$. Is the new estimate high or low? Combine the two consecutive estimates into an interval for the volume.]

  The integral has no elementary primitive, but a series of powers supplies a primitive with a controllable error.

  #pagebreak(weak:true)
  #h3[A quotient with a missing value]

  Consider $f(t)=(sin t)/t$ for $t!=0$. The denominator vanishes at zero. Before integrating, examine the numerator near that point. Dividing the sine series by $t$ gives
  $ (sin t)/t=1-t^2/(3!)+t^4/(5!)-t^6/(7!)+... $
  The series has infinite radius and takes the value 1 at zero. Setting $f(0)=1$ fills the gap continuously.

  #example("7.4",title:"An integral with a removable singularity",solution:[
    The continuous extension has a power series on the entire interval. Termwise integration gives
    $ I=sum_(k=0)^infinity (-1)^k/((2k+1)(2k+1)!). $
    All magnitudes decrease to zero. The four-term estimate is
    $ 1-1/18+1/600-1/35280 approx 0.946082766. $
    The next term has magnitude $1/(9 dot 9!)<3.07 dot 10^(-7)$. This also leaves enough room for rounding.
  ])[Approximate $I=integral_0^1 f(t) dif t$ with absolute error below $10^(-6)$.]

  #activity([7.4])[Use $1-t^2/6<=f(t)<=1$ on $[0,1]$ to bracket the integral without a calculator. Explain why the two inequalities hold.]

  #panel([Check before dividing])[A denominator equal to zero can signal a genuine singularity or a removable one. Here the first nonzero term of sine is $t$. The same procedure applied to $(cos t)/t$ leaves a leading $1/t$, which has a divergent integral near zero.]

  #pagebreak(weak:true)
  #h2[Solving mathematical problems with series]

  Near zero, two functions can agree to several orders. A quotient then has the indeterminate form $0/0$. The first powers that survive subtraction tell us the relevant scale.

  We write $O(x^m)$ as $x->0$ for a remainder whose magnitude is at most $C abs(x)^m$ near zero for some fixed $C$. Taylor’s bound from Section 6 gives, for example,
  $ sin x=x-x^3/6+O(x^5). $
  The next possible power is 5 because the fourth coefficient vanishes.

  #example("7.5",title:"Finding the first surviving power",solution:[
    Expand both differences before dividing.
    $ x-sin x &= x^3/6+O(x^5), \
      x(1-cos x)&=x(x^2/2+O(x^4))=x^3/2+O(x^5). $
    For $x!=0$ divide by $x^3$. The remainders become $O(x^2)$ and hence tend to zero. The limit is $(1/6)/(1/2)=1/3$.
  ])[Evaluate $lim_(x->0) (x-sin x)/(x(1-cos x))$.]

  #activity([7.5])[Compute $lim_(x->0)(e^x-1-x)/(1-cos x)$. Why would using only $e^x approx 1+x$ throw away the information you need?]

  Choose the order by looking at the cancellation. A term that is small in the original function may supply the entire leading contribution in the difference.

  #pagebreak(weak:true)
  #h3[Choosing a numerically stable expression]

  Suppose a calculation asks for $1-cos x$ when $x$ is very small. The cosine is nearly 1. Rounding it before the subtraction can remove most of the significant digits in the answer.

  Two alternatives follow from earlier results. A trigonometric identity gives $1-cos x=2sin^2(x/2)$. A power series gives $1-cos x=x^2/2-x^4/24+...$. Both expose the small scale directly.

  #example("7.6",title:"A difference lost to rounding",solution:[
    The true cosine begins $0.999999995000000004...$, so rounding to eight decimal places gives $1.00000000$. Subtraction now returns zero.

    The first term $x^2/2$ gives $5 dot 10^(-9)$. The next magnitude bounds its absolute error by $10^(-16)/24<4.17 dot 10^(-18)$. The series retains useful digits even though the rounded subtraction lost them all.
  ])[At $x=0.0001$ compare subtraction using a cosine rounded to eight decimal places with a one-term series estimate.]

  #activity([7.6])[For $x>0$ near zero, simplify $(1-cos x)/(sin x)$ using half-angle identities. Find its leading term and compare it with the result from the series for sine and cosine.]

  #panel([Two sources of error])[The first omitted term measures truncation error here. The subtraction example shows a separate loss caused by finite precision. Improving a truncation bound does not restore digits already lost to rounding.]

  #pagebreak(weak:true)
  #h3[Locating a solution of an equation]

  Replacing a function by a polynomial gives an easier equation. How close is a solution of the new equation to a true solution? One way to answer is to use the error bound to check signs on either side of a candidate.

  Consider $cos x=x$ on $[0,1]$. The function $F(x)=cos x-x$ is continuous and changes sign from positive to negative. Since $F'(x)=-sin x-1<0$ here, there is exactly one root.

  #example("7.7",title:"From an approximate polynomial to a certified interval",solution:[
    Use $Q(x)=1-x-x^2/2+x^4/24-x^6/720$. By the alternating bound, $0<=F(x)-Q(x)<=x^8/(8!)<=1/40320$ on $[0,1]$.

    #readings(3,[$x$],[$Q(x)$ to six decimals],[Sign of $F(x)$],
      [0.739],[0.000140],[positive],
      [0.740],[$-0.001534$],[negative])

    At 0.739 the polynomial is positive. At 0.740 even adding 0.000025 leaves a negative value. Thus the true root is inside the proposed interval. Its midpoint 0.7395 has absolute error at most 0.0005.
  ])[Show that the root lies between 0.739 and 0.740.]

  #activity([7.7])[A quadratic approximation gives $1-x-x^2/2=0$. Find its positive root. Does it fall inside the certified interval? Explain why a useful first guess might fail a tighter tolerance.]

  A small error in the function and a small error in the root are different statements. This argument uses the former to preserve signs and the width of the interval to control the latter.

  #pagebreak(weak:true)
  #h2[Discrete and continuous mathematical models]

  A reservoir receives 3 litres at the end of each minute. During each minute 20 percent of the water present at its start drains away. Let $V_n$ be the amount just after the $n$th addition, with $V_0=0$.

  The timing gives $V_(n+1)=0.8V_n+3$. After three additions, the first contribution has been reduced twice, the second once and the newest one has not yet drained.
  $ V_3=3(0.8)^2+3(0.8)+3. $
  This is a finite geometric sum in reverse order.

  #example("7.8",title:"How much water can accumulate?",solution:[
    For $n>=1$, the contributions give
    $ V_n=3 sum_(k=0)^(n-1) (0.8)^k=15(1-0.8^n). $
    The limit is 15 litres. At that level exactly 3 litres drain before each refill.

    For $V_n>14$ we need $0.8^n<1/15$. Taking logarithms and dividing by the negative number $ln 0.8$ reverses the inequality. Thus $n>ln(1/15)/(ln 0.8) approx 12.14$, so 13 additions are needed.
  ])[Find $V_n$, its limit and the first index at which the volume exceeds 14 litres.]

  #activity([7.8])[Suppose the 3 litres are added at the start of the minute and the reading is taken after drainage. Write the recurrence for these readings, starting empty. Find the new limiting reading.]

  The total amount supplied after $n$ additions is $3n$ litres. It grows without bound even though the amount present in the vessel stays bounded.

  #pagebreak(weak:true)
  #h3[An infinite sum of sampled rates]

  The rate $r(t)=e^(-t)$ litres per minute delivers a total of $integral_0^infinity e^(-t) dif t=1$ litre. Suppose a monitor instead records the rate every $h$ minutes and uses each reading until the next one.

  #pair("flow1","flow4",[$h=1$ minute],[$h=1/4$ minute])

  The blue curve is the true rate. The orange steps use left endpoints. The graphs stop at four minutes, but the mathematical model continues indefinitely.

  #example("7.9",title:"Summing all the rectangles",solution:[
    The $k$th interval starting at $k h$ contributes $h e^(-k h)$. The geometric ratio is $e^(-h)<1$ for $h>0$, so the total is
    $ L(h)=h sum_(k=0)^infinity e^(-k h)=h/(1-e^(-h)). $
    The left rectangles overestimate the decreasing rate. Since $1-e^(-h)=h+O(h^2)$ the estimate tends to 1. At the two spacings shown, the totals are about 1.582 and 1.130 litres.
  ])[Find the total recorded by the monitor. Is it an overestimate? What happens as $h$ tends to zero?]

  #activity([7.9])[Use right endpoints instead. Show that the two totals differ by exactly $h$ in the numerical units used here. Find their mean at $h=1/4$.]

  We took two limits in a particular order. First we summed over unlimited time at a fixed spacing. Only then did we reduce that spacing.

  #pagebreak(weak:true)
  #h3[Returning to the ribbon]

  At the start of this unit we coloured half of the blank ribbon at each step. The remaining length was $2^(-n)$ metres. Suppose instead that a machine removes colourless length continuously at a rate proportional to what remains. We want a continuous model that agrees at integer times.

  Write $B(t)=e^(-lambda t)$ metres, where time is measured in minutes and $lambda>0$. Differentiating gives $B'(t)=-lambda B(t)$. In particular the fraction lost per unit time is constant in this model.

  #example("7.10",title:"Matching the discrete observations",solution:[
    Solving $e^(-lambda)=1/2$ gives $lambda=ln 2$. Then $B(t)=2^(-t)$ and $B(n)=2^(-n)$. The rate of colouring is $-B'(t)$, so
    $ integral_(n-1)^n -B'(t) dif t
       =B(n-1)-B(n)=2^(-n). $
    Summing these areas gives the same geometric series as in the introduction. The continuous rate integrates to one metre over all time.
  ])[Find $lambda$ if half the blank length remains at one minute. Show that the rate of colouring during minute $n$ accounts for exactly the $n$th piece of the ribbon.]

  #activity([7.10])[A different machine colours each minute’s allocation at a constant rate throughout that minute. Compare the two models at half a minute and at one minute. Could observations at integer times distinguish them?]

  The data determine the discrete sequence. The proportional-rate assumption determines how the exponential model moves between observations.

  #pagebreak(weak:true)
  #h2[Beyond power-series representations]

  Imagine a periodic signal measured for many cycles. A polynomial can fit the signal near one instant. Yet a nonconstant polynomial becomes unbounded in at least one direction, whereas a continuous periodic signal stays bounded. For a description that repeats exactly, consider functions that already have the right period.

  The functions $sin t$, $sin(2t)$ and $sin(3t)$ all repeat after $2pi$. Over that interval they complete one, two and three cycles respectively. These integer multiples of the basic frequency are called *harmonics*.

  Unit 2 showed how different sine waves separate under integration. For positive integers $m,n$, the integral of $sin(m t)sin(n t)$ over $[0,pi]$ is zero when $m!=n$, and $pi/2$ when $m=n$.

  #example("7.11",title:"Detecting a frequency",solution:[
    Multiply by $sin(3t)$ and integrate over $[0,pi]$. The first and last terms contribute zero. The remaining integral equals $-3pi/2$. Multiplying by $2/pi$ recovers $-3$.

    This calculation lets us isolate a particular coefficient even when the other amplitudes are unknown.
  ])[Suppose $s(t)=2sin t-3sin(3t)+sin(5t)$. Recover the coefficient of $sin(3t)$ by integration.]

  #activity([7.11])[Apply the same calculation to recover the amplitude of $sin(5t)$. What would it give for $sin(2t)$? Explain each result.]

  In a Taylor expansion the derivatives at one point determine the coefficients. Here the coefficient calculation uses an integral across an interval.

  #pagebreak(weak:true)
  #h3[Building a square wave]

  Consider a signal equal to 1 on $(0,pi)$ and $-1$ on $(-pi,0)$, repeating every $2pi$. Set it to zero at multiples of $pi$. It is odd, so we try a sum of sine waves. Use the coefficient calculation from the preceding page to choose
  $ b_n=2/pi integral_0^pi 1 dot sin(n t) dif t
      =2/(n pi)(1-(-1)^n). $
  Thus even harmonics disappear and the odd ones have amplitudes $4/(n pi)$.

  #pair("wave1","wave5",[One harmonic],[Five odd harmonics])

  The blue segments show the target between jumps. The dashed orange curves are the finite sums. Notice the overshoot near a jump.

  #example("7.12",title:"Testing the approximation at a peak",solution:[
    The first value is $4/pi approx 1.273$. Adding the third harmonic gives $4/pi(1-1/3) approx 0.849$. The two values lie on opposite sides of the target 1.
  ])[At $t=pi/2$, compare the first harmonic with the sum of the first two nonzero harmonics.]

  #activity([7.12])[Use the inverse tangent series at 1 to prove that the odd-harmonic sums tend to 1 at $t=pi/2$. What does every finite sine sum give at $t=0$?]

  #panel([Looking towards MATH314])[This calculation checks two inputs. A general Fourier series can include a constant and cosines as well. The conditions for convergence and the behaviour near jumps will be studied systematically in MATH314.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 7]

  #h3(numbered:false)[Choose the representation]

  A convergent series can be too slow for a practical calculation. The inverse tangent addition formula let us replace one slowly converging sum by two rapidly converging ones. For small differences such as $1-cos x$, an identity or a series can also reduce the loss of precision.

  #h3(numbered:false)[Justify the approximation]

  - For alternating terms decreasing in magnitude to zero, use the first omitted magnitude. For a positive tail, try a geometric upper bound on successive terms.
  - Before integrating a power series, check the interval of validity. Integrate the powers and bound the tail of the resulting series.
  - For a limit, keep enough terms to expose the first surviving power. For an equation, check whether error bounds preserve the signs at the proposed endpoints.
  - Keep truncation error, numerical rounding and assumptions about the model separate.

  #h3(numbered:false)[Interpret the result]

  A recurrence records change from step to step. A continuous rate describes change between observations. The models can agree at every sample time and still give different predictions inside each interval. For repeated signals, sums of sines and cosines preserve periodicity at every finite stage.

  #panel([From this unit to the next])[The ribbon began with a question about adding infinitely many positive lengths. We answered it with a sequence of finite totals, then recovered those totals by integrating a rate. In Unit 4 we will use the same idea of adding small contributions to construct integrals for areas, volumes and physical quantities.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 7]

  State the assumptions behind each model. For numerical answers, keep enough digits to check the requested accuracy.

  #prompt([7.1])[Use $E_6$ and a geometric bound on the tail to establish $2.718<e<2.719$. Can this interval alone justify rounding to three decimal places?]

  #prompt([7.2])[For the direct series $pi=4(1-1/3+1/5-...)$, how many terms suffice to make the alternating bound strictly smaller than $0.001$? Is the estimate then high or low?]

  #prompt([7.3])[Using the two angles from Example 7.2, take five terms of each series. Bound the error in the resulting estimate of $pi$ and compare with Exercise 7.2.]

  #prompt([7.4])[Estimate $integral_0^(1/2) e^(-t^2) dif t$ using the first three nonzero terms. Bound the error and state its sign.]

  #prompt([7.5])[Define $f(0)$ so that $f(t)=(1-cos t)/t^2$ extends continuously to zero. Estimate its integral from 0 to 1 by two terms and bound the error.]

  #prompt([7.6])[Evaluate $lim_(x->0)(sin x-x+x^3/6)/x^5$. Explain why a cubic approximation cannot decide the limit.]

  #prompt([7.7])[Use a series to simplify $(e^x-e^(-x))/(2x)$ near zero through degree 4. Find the limiting value.]

  #prompt([7.8])[Show that $e^x=2$ has a root between 0.6 and 0.8 using the exponential series. Bound the tail at 0.6 after the quadratic term.]

  #prompt([7.9])[A reservoir starts with 5 litres. Each hour it retains 90 percent of its contents and then receives 2 litres. Find the volume after $n$ hours and the limiting volume.]

  #prompt([7.10])[Sample the rate $3e^(-2t)$ at left endpoints of intervals of width $h>0$. Sum over unlimited time and compare the limit as $h->0^+$ with direct integration.]

  #prompt([7.11])[In the ribbon model, suppose a third of the blank length remains after each minute. Determine the continuous exponential model and the length coloured during minute 3.]

  #prompt([7.12])[For the square wave in Section 7.5, find $b_2,b_3,b_5$. Evaluate the first three nonzero harmonics together at $t=pi/2$ and compare with the target.]
]
