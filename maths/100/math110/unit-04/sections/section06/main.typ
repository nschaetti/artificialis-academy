#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": error-plot

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Numerical Approximation and Error]
  #h2[Evaluating functions numerically]

  The derivative of $e^x$ at zero is 1. Here is a puzzle. On a computer, evaluating $(e^h-1)/h$ with $h=10^(-16)$ can give exactly zero. How can reducing the step take us further from the limit?

  We will separate two decisions. First we choose a finite calculation to approximate a mathematical quantity. Then we decide how to carry out that calculation with a limited number of digits. Start with the polynomial
  $ P_3(x)=1+x+x^2/2+x^3/6. $

  #example("6.1",title:"Evaluating from the inside out",solution:[
    Collect a factor of $x$ repeatedly to obtain
    $ P_3(x)=1+x(1+x(1/2+x/6)). $
    Start with $1/6$. At each step multiply the previous result by 0.2 and add the next coefficient. The successive values are
    $ 1/6 quad -> quad 8/15 quad -> quad 83/75 quad -> quad 458/375. $
    The prediction is about 1.221333. We never needed to store $x^2$ or $x^3$.
  ])[Rewrite $P_3$ in nested form and evaluate it at 0.2. Assume the coefficients have already been computed.]

  #activity([6.1])[Write $2-3x+4x^2-x^3$ in nested form. Evaluate at $x=-0.5$ from the inside out, then check by direct substitution.]

  #panel([Horner's method])[
    For coefficients $a_0,dots,a_n$ start with $b=a_n$. For $k=n-1,dots,0$ replace $b$ by $a_k+x b$. With stored coefficients this takes $n$ multiplications and $n$ additions. Each step incorporates one more coefficient.
  ]

  #pagebreak(weak:true)
  #h3[Reusing work across orders]

  Horner's method is useful when the final degree is known. To compare several orders in one pass, it is convenient to update one term at a time. For the exponential let $t_k=x^k/k!$. From $(k+1)!=(k+1)k!$ we get
  $ t_0=1, quad t_(k+1)=t_k x/(k+1). $
  Add each new term to a running total. The total after step $k$ is the order-$k$ Maclaurin polynomial evaluated at $x$.

  #example("6.2",title:"One more term at a time",solution:[
    At $x=0.2$ start with term and total both equal to 1. The entries below are rounded only for display.
    #align(center,table(columns:3,align:center,stroke:none,inset:5pt,
      fill:(i,j)=>if j==0 {rgb("#E4EFF9")},
      [$k$],[New term],[Running total],
      [1],[0.2],[1.2],
      [2],[0.02],[1.22],
      [3],[0.001333333],[1.221333333],
      [4],[0.000066667],[1.221400000]))
    The last step multiplies the cubic term by $0.2/4$. Each new term costs one multiplication, one division and one addition to the total.
  ])[Compute the first four updates for $e^(0.2)$. How much extra work is needed to go from order three to order four?]

  #activity([6.2])[Repeat the updates for $x=-0.2$ through order four. Which signs change? Calculate the gap between the third and fourth estimates.]

  The gap between two successive estimates measures the term just added. To certify the accuracy of the new estimate we must control everything still omitted.

  #pagebreak(weak:true)
  #h2[Truncation error]

  *Truncation error* is the discrepancy introduced by replacing the target with a finite approximation, even if every arithmetic operation is exact. For a Taylor polynomial the signed truncation error is the remainder of Section 4.

  #example("6.3",title:"Choosing a stopping order",solution:[
    All derivatives of $e^x$ equal $e^x$. For $abs(x)<=0.2$ we can use $e^x<=e^(0.2)<2$. The uniform error bound at order $n$ is
    $ B_n=2(0.2)^(n+1)/(n+1)!. $
    At order three this is approximately $1.33 times 10^(-4)$. At order four it is approximately $5.33 times 10^(-6)$. Since $B_(n+1)/B_n=0.2/(n+2)<1$, four is the first order certified by this test. In particular
    $ abs(e^(0.2)-1.2214)<= 2(0.2)^5/120 < 10^(-5). $
  ])[Use the bound $M=2$ to find the first order certified for an absolute tolerance of $10^(-5)$ on $[-0.2,0.2]$.]

  #activity([6.3])[Keep $M=2$ and the same tolerance but reduce the interval to $[-0.1,0.1]$. Which order is now sufficient? Compare the two order-three bounds.]

  #panel([From a polynomial to a displayed value])[
    Let $P$ be the exact polynomial value and $Y$ the number actually returned. Add and subtract $P$ to get
    $ f(x)-Y=(f(x)-P)+(P-Y). $
    The first contribution is truncation error. The second measures the effect of numerical evaluation, including any final rounding. Their magnitudes add to give a safe upper bound on the total error.
  ]

  #pagebreak(weak:true)
  #h2[Round-off error]

  #h3[Finite precision and spacing]

  Imagine a decimal machine that keeps four significant digits and rounds after each operation. Near 1 the next larger representable number is 1.001. Near 1000 it is 1001. The spacing changes with the size of the number.

  #example("6.4",title:"Losing an increment",solution:[
    The exact sum is 1.0004, closer to 1.000 than to 1.001. The stored sum is therefore 1.000. Subtracting 1 gives zero. The exact final answer is 0.0004, so the relative error is 100%, even though the first rounding changed the sum by less than 0.04%.
  ])[On the four-digit machine, evaluate $(1+0.0004)-1$. Compare with the exact result.]

  #activity([6.4])[Use the same four-digit arithmetic to evaluate $(1000+0.3)-1000$ and $(1000-1000)+0.3$. Explain why the two evaluation orders disagree.]

  #panel([What does machine epsilon measure?])[
    In the widely used binary64 format, a normal number has 53 significant binary digits, including the leading bit. We call the gap from 1 to its next larger neighbour *machine epsilon*.
    $ epsilon_"mach"=2^(-52) approx 2.22 times 10^(-16). $
    With rounding to nearest, an exact sum $1+h$ with $0<h<2^(-53)$ rounds to 1. Half this gap, $2^(-53)$, is called the *unit roundoff* in this format.
  ]

  Machine epsilon describes spacing near 1. Much smaller numbers, including $10^(-20)$, can be represented with small relative error on their own. The difficulty arises when we add such a number to 1.

  #pagebreak(weak:true)
  #h3[Cancellation in a difference]

  Subtract two nearly equal quantities and the leading digits cancel. The small difference may then be dominated by errors already present in the inputs. This loss of relative accuracy is called *catastrophic cancellation*. Even an exactly performed subtraction can expose it.

  #example("6.5",title:"Two formulas for a small difference",solution:[
    With four significant digits, $1.0002$ rounds to 1.000. The direct formula gives zero. Multiplying numerator and denominator by the conjugate gives
    $ sqrt(1+x)-1=x/(sqrt(1+x)+1). $
    At $x=0.0002$ the rounded denominator is 2.000, so the new formula gives 0.0001000. The true value is about 0.000099995. The small input survives as the numerator, and the denominator involves addition of positive numbers.
  ])[Evaluate $sqrt(1+x)-1$ at $x=0.0002$ on the four-digit machine. Find an equivalent formula that retains the small increment.]

  #activity([6.5])[Rewrite $(1-cos h)/h^2$ using $1-cos h=2sin^2(h/2)$. Express the result in terms of $sin u/u$ with $u=h/2$. What happens to the direct formula if the stored cosine is 1?]

  #panel([Returning to the opening puzzle])[
    For $h=10^(-16)$ the exact increment $e^h-1$ is slightly larger than $h$ but below $2^(-53)$. A correctly rounded binary64 evaluation of $e^h$ therefore gives 1. The quotient becomes zero. A dedicated function such as Python's `math.expm1(h)` computes the increment directly and avoids forming the rounded value near 1 first.
  ]

  #pagebreak(weak:true)
  #h2[Numerical differentiation]

  #h3[Using a sample on one side]

  A temperature sensor records a reading every $h$ seconds. At the latest sample we can only look backwards. At an earlier time we may have readings on both sides. What accuracy can we expect from each choice?

  Take $h>0$. The forward and backward differences at $x$ are
  $ D_+ = (f(x+h)-f(x))/h, quad D_- = (f(x)-f(x-h))/h. $
  Assume $f$ has three continuous derivatives near $x$. Taylor's theorem gives
  $ f(x plus.minus h)=f(x) plus.minus h f'(x)+h^2/2 f''(x)+O(h^3). $
  Subtract and divide by $h$, taking care with the order of subtraction for $D_-$.
  $ D_+ = f'(x)+h/2 f''(x)+O(h^2), $
  $ D_- = f'(x)-h/2 f''(x)+O(h^2). $
  Both errors are $O(h)$. When $f''(x) != 0$, halving a sufficiently small step roughly halves the truncation error.

  #example("6.6",title:"Slopes on opposite sides",solution:[
    The three heights at 1.9, 2 and 2.1 are 3.61, 4 and 4.41. Thus $D_+=4.1$ and $D_-=3.9$. The true slope is 4. Since $f''(2)=2$, the predicted offsets are $plus.minus 0.1$. There are no higher terms for this quadratic.
  ])[For $f(x)=x^2$ estimate $f'(2)$ with $h=0.1$ using each one-sided formula.]

  #activity([6.6])[For $f(x)=x^3$ at $x=1$ expand both one-sided differences exactly in powers of $h$. Evaluate them at $h=0.1$ and identify the term that has the same sign in both estimates.]

  #pagebreak(weak:true)
  #h3[Using both sides]

  Average $D_+$ and $D_-$. The two occurrences of $f(x)$ cancel, as do the opposite first-order corrections. The result needs only two function evaluations.
  #definition("Central difference")[
    $ D_0=(D_+ + D_-)/2=(f(x+h)-f(x-h))/(2h). $
    With three continuous derivatives near $x$, $D_0=f'(x)+O(h^2)$.
  ]

  To see the leading coefficient, suppose $f$ has five continuous derivatives nearby. In the two Taylor polynomials through order four, the constant, quadratic and fourth-degree terms disappear on subtraction. This leaves
  $ f(x+h)-f(x-h)=2h f'(x)+h^3/3 f'''(x)+O(h^5). $
  Dividing by $2h$ gives $D_0=f'(x)+h^2 f'''(x)/6+O(h^4)$.

  #example("6.7",title:"Predicting the improvement",solution:[
    Averaging $3+3h+h^2$ and $3-3h+h^2$ gives $3+h^2$. The true slope is 3. At $h=0.1$ the estimate is 3.01. At $h=0.05$ it is 3.0025. The error falls by a factor of four, exactly as predicted since $f'''=6$.
  ])[Use the cubic from Activity 6.6 to compare central differences for steps 0.1 and 0.05.]

  #activity([6.7])[For $f(x)=sin x$ at zero simplify the central difference. Use the sine expansion to predict its signed error $f'(0)-D_0$ through the first nonzero term. What factor of improvement do you expect when $h$ is divided by ten?]

  A central estimate of the latest temperature slope requires a future reading. The extra accuracy may be worth waiting for if a delay of one sample is acceptable.

  #pagebreak(weak:true)
  #h2[Choosing numerical step sizes]

  #h3[How errors in the readings are amplified]

  Suppose each computed or measured function value differs from its exact value by at most $eta$. For now assume that the sample locations are exact and ignore rounding in the final subtraction and division.

  #example("6.8",title:"What happens to two small errors?",solution:[
    If the two reading errors are $e_+$ and $e_-$, the resulting change in the central difference is
    $ (e_+ - e_-)/(2h). $
    The triangle inequality bounds its magnitude by $2eta/(2h)=eta/h$. Opposite errors of magnitude $eta$ attain this bound. In the forward difference the divisor is $h$, so the bound is $2eta/h$.
  ])[Find the largest possible change in a central difference caused by errors in the two readings. Compare with a forward difference.]

  #activity([6.8])[A thermometer has absolute reading errors at most 0.01 °C. Find the central slope error bound due to the readings alone at $h=2$ s and $h=0.2$ s. What if both readings have the same constant offset?]

  #panel([Combining the two sources of error])[
    If $abs(f'''(t))<=M_3$ on $[x-h,x+h]$, expand each sample to order two. Each remainder is at most $M_3 h^3/6$ in magnitude. After subtraction and division by $2h$, the truncation bound is $M_3 h^2/6$. Hence a central estimate from imperfect samples satisfies
    $ abs(f'(x)-hat(D)_0)<= M_3/6 h^2+eta/h. $
    The two contributions respond in opposite ways when we reduce the step.
  ]

  #pagebreak(weak:true)
  #h3[Minimising a model of the error]

  For positive constants $A$ and $B$, consider the central error model
  $ E(h)=A h^2+B/h, quad h>0. $
  The derivative $2A h-B/h^2$ is zero when $h^3=B/(2A)$. It changes from negative to positive, so the minimum occurs at
  $ h_"central"=root(3,B/(2A)). $
  This choice assumes the model holds over the steps considered. For example a derivative bound obtained only within distance 0.1 cannot justify a step of 0.5.

  #example("6.9",title:"An optimal step for a cubic",solution:[
    For $x^3$ the central truncation error has magnitude $h^2$. The sample contribution is at most $2 times 10^(-6)/h$. With $A=1$ and $B=2 times 10^(-6)$ the minimiser is
    $ h=root(3,10^(-6))=0.01. $
    The bound there is $0.0001+0.0002=0.0003$. At the minimum the sample contribution is twice the truncation contribution. Equating them would give a different step.
  ])[For $f(x)=x^3$ at 1, suppose each sample has absolute error at most $2 times 10^(-6)$. Minimise the combined bound.]

  #activity([6.9])[For a forward difference use $E(h)=A h+B/h$, with $A,B>0$. Derive the minimising step. Evaluate it for $A=2$ and $B=8 times 10^(-8)$. Compare the contributions at this step.]

  #panel([A guide to scale])[
    A hundredfold reduction in $B$ reduces the preferred forward step by a factor of ten. For the central formula the factor is only $root(3,100) approx 4.64$. The best step depends on the formula and the size of the derivatives as well as the arithmetic precision.
  ]

  #pagebreak(weak:true)
  #h3[An experiment with the exponential]

  Estimate the derivative of $e^x$ at zero. Its exact value is 1, so we can measure both errors directly. In the Python code, increasing $k$ by one divides the step by ten. Each row reports $k$ and two absolute errors.

  #code-listing("6.1", ```python
