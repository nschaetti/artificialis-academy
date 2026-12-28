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
  #h1(new-page:false)[Taylor and Maclaurin Series]
  #h2[From Taylor polynomials to infinite series]

  Suppose a function is given by a power series near $a$. In Exercise 5.12 you found that $f(a)=c_0$, $f'(a)=c_1$ and $f''(a)=2c_2$. Why does this pattern continue?

  Differentiate $k$ times and set $x=a$. Powers below $k$ have disappeared. Higher powers still contain a factor $x-a$. Only $c_k(x-a)^k$ contributes, giving $f^((k))(a)=k! c_k$. Thus the coefficients are forced.

  #panel([Taylor polynomial and Taylor series])[
    The polynomial of order $N$ from MATH110 is
    $ P_N(x)=sum_(k=0)^N (f^((k))(a))/(k!) (x-a)^k. $
    If derivatives of every order exist at $a$, the corresponding infinite expression is the *Taylor series* of $f$ about $a$. At $a=0$ it is called the *Maclaurin series*. We take $f^((0))=f$ and $0! = 1$.
  ]

  #example("6.1",title:"Recovering a polynomial from measurements",solution:[
    The displacement is $x-2$. Dividing by the factorials gives $P_3(x)=3-(x-2)+4(x-2)^2$. Its degree is only 2 because the cubic coefficient vanishes. At 2.1 it gives $3-0.1+0.04=2.94$.
  ])[Given $f(2)=3$, $f'(2)=-1$, $f''(2)=8$ and $f'''(2)=0$, find $P_3$ and estimate $f(2.1)$.]

  #activity([6.1])[If $f^((4))(2)=-48$, find $P_4(2.1)$. Does the change from $P_3$ tell us the exact error of $P_4$?]

  

  #pagebreak(weak:true)
  #h2[When does a Taylor series represent a function?]

  Fix the input $x$ and let the order increase. The question is whether $P_N(x)$ tends to $f(x)$. Define the remainder by $R_N(x)=f(x)-P_N(x)$. Equality with the Taylor series at this input holds precisely when $R_N(x)->0$.

  #panel([Taylor’s theorem with the Lagrange remainder])[
    For $x!=a$, suppose $f$ has continuous derivatives through order $N+1$ on the segment from $a$ to $x$. For some $xi$ strictly between them,
    $ R_N(x)=(f^((N+1))(xi))/((N+1)!) (x-a)^(N+1). $
    If the derivative has magnitude at most $M_(N+1)$ throughout the segment, the absolute error is at most
    $ (M_(N+1) abs(x-a)^(N+1))/((N+1)!). $
  ]

  #example("6.2",title:"Why a factorial can settle the question",solution:[
    Put $d=abs(x-a)$. For $d=0$ the polynomial already has the correct value. For $d>0$ consider $u_n=5d^n/(n!)$. The ratio $u_(n+1)/u_n=d/(n+1)$ is eventually below $1/2$. Hence $u_n$ is eventually bounded by a decreasing geometric sequence tending to zero. Since $abs(R_N(x))<=u_(N+1)$, the error tends to zero.
  ])[Suppose every derivative needed in the bound is at most 5 in magnitude on the segment. Prove that the Taylor series represents $f$ at $x$.]

  #activity([6.2])[Suppose instead that $M_k=3^k$. Does the same argument still work? What if $M_k=k!$ and $d=2$?]

  

  #pagebreak(weak:true)
  #h3[A smooth function that defeats the approximation]

  Consider $g(0)=0$ and $g(x)=e^(-1/x^2)$ for $x!=0$. In the graphs the blue curve is $g$. The dashed orange line is the zero polynomial. Notice the change of vertical scale.

  #pair("flat","zoom",[Near the origin],[A closer view])

  For every non-negative integer $m$, $abs(x)^(-m)e^(-1/x^2)->0$ as $x->0$. Indeed, set $u=1/x^2$. Then $u^(m/2)e^(-u)->0$ because exponential growth dominates any fixed power.

  #example("6.3",title:"Where did all the coefficients go?",solution:[
    The difference quotient at zero is $e^(-1/h^2)/h$, which tends to zero by the estimate above. Away from zero the derivative is $2x^(-3)e^(-1/x^2)$.

    Each further differentiation away from zero gives a finite sum of constant multiples of $x^(-m)e^(-1/x^2)$ by the product rule. If the current derivative is zero at 0, its difference quotient there divides these terms by one more power of $h$. Each still tends to zero. Induction gives zero for every derivative at 0.
  ])[Show that $g'(0)=0$ and explain why the same happens for all higher derivatives at 0.]

  #activity([6.3])[Write $P_8(x)$ and the complete Maclaurin series. Compare their values with $g(1/2)$. What happens to the remainder there as $N$ increases?]

  This series has infinite radius of convergence. It agrees with the original function only at its centre.

  #pagebreak(weak:true)
  #h2[Fundamental Maclaurin series]

  The natural exponential is the simplest place to verify both steps of a Taylor calculation. First find the coefficients. Then control the error on the segment joining 0 to the chosen input.

  Every derivative of $e^x$ equals $e^x$, so every derivative at 0 equals 1. For any fixed real $x$ all these derivatives are bounded on the segment by $e^abs(x)$. Example 6.2 applies with this fixed bound in place of 5. Consequently
  $ e^x=sum_(n=0)^infinity x^n/(n!)=1+x+x^2/2+x^3/6+..., quad x in RR. $
  The bound depends on $x$, but for each fixed $x$ it is independent of the order.

  #example("6.4",title:"Reading a high derivative without repeated differentiation",solution:[
    Substitute $-2x$ for the argument in the exponential series, then shift every power by 2.
    $ x^2 e^(-2x)=sum_(n=0)^infinity ((-2)^n)/(n!) x^(n+2). $
    We need $n+2=5$, so the coefficient is $(-2)^3/(3!)=-4/3$. Multiply by $5!$ to recover the derivative, giving $-160$. The representation holds on the whole real line.
  ])[Find the coefficient of $x^5$ in $f(x)=x^2 e^(-2x)$ and hence find $f^((5))(0)$.]

  #activity([6.4])[Find the coefficient of $x^6$ in $e^(-x^2)$ and the sixth derivative at zero. Why is the seventh derivative there zero?]

  The factorial in a Taylor coefficient belongs to the degree in the final series. Substitution can change the relation between the summation index and that degree.

  #pagebreak(weak:true)
  #h3[Sine and cosine]

  The derivatives of sine repeat every four steps. At zero their values, starting with the function itself, are $0,1,0,-1$. Cosine starts one step later in this cycle. Every derivative has magnitude at most 1, so the factorial bound proves both identities for all real $x$ in radians.
  $ sin x &= sum_(k=0)^infinity ((-1)^k)/((2k+1)!) x^(2k+1), \
    cos x &= sum_(k=0)^infinity ((-1)^k)/((2k)!) x^(2k). $

  #pair("cubic","seventh",[$P_3$ for sine],[$P_7$ for sine])

  The blue curve is sine. The dashed polynomials agree closely near zero. Compare their behaviour near $x=3$.

  #example("6.5",title:"Using a missing coefficient",solution:[
    The cubic is $x-x^3/6$, giving $5/6$. The fourth derivative at zero is zero, so $P_4=P_3$. Use Taylor’s theorem at order 4 with fifth derivative bounded by 1. At $x=1$ the error is at most $1/(5!)=1/120$.
  ])[Approximate $sin 1$ by $P_3(1)$ and show its error is at most $1/120$.]

  #activity([6.5])[Find $P_4$ for cosine. Use the missing fifth-degree term to bound its error at $x=1/2$. Check the sign of the error from the alternating series.]

  

  #pagebreak(weak:true)
  #h3[Reciprocals and logarithms]

  Section 5 gave a different route to power series. Once an identity has been proved near zero, uniqueness of the coefficients makes it the Maclaurin expansion. For example,
  $ 1/(1-x)=sum_(n=0)^infinity x^n, quad abs(x)<1. $
  Replacing $x$ by $-x$ gives the reciprocal $1/(1+x)$. Integrating that series from 0 to $x$ gives
  $ ln(1+x)=sum_(n=1)^infinity ((-1)^(n-1))/n x^n. $
  Inside the radius this follows from the integration theorem. At 1 the finite remainder argument in Section 4 gives $ln 2$. At $-1$ the negative harmonic series diverges. The logarithm series therefore represents its function on $(-1,1]$.

  #example("6.6",title:"Checking by derivatives",solution:[
    For $n>=1$, successive differentiation gives
    $ f^((n))(x)=((-1)^(n-1)(n-1)!)/(1+x)^n. $
    At zero, dividing by $n!$ leaves $(-1)^(n-1)/n$. At order 8 the derivative itself is $-7! = -5040$.
  ])[Recover the logarithm coefficients directly and find the eighth derivative of $ln(1+x)$ at 0.]

  #activity([6.6])[Construct the expansion of $ln(1-x)$ by substitution. Give its interval and the value at the included endpoint. Is the expansion valid at $x=-2$, where the logarithm exists?]

  The domain of a function and the interval on which a particular Taylor series represents it answer different questions.

  #pagebreak(weak:true)
  #h3[Inverse tangent and a change of scale]

  Integrating the geometric expansion of $1/(1+x^2)$ gave
  $ arctan x=sum_(k=0)^infinity ((-1)^k)/(2k+1) x^(2k+1). $
  Section 5 established the endpoint values by integrating the remainder of a finite geometric sum. The expansion holds on $[-1,1]$ and is conditionally convergent at both endpoints.

  Here is a useful record of the input ranges before making a substitution.

  #readings(2,[Function],[Maclaurin representation],
    [$e^x$, $sin x$, $cos x$],[All real inputs],
    [$1/(1-x)$, $1/(1+x)$],[$(-1,1)$],
    [$ln(1+x)$],[$(-1,1]$],
    [$arctan x$],[$[-1,1]$])

  #example("6.7",title:"Scaling the argument",solution:[
    Replacing the entire argument gives
    $ arctan(2x)=2x-(8x^3)/3+(32x^5)/5-... $
    The condition $-1<=2x<=1$ gives $[-1/2,1/2]$. At the endpoints we get $-pi/4$ and $pi/4$. Both series converge conditionally.
  ])[Find the first three nonzero terms of $arctan(2x)$ and its full interval of convergence.]

  #activity([6.7])[Write the expansion of $arctan(x^2)$ through degree 10. Find the radius and the two endpoint values. Why do both endpoints give the same value?]

  When composing functions, substitute into the convergence condition as carefully as into the formula.

  #pagebreak(weak:true)
  #h2[Constructing Taylor series at other points]

  A Maclaurin series uses the displacement $x$ from zero. At a general centre $a$, write $h=x-a$ and expand $f(a+h)$ in powers of $h$. Sometimes this saves an entire table of derivatives.

  For instance, $e^(a+h)=e^a e^h$, so
  $ e^x=e^a sum_(n=0)^infinity (x-a)^n/(n!). $
  The coefficients agree with the derivative formula since every derivative at $a$ is $e^a$. The radius remains infinite.

  #example("6.8",title:"A sine series with no odd powers",solution:[
    With $h=x-pi/2$ the addition formula gives $sin(pi/2+h)=cos h$. Therefore
    $ sin x=1-(x-pi/2)^2/2+(x-pi/2)^4/24-... $
    and the general coefficient of $h^(2k)$ is $(-1)^k/((2k)!)$. All odd coefficients vanish. In particular the linear coefficient is $cos(pi/2)=0$. The function has a horizontal tangent at the centre and is symmetric about that vertical line. The expansion works for all real $x$.
  ])[Find the Taylor series of $sin x$ about $a=pi/2$. Explain why the linear term disappears.]

  #activity([6.8])[Use the same shift to expand $cos x$ about $pi/2$ through order 5. Check the linear coefficient against the derivative of cosine at the centre.]

  #panel([Check the centre])[Set $x=a$ in your proposed expression. Its constant must equal $f(a)$. Next read the coefficient of $x-a$ and compare it with $f'(a)$. These quick checks often reveal a sign error in a shift.]

  #pagebreak(weak:true)
  #h3[Choosing a centre for the logarithm]

  For $a>0$ write $x=a(1+(x-a)/a)$. Taking logarithms and using the series from Section 6.3 gives
  $ ln x=ln a+sum_(n=1)^infinity ((-1)^(n-1))/n ((x-a)/a)^n. $
  The condition $-1<(x-a)/a<=1$ becomes $0<x<=2a$. The radius is $a$. The right endpoint is included by the alternating harmonic identity.

  #pair("log1","log2",[Centre 1],[Centre 2])

  Both blue curves are $ln x$. The dashed curves are the corresponding cubic Taylor polynomials on the same axes.

  #example("6.9",title:"Two expansions at one input",solution:[
    At centre 2 the series variable is $(2.4-2)/2=0.2$. Thus
    $ P_3(2.4)=ln 2+0.2-0.2^2/2+0.2^3/3. $
    This is approximately 0.875814. The next omitted magnitude is $0.2^4/4=0.0004$, an upper bound for the truncation error. At centre 1 the variable is 1.4, outside the radius. Increasing the order there gives a divergent sequence.
  ])[Estimate $ln(2.4)$ with the cubic centred at 2. Could increasing the order at centre 1 give arbitrary accuracy here?]

  #activity([6.9])[For $x=1.2$ compare the absolute values of the two series variables. Which centre gives the smaller fourth-term magnitude? Compute both magnitudes.]

  

  #pagebreak(weak:true)
  #h2[The binomial series]

  For a non-negative integer $m$, the binomial theorem expands $(1+x)^m$ into a finite polynomial. The coefficient of $x^k$ counts the choices of $k$ factors from which we take $x$ rather than 1.

  To investigate a real exponent $alpha$, take $f(x)=(1+x)^alpha$ for $x>-1$. Repeated differentiation gives
  $ f^((k))(x)=alpha(alpha-1)...(alpha-k+1)(1+x)^(alpha-k). $
  At zero, dividing by $k!$ suggests the *generalised binomial coefficients*
  $ binom(alpha,0)=1, quad binom(alpha,k)=(alpha(alpha-1)...(alpha-k+1))/(k!) quad (k>=1). $
  With $c_k=binom(alpha,k)$, the efficient way to calculate the next coefficient is $c_(k+1)=c_k (alpha-k)/(k+1)$.

  #example("6.10",title:"Building the square-root polynomial",solution:[
    Start with $c_0=1$. Then
    $ c_1=1/2, quad c_2=1/2 dot (-1/2)/2=-1/8, quad
       c_3=-1/8 dot (-3/2)/3=1/16. $
    The cubic is $1+x/2-x^2/8+x^3/16$. We still need to prove that the infinite series gives the square root.
  ])[Find the first four coefficients for $alpha=1/2$ using the recurrence.]

  #activity([6.10])[Use the recurrence for $alpha=3$ and $alpha=-2$. Find the first five coefficients in each case. What makes the first expansion stop?]

  

  #pagebreak(weak:true)
  #h3[Proving the binomial identity]

  #panel([Binomial series theorem])[
    For real $alpha$ and $abs(x)<1$,
    $ (1+x)^alpha=sum_(k=0)^infinity binom(alpha,k) x^k. $
    For non-negative integer exponents the polynomial identity holds for all real $x$. Otherwise the radius is 1.
  ]

  For a non-terminating series the ratio of successive term magnitudes tends to $abs(x)$, by the recurrence. Inside the radius let $B(x)=sum c_k x^k$. Differentiate using Section 5 and use $(k+1)c_(k+1)=(alpha-k)c_k$.
  $ B'(x)=sum_(k=0)^infinity (alpha-k)c_k x^k=alpha B(x)-x B'(x). $
  Thus $(1+x)B'(x)=alpha B(x)$. By the product rule the derivative of $(1+x)^(-alpha)B(x)$ is zero. This expression is constant on $(-1,1)$ and equals 1 at zero. Multiplication by $(1+x)^alpha$ proves the identity.

  #example("6.11",title:"A negative exponent",solution:[
    The recurrence gives $c_k=(-1)^k(k+1)$. Thus the expansion begins $1-2x+3x^2-4x^3+...$. Differentiating $1/(1+x)=1-x+x^2-x^3+...$ and reversing the sign gives the same result for $abs(x)<1$.
  ])[Use $alpha=-2$ to expand $1/(1+x)^2$ and verify it by differentiating a geometric series.]

  #activity([6.11])[Test both endpoints of this series. Why is $x=1$ particularly instructive?]

  

  #pagebreak(weak:true)
  #h3[Checking a fractional exponent at the boundary]

  For $sqrt(1+x)$ the radius is 1. To investigate both endpoints define $b_k=abs(binom(1/2,k))$ for $k>=1$. The signs of the coefficients alternate from $k=1$, and
  $ b_1=1/2, quad b_(k+1)=(2k-1)/(2k+2) b_k. $
  Hence the magnitudes decrease. We need to know whether their sum is finite. Rearrange the recurrence to expose a telescoping difference.
  $ b_k=2k b_k-2(k+1)b_(k+1). $
  Summing from 1 to $N$ gives $sum_(k=1)^N b_k=1-2(N+1)b_(N+1)<=1$. These totals are increasing and bounded, proving absolute convergence at both endpoints.

  #example("6.12",title:"Testing a boundary value",solution:[
    Let $d_k=2k b_k$. Then $d_1=1$ and $d_(k+1)=(1-1/(2k))d_k$. Since $1-u<=e^(-u)$,
    $ 0<=d_(N+1)<=exp(-H_N/2) -> 0, $
    where $H_N$ is the harmonic partial sum. At $-1$ the constant is 1 and all later terms are negative. The partial sum is $1-sum_(k=1)^N b_k=d_(N+1)$, giving the stated limit.
  ])[Show that the binomial series at $x=-1$ sums to zero, as suggested by $sqrt(1-1)$.]

  #activity([6.12])[Using $b_1,b_2,b_3$, find a bound for the absolute tail beyond the cubic at either endpoint. Compare it with the alternating bound at $x=1$.]

  

  #pagebreak(weak:true)
  #h2[Analytic functions]

  A real function is *analytic at* $a$ if, on some open interval containing $a$, it equals a convergent power series in $x-a$. By Section 5 the coefficients must be its Taylor coefficients. A function is real analytic on an open interval if it is analytic at every point of that interval.

  A *smooth* function has continuous derivatives of every order. Every analytic function is smooth locally because we can differentiate its representing series repeatedly. The function $g$ from Example 6.3 is smooth at the origin, yet its Taylor series gives zero even at nearby inputs where $g$ is positive.

  #example("6.13",title:"Local agreement is enough",solution:[
    For each $a>0$, Example 6.9 supplies a representation at least on $(0,2a)$. This contains an open neighbourhood of $a$. Hence the logarithm is analytic at every positive input. The single series centred at 1 represents it only on $(0,2]$. For example, to evaluate at 3 one could instead choose the centre 2.
  ])[Is $ln x$ real analytic on $(0,infinity)$? Does its Taylor series about 1 represent it throughout that interval?]

  #activity([6.13])[Prove that $f(x)=1/(1-x)$ is analytic at any real $a!=1$. Factor $1-x$ in terms of $x-a$ and identify a valid radius.]

  #panel([A question of scale])[Analyticity asks for an interval of positive radius around each centre. The size of that interval is allowed to depend on the centre.]

  #pagebreak(weak:true)
  #h3[Why can the radius stop at a regular real point?]

  The function $1/(1+x^2)$ is smooth at every real input. Its Maclaurin series $1-x^2+x^4-...$ has radius 1. It is tempting to look for a real point where the denominator vanishes. There is none.

  A glimpse of complex analysis helps explain the number 1. For a complex input $z$, the denominator factors as $(z-i)(z+i)$, where $i^2=-1$. The two zeros lie one unit from the origin. The geometric calculation already proves the radius. The complex picture explains where the obstruction lies.

  #example("6.14",title:"A different length scale",solution:[
    Factoring out 9 gives
    $ 1/(9+x^2)=1/9 sum_(k=0)^infinity (-1)^k (x/3)^(2k), quad abs(x)<3. $
    Both real endpoints give terms of magnitude $1/9$, so the series diverges there. The complex denominator vanishes at $3i$ and $-3i$. Both points lie three units from zero.
  ])[Find the Maclaurin expansion and radius for $1/(9+x^2)$. Locate the complex zeros of the denominator and compare their distances from the centre.]

  #activity([6.14])[Repeat the calculation for $1/(4+(x-1)^2)$ about 1. Give the interval, the complex zeros and the distances to the centre.]

  In later work on complex analysis you will study why singularities in the complex plane can limit an expansion even when the original real graph looks regular.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  #h3(numbered:false)[Three questions about a Taylor series]

  + *Which coefficients are possible?* If a power series represents $f$ about $a$, differentiating at the centre forces $c_k=f^((k))(a)/(k!)$.
  + *Where does the series converge?* Use the radius, then examine the endpoints separately. Substitution changes the condition on the input.
  + *What is its sum?* To establish that the sum equals $f(x)$, show that $R_N(x)=f(x)-P_N(x)$ tends to zero or use a previously justified representation. Smoothness alone is insufficient.

  #h3(numbered:false)[Expansions to recognise]

  #readings(3,[Function],[First terms about 0],[Valid inputs],
    [$e^x$],[$1+x+x^2/2+x^3/6+...$],[$RR$],
    [$sin x$],[$x-x^3/6+x^5/120-...$],[$RR$],
    [$cos x$],[$1-x^2/2+x^4/24-...$],[$RR$],
    [$1/(1-x)$],[$1+x+x^2+x^3+...$],[$(-1,1)$],
    [$ln(1+x)$],[$x-x^2/2+x^3/3-...$],[$(-1,1]$],
    [$arctan x$],[$x-x^3/3+x^5/5-...$],[$[-1,1]$])

  For $(1+x)^alpha$ start with $c_0=1$ and use $c_(k+1)=c_k (alpha-k)/(k+1)$. The identity holds for $abs(x)<1$. Non-negative integer exponents give finite polynomials.

  #panel([Looking ahead])[An analytic function has a local power-series representation at each point of its open domain. In Section 7 we will use such representations to approximate constants and integrals with a stated accuracy.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 6]

  Explain how you obtain each expansion. Distinguish statements about a finite polynomial from statements about an infinite series.

  #prompt([6.1])[At $a=-1$ a function has $f(a)=2$, $f'(a)=0$, $f''(a)=-6$ and $f'''(a)=12$. Find $P_3(x)$ and estimate $f(-0.8)$.]

  #prompt([6.2])[If $abs(f^((5))(x))<=12$ on $[1,1.2]$, bound the error of the fourth-order Taylor approximation about 1 at $x=1.2$.]

  #prompt([6.3])[Let $g$ be the function from Example 6.3. Compare the Maclaurin series of $e^x$ and $e^x+g(x)$. Can both functions be analytic at zero?]

  #prompt([6.4])[Find the coefficient of $x^8$ in $x^2 e^(-3x^2)$ and the eighth derivative at zero.]

  #prompt([6.5])[Find $P_5$ for $sin(2x)$ about zero. Bound the error at $x=0.1$ using the vanishing coefficient of degree 6.]

  #prompt([6.6])[Expand $ln(1-3x)$ about zero. Determine the interval of convergence and the value at the included endpoint.]

  #prompt([6.7])[Expand $arctan(x/2)$ through degree 5. State the exact interval of convergence of the full series and both endpoint sums.]

  #prompt([6.8])[Find the Taylor series of $e^(2x)$ about 1. Check its linear coefficient by differentiation.]

  #prompt([6.9])[Select the better of centres 1 and 4 for approximating $ln(4.4)$. Give a quadratic approximation and an error bound.]

  #prompt([6.10])[Use the binomial recurrence to expand $(1-2x)^(-1/2)$ through degree 3. Give the radius of convergence.]

  #prompt([6.11])[For the binomial series of $(1+x)^(-2)$, find the coefficient of $x^7$ and determine convergence at each endpoint.]

  #prompt([6.12])[Represent $1/(1+x^2)$ by a power series near $x=1$ using $h=x-1$ and the geometric ratio $-(h+h^2/2)$. Find the first four coefficients in $h$ and justify the expansion for $abs(h)<1/2$.]
]
