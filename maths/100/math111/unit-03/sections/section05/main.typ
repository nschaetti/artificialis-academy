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
  #h1(new-page:false)[Power Series]
  #h2[Infinite polynomial expressions]

  In Exercise 4.12 you met a single expression that produces three different kinds of series. At $x=1$ it gives the alternating harmonic series. At $x=-1$ all the terms are negative. At $x=1/2$ the magnitudes are bounded by a geometric sequence.
  $ x-x^2/2+x^3/3-x^4/4+... $

  Instead of fixing $x$ once and for all, ask which inputs give a finite sum. On that set of inputs the sum defines a function.

  #panel([Power series about a centre])[
    Given real coefficients $c_0,c_1,...$ and a real centre $a$, a *power series* has the form
    $ sum_(n=0)^infinity c_n (x-a)^n
       =c_0+c_1(x-a)+c_2(x-a)^2+... $
    The first term is the constant $c_0$, including at $x=a$. The centre is also called the expansion point.
  ]

  #example("5.1",title:"Reading missing powers",solution:[
    The centre is 3. Reading powers in order gives $c_0=5$, $c_1=-2$, $c_2=c_3=0$ and $c_4=7$. At $x=3$ all positive powers vanish. The sum is 5, whatever the later coefficients are.
  ])[Find the centre and the coefficients through index 4 in $5-2(x-3)+7(x-3)^4+...$, where all omitted terms have higher powers. What is the sum at the centre?]

  #activity([5.1])[Give the centre and the coefficients $c_0$ through $c_4$ for the series at the top of the page. Find a single formula for $c_n$ when $n>=1$.]

  

  #pagebreak(weak:true)
  #h3[One polynomial at a time]

  Stop after the power with index $N$. The result $P_N(x)=sum_(n=0)^N c_n(x-a)^n$ is a polynomial of degree at most $N$. For each fixed input $x$ we have an ordinary sequence of numbers $P_0(x),P_1(x),...$. If its limit is $f(x)$ for every $x$ in a set, we say the polynomials converge *pointwise* to $f$ on that set.

  The blue curve is $f(x)=1/(1-x)$. The dashed orange curves use $P_N(x)=1+x+...+x^N$. Both plots use the same scale.

  #pair("poly1","poly6",[$N=1$],[$N=6$])

  The curves almost coincide near zero. Near the right edge, the gap is still visible even at degree 6.

  #example("5.2",title:"Measuring the gap",solution:[
    The finite geometric identity gives $f(x)-P_N(x)=x^(N+1)/(1-x)$ for $x!=1$. At $1/2$ the gap is $1/64$. At $4/5$ it is $5(4/5)^7 approx 1.049$. Each gap tends to zero as $N$ grows, but at quite different rates.
  ])[Compare the errors of $P_6$ at $x=1/2$ and $x=4/5$.]

  #activity([5.2])[At $x=-1/2$ find the signed error $f(x)-P_6(x)$. Does the polynomial lie above or below the curve? Predict the sign for $P_7$.]

  

  #pagebreak(weak:true)
  #h2[Radius and interval of convergence]

  Why should valid inputs form an interval? Suppose a series about $a$ converges at $x=b$, where $b!=a$. Its terms $c_n(b-a)^n$ tend to zero and so are bounded in magnitude by some constant $M$. At any point closer to the centre,
  $ abs(c_n(x-a)^n)<=M (abs(x-a)/abs(b-a))^n. $
  The ratio on the right is less than 1. Geometric comparison proves absolute convergence at every such point. Conversely, divergence at one input rules out convergence at any greater distance.

  #panel([Radius theorem])[
    Every power series has a radius $R$, possibly zero or infinite. It converges absolutely for $abs(x-a)<R$ and diverges for $abs(x-a)>R$. For $0<R<infinity$ the two points $a-R$ and $a+R$ require separate tests.
  ]

  For a bounded set of convergence distances, take $R$ to be their least upper bound. At any smaller distance there is a convergent point farther out, so the argument above applies. If the distances are unbounded, it applies at every finite distance.

  #example("5.3",title:"Learning from a single input",solution:[
    Its radius is at least 3. At 0 the distance is 2, so convergence is absolute. At $-1$ the distance is exactly 3 and at 6 it is 4. Neither case is decided by the given information.
  ])[A series centred at 2 converges at 5. What follows at 0, $-1$ and 6?]

  #activity([5.3])[Suppose we also know that the series diverges at $-2$. Bound the radius. Does the extra information settle the case $x=6$?]

  

  #pagebreak(weak:true)
  #h3[Using the ratio test and checking both ends]

  For a fixed input away from the centre, compare consecutive term magnitudes. If the coefficients are eventually nonzero, the ratio is
  $ abs((c_(n+1)(x-a)^(n+1))/(c_n(x-a)^n))=abs(x-a) abs(c_(n+1)/c_n). $
  Solve the strict inequality that makes its limit less than 1. The centre itself always works.

  #example("5.4",title:"An interval with just one endpoint included",solution:[
    The ratio of magnitudes for $x!=2$ is
    $ abs(x-2)/3 dot n/(n+1) -> abs(x-2)/3. $
    Thus $R=3$. Solving $-3<x-2<3$ gives $-1<x<5$. At both ends the ratio limit is 1, so return to the original terms.

    At $x=-1$ the series becomes $sum (-1)^n/n$, which converges conditionally. At $x=5$ we obtain $sum 1/n$, which diverges. The interval is $[-1,5)$.
  ])[Find the interval of convergence of $sum_(n=1)^infinity (x-2)^n/(n 3^n)$.]

  #activity([5.4])[Replace $n$ in the denominator by $n^2$, keeping $3^n$ unchanged. Does the radius change? Determine the new interval and classify convergence at both ends.]

  #image("figures/radius.svg",width:100%)

  The filled dot and open circle show the included and excluded endpoints in Example 5.4. The central tick marks the expansion point.

  #pagebreak(weak:true)
  #h3[Roots and the two extreme radii]

  The root test is useful when an entire expression is raised to the power $n$. For $n>=1$ the root of the term magnitude is
  $ root(n,abs(c_n(x-a)^n))=root(n,abs(c_n)) abs(x-a). $
  If this expression tends to a value below 1 we have absolute convergence. A limit above 1 gives divergence. As before, a limit of 1 calls for a different test.

  #example("5.5",title:"A coefficient with a changing base",solution:[
    The root tends to $abs(x+1)/2$. Hence $R=2$ and the open interval is $(-3,1)$. At either endpoint the magnitude is
    $ ((2n)/(2n+1))^n=(1+1/(2n))^(-n) -> e^(-1/2). $
    This follows from the limit defining $e$ along the even indices. The terms fail to approach zero, so both endpoints are excluded.
  ])[Find the radius and interval for $sum_(n=1)^infinity (n/(2n+1))^n (x+1)^n$.]

  #activity([5.5])[Apply the ratio test to $sum_(n=0)^infinity x^n/(n!)$ and $sum_(n=0)^infinity (n!) x^n$ for $x!=0$. Check $x=0$ directly. Recall that $0! = 1$.]

  #panel([Two limiting cases])[When $R=0$ the only valid input is the centre. When $R=infinity$ every real input works. In neither case are there two distinct finite endpoints to test.]

  #pagebreak(weak:true)
  #h2[Representing functions using geometric series]

  The identity
  $ 1/(1-u)=sum_(n=0)^infinity u^n quad "for" abs(u)<1 $
  turns a reciprocal into a power series. The main decision is how to express the denominator in terms of the distance from the chosen centre. First give the denominator a constant term of 1 by factoring out a nonzero constant.

  #example("5.6",title:"Two centres for one function",solution:[
    At zero, factor out 4. We get
    $ f(x)=1/4 dot 1/(1-x/4)=sum_(n=0)^infinity x^n/4^(n+1), quad abs(x)<4. $
    About 3 write $4-x=1-(x-3)$. Then
    $ f(x)=sum_(n=0)^infinity (x-3)^n, quad abs(x-3)<1. $
    Only the first converges at $-2$. At 3 both work, but the second gives the exact value 1 with its constant term alone. The first uses ratio $3/4$.
  ])[Represent $f(x)=1/(4-x)$ about 0 and about 3. Which series converges at $x=-2$? Which is faster at $x=3$?]

  #activity([5.6])[Find the series for $1/(4-x)$ about $a=5$. Determine its interval and explain why the constant term is negative.]

  The function is defined everywhere except 4. Each geometric expansion describes only part of that domain. Outside its convergence interval, the formula for the function may still be perfectly meaningful.

  #pagebreak(weak:true)
  #h3[Substituting a power]

  A geometric expansion can have many zero coefficients. To represent $1/(1+x^2)$ choose $u=-x^2$. We obtain
  $ 1/(1+x^2)=1-x^2+x^4-x^6+...=sum_(n=0)^infinity (-1)^n x^(2n). $
  The condition $abs(-x^2)<1$ reduces to $-1<x<1$. At either endpoint the successive terms are $1,-1,1,-1,...$, so the series diverges.

  All odd coefficients vanish. In a list indexed by every power, dividing consecutive coefficients would repeatedly involve division by zero. Looking at the geometric ratio between consecutive displayed terms avoids this problem.

  #example("5.7",title:"A missing-power expansion",solution:[
    Take $u=-4x^2$ and multiply by $x$. This gives
    $ x/(1+4x^2)=x-4x^3+16x^5-64x^7+... $
    whenever $abs(x)<1/2$. At $x=1/4$ the estimate is $1/4-1/16+1/64=13/64$. The exact value is $1/5$. The estimate exceeds it by $1/320$.
  ])[Expand $x/(1+4x^2)$ about zero and estimate its value at $x=1/4$ with the first three nonzero terms.]

  #activity([5.7])[Find the first four nonzero terms of $1/(2+x^3)$ and its interval of convergence. What happens at the positive endpoint, where the function is finite?]

  

  #pagebreak(weak:true)
  #h2[Operations on power series]

  Suppose $F$ and $G$ have the same centre $a$ and coefficients $c_n$ and $d_n$. Write $z=x-a$. At each input where both series converge, linearity from Section 2 gives
  $ alpha F(x)+beta G(x)=sum_(n=0)^infinity (alpha c_n+beta d_n) z^n. $
  Multiplying $F$ by $z^m$ for a non-negative integer $m$ shifts every exponent up by $m$. Align equal powers before adding. A cancellation may enlarge the interval of convergence, so check the resulting series.

  #example("5.8",title:"Selecting even or odd powers",solution:[
    For $abs(x)<1$ the first series has all coefficients 1 and the second has coefficients $(-1)^n$. Addition keeps the even powers, while subtraction keeps the odd ones.
    $ 1/(1-x)+1/(1+x)&=2+2x^2+2x^4+...=2/(1-x^2), \
      1/(1-x)-1/(1+x)&=2x+2x^3+2x^5+...=(2x)/(1-x^2). $
    The second line is $x$ times the first. This checks the shift in the exponents.
  ])[Add the geometric series for $1/(1-x)$ and $1/(1+x)$, then subtract them. What do the two operations select?]

  #activity([5.8])[Let $F(x)=sum_(n=0)^infinity x^n$. Subtract $x F(x)$ from $F(x)$ by aligning coefficients. Where does the resulting power series converge? Where is the original subtraction of sums defined?]

  

  #pagebreak(weak:true)
  #h3[Multiplying two series]

  For polynomials, every pair of powers whose indices add to $n$ contributes to the coefficient of $z^n$. For example, the coefficient of $z^2$ is $c_0 d_2+c_1 d_1+c_2 d_0$.

  #panel([Product theorem])[If both power series converge absolutely at the input in question, their product is given by the absolutely convergent Cauchy product
    $ F(x)G(x)=sum_(n=0)^infinity e_n z^n, quad e_n=sum_(k=0)^n c_k d_(n-k). $
  ]

  Absolute convergence allows the products to be collected by total degree. In particular this works inside the smaller of the two radii. No conclusion about a shared boundary follows from that observation alone.

  #example("5.9",title:"Counting pairs of indices",solution:[
    For $abs(x)<1$ each coefficient is 1 in each factor. For a fixed degree $n$ there are $n+1$ pairs, from $(0,n)$ to $(n,0)$. Thus
    $ 1/(1-x)^2=sum_(n=0)^infinity (n+1)x^n=1+2x+3x^2+4x^3+... $
    At $x=1$ and $x=-1$ the term magnitudes grow, so both endpoints are excluded.
  ])[Square the geometric series to obtain a series for $1/(1-x)^2$.]

  #activity([5.9])[Find the coefficient of $x^n$ in the product of the geometric series for $1/(1-x)$ and $1/(1-2x)$. Give a valid interval and check the answer for degree 3.]

  Multiplying coefficients with matching indices would miss most of these contributions. Write out the first few diagonals if the indexing is unclear.

  #pagebreak(weak:true)
  #h2[Differentiating and integrating power series]

  Each partial polynomial is easy to differentiate. Passing to the limit requires a theorem. Pointwise convergence by itself does not justify exchanging differentiation and a limit.

  #panel([Termwise differentiation theorem])[
    Suppose $f(x)=sum_(n=0)^infinity c_n(x-a)^n$ has radius $R>0$. For every $abs(x-a)<R$ the sum is differentiable and
    $ f'(x)=sum_(n=1)^infinity n c_n(x-a)^(n-1). $
    The derivative series has the same radius $R$, including when $R=infinity$. Its endpoints must be examined separately.
  ]

  The constant disappears. The old term with index 1 becomes the new constant. The general proofs of the calculus theorems in this subsection use uniform convergence and are deferred to MATH230.

  #example("5.10",title:"Recovering a product by differentiation",solution:[
    For $abs(x)<1$, differentiation gives
    $ 1/(1-x)^2=sum_(n=1)^infinity n x^(n-1)=sum_(k=0)^infinity (k+1)x^k. $
    The last equality uses $k=n-1$. Multiplying by $x$ and setting $x=1/2$ gives $(1/2)/(1-1/2)^2=2$.
  ])[Differentiate the geometric series and reconcile the result with Example 5.9. Then evaluate $sum_(n=1)^infinity n/2^n$.]

  #activity([5.10])[Differentiate once more to find $sum_(n=2)^infinity n(n-1)x^n$ for $abs(x)<1$. Evaluate at $x=1/2$.]

  

  #pagebreak(weak:true)
  #h3[Integrating and checking the endpoints]

  #panel([Termwise integration theorem])[
    Under the same hypotheses, for $abs(x-a)<R$,
    $ integral_a^x f(t) dif t=sum_(n=0)^infinity (c_n)/(n+1) (x-a)^(n+1). $
    This series also has radius $R$. The lower bound fixes the constant so the integral vanishes at the centre. For a general primitive add an arbitrary constant.
  ]

  Dividing the coefficients by a growing index can change convergence at the boundary. Compare the series with terms $x^n$, $x^n/n$ and $x^n/n^2$, respectively, starting at $n=1$ for the last two.

  #image("figures/ends.svg",width:100%)

  All three radii are 1. Filled circles indicate included endpoints.

  #example("5.11",title:"An interval changes after integration",solution:[
    For $abs(x)<1$ we obtain
    $ -ln(1-x)=sum_(n=1)^infinity x^n/n. $
    At 1 the series is harmonic. At $-1$ it converges conditionally to $-ln 2$ by Section 4. Hence the interval is $[-1,1)$. The endpoint value follows from a separate argument.
  ])[Integrate $1/(1-t)=sum_(n=0)^infinity t^n$ from 0 to $x$. Find the interval of convergence of the new series.]

  #activity([5.11])[Classify both endpoints for $sum_(n=1)^infinity x^n/n^2$. Then differentiate it inside the interval. Which endpoint is lost?]

  

  #pagebreak(weak:true)
  #h3[Constructing an inverse tangent series]

  The substitution $u=-t^2$ in the geometric formula gave us a power series for $1/(1+t^2)$. Its primitive vanishing at zero is $arctan x$. Integrating within the radius gives
  $ arctan x=sum_(n=0)^infinity (-1)^n x^(2n+1)/(2n+1)
      =x-x^3/3+x^5/5-... $
  for $abs(x)<1$. At $x=1$ the alternating series test proves convergence. How can we verify that the sum is actually $pi/4$?

  #example("5.12",title:"Identifying an endpoint value",solution:[
    For $0<=t<=1$ the finite identity is
    $ 1/(1+t^2)=sum_(n=0)^N (-1)^n t^(2n)+((-t^2)^(N+1))/(1+t^2). $
    Integrate from 0 to 1. The last term contributes an error whose magnitude is at most
    $ integral_0^1 t^(2N+2) dif t=1/(2N+3) -> 0. $
    Consequently $pi/4=1-1/3+1/5-1/7+...$. Odd powers give the negative value at $x=-1$. Both endpoints converge conditionally.
  ])[Use a finite geometric sum and a remainder to justify substituting $x=1$.]

  #activity([5.12])[Use the first three nonzero terms to approximate $arctan(1/2)$. Decide whether your estimate is high or low and bound the error by the first omitted term.]

  The endpoint argument used only a finite sum under the integral. It supplies the extra justification that the open-interval theorem does not provide.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  #h3(numbered:false)[Locate the centre and the radius]

  A power series $sum_(n=0)^infinity c_n(x-a)^n$ describes a function wherever its partial polynomials converge. At $x=a$ the sum is $c_0$. Away from the centre the ratio or root test often gives a condition on $abs(x-a)$.

  #readings(2,[Location for $0<R<infinity$],[Conclusion],
    [$abs(x-a)<R$],[Absolute convergence],
    [$abs(x-a)>R$],[Divergence],
    [$x=a-R$ or $x=a+R$],[Test each endpoint separately])

  A radius of zero leaves only the centre. An infinite radius permits every real input.

  #h3(numbered:false)[Construct a representation]

  - Begin with $1/(1-u)=sum_(n=0)^infinity u^n$ and carry the condition $abs(u)<1$ through the substitution.
  - Align equal powers of the same variable when adding or subtracting series. Multiplication by $(x-a)^m$ shifts indices.
  - For a product, collect all pairs of indices adding to the required degree. Absolute convergence of both factors justifies this operation.

  #h3(numbered:false)[Use calculus inside the radius]

  Differentiate or integrate one term at a time for $abs(x-a)<R$. Both operations preserve the radius. Neither guarantees preservation of endpoint convergence. Check the resulting series directly before using a boundary value.

  #panel([Looking ahead])[The coefficients determine values of successive derivatives at the centre. Can we reverse that procedure and start from a function to construct a series? Exercise 5.12 leads into Taylor and Maclaurin series.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 5]

  State the validity range of each expansion. When a test is inconclusive at an endpoint, substitute that input into the original series.

  #prompt([5.1])[For $sum_(n=0)^infinity (x+2)^n/(n+1)$ identify the centre and write $P_3(x)$. Find $P_3(-1)$ and decide whether the infinite sum exists at $-1$.]

  #prompt([5.2])[A series about 4 converges at 1 and diverges at 9. Bound $R$. What can you conclude at 6, 7 and 10?]

  #prompt([5.3])[Find the interval of convergence of $sum_(n=1)^infinity (-1)^n(x-1)^n/(n 2^n)$. Classify each endpoint.]

  #prompt([5.4])[Use the root test for $sum_(n=1)^infinity ((3n)/(n+1))^n x^n$. Check the endpoints by considering the magnitudes of the terms.]

  #prompt([5.5])[Find a geometric expansion of $1/(2+x)$ about 1. Give the first four terms and the convergence interval.]

  #prompt([5.6])[For $x^2/(1-3x^2)$ find the coefficient of $x^10$ in the expansion about zero. State the radius.]

  #prompt([5.7])[Approximate $1/(1-x)$ at $x=1/3$ using $P_N$. Find the smallest $N$ giving absolute error below $0.001$. How many terms are used?]

  #prompt([5.8])[Multiply the series for $1/(1-x)$ and $1/(1+x)$ about zero. Find the general coefficient and check it against the simplified product.]

  #prompt([5.9])[Evaluate $sum_(n=1)^infinity n^2/2^n$ by writing $n^2=n(n-1)+n$.]

  #prompt([5.10])[Integrate the geometric series for $1/(1+t)$ from 0 to $x$. Give the interval of convergence and identify the endpoint sum where possible.]

  #prompt([5.11])[Find the least number of nonzero terms for which the alternating bound guarantees an error below $10^(-5)$ when approximating $arctan(1/2)$.]

  #prompt([5.12])[If $f(x)=sum_(n=0)^infinity c_n(x-a)^n$ has positive radius, express $f(a)$, $f'(a)$ and $f''(a)$ in terms of the coefficients. What pattern do you predict for the next derivative?]
]