from math import exp

for k in range(1, 18):
    h = 10.0 ** (-k)
    forward = (exp(h) - 1.0) / h
    central = (exp(h) - exp(-h)) / (2.0 * h)
    print(k, abs(forward - 1), abs(central - 1))
```, title: [Measuring derivative errors in Python])

  #error-plot

  #example("6.10",title:"Reading the turning points",solution:[
    In this run the smallest forward error was about $6.08 times 10^(-9)$ at $k=8$. The smallest central error was about $1.21 times 10^(-11)$ at $k=5$. At $k=17$ both estimates were zero and both errors were 1. These minima refer to the sampled steps. Results can vary slightly across implementations of the exponential.
  ])[Which step gave the lowest observed error for each method? What happened at the smallest step?]

  #activity([6.10])[Run Code 6.1. Compare the central errors at $k=2$ and $k=3$, then at $k=5$ and $k=6$. Replace the forward numerator by `expm1(h)` after importing `expm1` from `math`. Explain the change at $k=16$.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  Choose a finite approximation and bound its truncation error. Then examine how rounding affects the calculation. Equivalent expressions can behave differently in finite precision. For differentiation, compare several step sizes. Central differences reduce truncation error but still amplify errors in the samples.

  #h2(numbered:false)[Exercises for Section 6]

  #prompt([6.1])[Use Horner's method to evaluate $3x^4-2x^2+5x-1$ at $x=-2$. Include the missing cubic coefficient and count the operations.]

  #prompt([6.2])[Generate the exponential terms at $x=0.5$ through order four by recurrence. Give the total as a fraction.]

  #prompt([6.3])[Use $M=1$ for the derivatives of cosine. Prove that $1-x^2/2$ has error below $0.0001$ on $[-0.2,0.2]$. Which Taylor order makes this possible?]

  #prompt([6.4])[In four-significant-digit arithmetic evaluate $(1+0.0003)^2-1$ directly and as $2x+x^2$ with $x=0.0003$. Compare with the exact value.]

  #prompt([6.5])[Find a stable equivalent for $sqrt(x+1)-sqrt(x)$ for large positive $x$. Explain the benefit.]

  #prompt([6.6])[For $f(x)=1/x$ at 1 and $0<h<1$, derive exact forward, backward and central differences. Find the leading power of each absolute error.]

  #prompt([6.7])[A position sensor reads 3.96 m, 4.50 m and 5.16 m at times 1.8 s, 2.0 s and 2.2 s. Estimate the velocity at 2.0 s in three ways. Bound the central estimate's error due to reading errors of at most 0.002 m.]

  #prompt([6.8])[A central estimate has error bound $4h^2+10^(-6)/h$. Find the minimising step and the minimum bound.]

  #prompt([6.9])[At a fixed point, central estimates at steps 0.2, 0.1 and 0.05 are 2.0400, 2.0100 and 2.0025. Assuming $D_0(h)=L+C h^2$, find $L$ and $C$. Verify the third value.]

  #prompt([6.10])[If both stored samples in Code 6.1 equal 1, what are the two estimates and absolute errors? Would halving the step necessarily help? Explain.]
]
