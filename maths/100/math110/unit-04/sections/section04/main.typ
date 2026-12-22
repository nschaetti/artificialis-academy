#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": rolle-steps

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Taylor's Theorem and Remainder Terms]
  #h2[From approximation to theorem]

  In Section 3 we obtained $23/48$ as an estimate of $sin(0.5)$. A calculator suggested an error of about 0.00026. Suppose a design requires an absolute error below 0.0003. Can we certify the prediction without looking up the sine?

  To answer this question we need information about what the polynomial leaves out. Throughout this section $a$ is the centre, $x$ is the target and $T_(n,a)$ is the Taylor polynomial of order $n$.

  #definition("The remainder function")[
    Define the signed remainder by $R_n(x)=f(x)-T_(n,a)(x)$, with the centre understood. Then
    $ f(x)=T_(n,a)(x)+R_n(x). $
    This is an exact equality wherever both terms are defined. The absolute approximation error is $abs(R_n(x))$.
  ]

  #example("4.1",title:"An error we can see",solution:[
    At zero the value, slope and second derivative are $1,2,6$. Thus $T_(2,0)(x)=1+2x+3x^2$. Subtracting leaves $R_2(x)=-4x^3$. At $x=-0.1$ this is $+0.004$. The prediction is low by 0.004.
  ])[Find the second-order remainder for $f(x)=1+2x+3x^2-4x^3$ at zero. Interpret its sign at $-0.1$.]

  #activity([4.1])[For $f(x)=x^4$ write $x=1+h$ and expand. Identify $T_(2,1)$ and $R_2$. Calculate the signed errors at 0.9 and 1.1. Do equal step lengths give equal absolute errors?]

  The definition requires only enough derivatives at the centre to construct the polynomial. To estimate the remainder from derivatives we will also examine the interval between the centre and the target.

  #pagebreak(weak:true)
  #h2[Taylor's theorem]

  Write $I$ for the closed interval with endpoints $a$ and $x$. We use a version with hypotheses that are easy to check. Saying that a function is of class $C^m$ means that its derivatives through order $m$ exist and are continuous.

  #panel([Taylor's theorem with the Lagrange remainder])[
    Let $n>=0$ be an integer and $x != a$. Suppose $f$ is of class $C^(n+1)$ on an open interval containing $I$. There is a number $xi$ strictly between $a$ and $x$ such that
    $ f(x)=T_(n,a)(x)+(f^((n+1))(xi))/((n+1)!) (x-a)^(n+1). $
    At $x=a$ the remainder is zero by construction.
  ]

  For $n=0$ this gives $f(x)-f(a)=f'(xi)(x-a)$, the Mean Value Theorem. For $n=1$ the vertical gap from the tangent is $f''(xi)(x-a)^2/2$. A positive second derivative throughout the interval puts the graph above the tangent on either side of the centre.

  #example("4.2",title:"Locating the intermediate point",solution:[
    The tangent is zero and $f''(t)=6t$. Taylor's theorem at $x=2$ gives $8=(6xi)/2 dot 2^2=12xi$, hence $xi=2/3$. This point lies between 0 and 2. Using the midpoint 1 would have predicted a gap of 12.
  ])[For $f(t)=t^3$ centred at zero, find the intermediate point for the linear model at $x=2$. Is it the midpoint?]

  #activity([4.2])[Repeat Example 4.2 with $x=-3$. Find $xi$ and explain the sign of the remainder even though the step is squared.]

  #pagebreak(weak:true)
  #h2[Understanding the proof]

  #h3[Creating two equal endpoint values]

  Rolle's theorem says that a function continuous on a closed interval, differentiable inside it and equal at both endpoints has a zero derivative somewhere inside. To apply it, we first have to arrange the equal endpoint values.

  Start with a tangent model. Fix $x != a$ and use $t$ for the moving input. Write $D(t)=f(t)-T_(1,a)(t)$. We know $D(a)=D'(a)=0$, but $D(x)$ need not vanish. Subtract a quadratic chosen to cancel the discrepancy at $x$.
  $ K=D(x)/(x-a)^2, quad H(t)=D(t)-K(t-a)^2. $
  Now $H(a)=H(x)=0$ and $H'(a)=0$. Rolle's theorem gives a point $c$ between $a$ and $x$ where $H'(c)=0$. Apply it again, this time to $H'$ between $a$ and $c$. At some $xi$ there we have
  $ 0=H''(xi)=f''(xi)-2K. $
  This proves $D(x)=f''(xi)(x-a)^2/2$.

  #example("4.3",title:"Following both applications of Rolle's theorem",solution:[
    Here $K=8/4=2$, so $H(t)=t^3-2t^2$. Its derivative $t(3t-4)$ vanishes at 0 and $c=4/3$. Next $H''(t)=6t-4$ vanishes at $xi=2/3$. The points satisfy $0<xi<c<2$.
  ])[Trace the proof for the cubic in Example 4.2. Find both interior points.]

  #rolle-steps
  Each pair of marked zeros gives an interior zero on the next row.

  #activity([4.3])[Use $f(t)=t^3$, $a=0$ and $x=3$. Find $K$, $H(t)$, $c$ and $xi$. Why would subtracting a multiple of $t$ instead of $t^2$ spoil the second step?]

  #pagebreak(weak:true)
  #h3[Repeating the argument for any order]

  Keep $x$ fixed. For the general polynomial define
  $ K=R_n(x)/(x-a)^(n+1), quad H(t)=f(t)-T_(n,a)(t)-K(t-a)^(n+1). $
  This choice gives $H(x)=0$. At $a$ the polynomial matches every derivative through order $n$, and the added power still contains a factor of $t-a$ after at most $n$ differentiations. Thus
  $ H(a)=H'(a)=dots=H^((n))(a)=0. $

  Put $c_0=x$. For each $j=0,1,dots,n$, the function $H^((j))$ vanishes at $a$ and $c_j$. Rolle's theorem supplies a point $c_(j+1)$ between them where $H^((j+1))$ vanishes. The smoothness assumption justifies every application, including when $x<a$.

  Set $xi=c_(n+1)$. After $n+1$ differentiations the Taylor polynomial disappears and the extra power contributes a factorial. Hence
  $ 0=H^((n+1))(xi)=f^((n+1))(xi)-(n+1)! K. $
  Solve for $K$ and multiply by $(x-a)^(n+1)$ to obtain the claimed remainder.

  #example("4.4",title:"When the intermediate point is not unique",solution:[
    The quadratic Taylor polynomial is zero and the third derivative is 6 everywhere. The formula gives $R_2(x)=6x^3/6=x^3$ for every choice of $xi$ strictly between 0 and $x$. There is no unique point to recover.
  ])[Apply the result with $n=2$ to $f(t)=t^3$ at zero for a nonzero target.]

  #activity([4.4])[For $f(t)=t^4$, $a=0$, $x=1$ and $n=2$, determine $H(t)$. List the derivatives of $H$ that must vanish at zero through order two. Solve $H'''(xi)=0$.]

  #pagebreak(weak:true)
  #h2[Bounding approximation errors]

  #h3[Replacing the unknown point by a bound]

  The theorem can be useful even when locating $xi$ is as difficult as evaluating $f(x)$. Find a number $M$ such that $abs(f^((n+1))(t))<=M$ for every $t$ between the centre and target, including the endpoints. Taking absolute values gives
  #panel([Taylor's inequality])[
    $ abs(R_n(x)) <= M/((n+1)!) abs(x-a)^(n+1). $
    If the same derivative bound holds throughout $[a-r,a+r]$, replacing $abs(x-a)$ by $r$ gives one guarantee for that whole interval.
  ]

  #example("4.5",title:"Certifying the sine estimate",solution:[
    Using order three and $M=1$ gives $0.5^4/24 approx 0.002604$, too large to settle the question. But the fourth derivative of sine vanishes at zero. The same cubic is also the order-four polynomial. Since the fifth derivative is cosine, its magnitude is at most 1. Thus
    $ abs(R_4(0.5)) <= (0.5)^5/120=1/3840<0.0003. $
    The estimate passes. Moreover, cosine is positive over this interval, so $23/48$ is low.
  ])[Can we guarantee that $23/48$ approximates $sin(0.5)$ within 0.0003 without evaluating the sine?]

  #activity([4.5])[Use the fourth-degree polynomial $1-x^2/2+x^4/24$ for cosine as an order-five model. Prove that the error is below 0.00003 throughout $[-0.5,0.5]$.]

  A bound larger than the tolerance gives an inconclusive test. Example 4.5 shows why it is worth checking for a zero coefficient before adding more terms.

  #pagebreak(weak:true)
  #h3[Choosing an order for a prescribed tolerance]

  We often need one polynomial that works for a whole range of inputs. First choose the interval, then bound the derivative on it. For the exponential every derivative is the same function, so one choice of $M$ works at every order.

  #example("4.6",title:"One polynomial for a range of inputs",solution:[
    The exponential is increasing. For $abs(t)<=1/2$ we have $e^t<=sqrt(e)<2$, using $e<4$. Thus we may take $M=2$. Write $B_n=2(1/2)^(n+1)/(n+1)!$.
    #align(center,table(columns:3,align:center,inset:5pt,stroke:none,
      fill:(i,j)=>if j==0 {rgb("#E4EFF9")},
      [Order],[Bound],[Below $10^(-4)$?],
      [3],[$1/192$],[No],
      [4],[$1/1920$],[No],
      [5],[$1/23040$],[Yes]))
    The ratio $B_(n+1)/B_n=1/(2(n+2))$ is less than one, so all earlier bounds are larger. Order five is the first certified by this test. Use
    $ 1+x+x^2/2+x^3/6+x^4/24+x^5/120. $
  ])[Find the first order certified by Taylor's inequality with $M=2$ for $e^x$ on $[-0.5,0.5]$ with absolute tolerance $10^(-4)$.]

  #activity([4.6])[Keep $M=2$ and the same tolerance but halve the radius to 0.25. Find the first certified order. By what factor does the order-four bound decrease?]

  The first order certified by a particular bound need not be the lowest order that actually works. To rule out a lower order we need evidence that its error exceeds the tolerance somewhere.

  #pagebreak(weak:true)
  #h3[Choosing the interval for the derivative]

  For $g(x)=ln(1+x)$ the second derivative is $-1/(1+x)^2$. Its magnitude grows as $x$ moves towards $-1$. The sign of the step now affects the derivative bound, even when the step length stays fixed.

  #example("4.7",title:"Two directions from the same centre",solution:[
    At zero the linear model is $x$. For a step of $0.2$ we need only $[0,0.2]$. Here $1+t>=1$, so $M=1$ gives
    $ abs(R_1(0.2))<=0.2^2/2=0.02. $
    For a step of $-0.2$ use $[-0.2,0]$. Now $1+t>=0.8$, so $M=1/0.8^2=25/16$, giving
    $ abs(R_1(-0.2))<=25/16 dot 0.2^2/2=0.03125. $
    Both remainders are negative since the second derivative is negative. The tangent overestimates both values.
  ])[Bound the errors in using $0.2$ for $ln(1.2)$ and $-0.2$ for $ln(0.8)$. Which estimate has the smaller guaranteed upper bound?]

  #activity([4.7])[Use $g'''(t)=2/(1+t)^3$ to bound the error of $x-x^2/2$ on $[-0.2,0.2]$. Can you guarantee an absolute error below 0.005 with this bound? What if the interval is restricted to $[0,0.2]$?]

  #panel([Include the path back to the centre])[
    If all target points lie in $[0.1,0.2]$ but the centre is zero, the unknown point can still lie below 0.1. Use the entire interval $[0,0.2]$ for the derivative bound.
  ]

  #pagebreak(weak:true)
  #h2[Limits of Taylor approximation]

  #h3[When moving the centre helps]

  The sensor factor $F(x)=1/(1-x)$ has a singularity at 1. Its derivative of order $n+1$ is $(n+1)!/(1-x)^(n+2)$. At positive inputs close to 1 the denominator can make this very large. Even a valid bound can become uninformative.

  #example("4.8",title:"Two centres for the same target",solution:[
    At zero use $1+x$ to get 1.8. At $a=0.75$ the value is 4 and the slope is 16. The tangent gives $4+16(0.05)=4.8$. The true value is 5, so the absolute errors are 3.2 and 0.2.

    Both intervals end at 0.8. On each, $F''(t)=2/(1-t)^3<=250$. The error bounds are therefore
    $ 125(0.8)^2=80, quad 125(0.05)^2=0.3125. $
    The second bound is 256 times smaller because the step is 16 times shorter and the bound contains its square.
  ])[Compare linear approximations to $F(0.8)$ centred at 0 and 0.75. Compute the actual errors and the Taylor bounds.]

  #activity([4.8])[Move the centre to 0.78. Use the same second derivative bound to estimate the maximum error at 0.8. Calculate the tangent prediction and compare its actual error with your bound.]

  #panel([A forbidden interval])[
    A Taylor polynomial at zero can be evaluated at 1.2. But the interval from 0 to 1.2 crosses a point where $F$ is undefined. Taylor's theorem cannot justify that calculation on this interval.
  ]

  #pagebreak(weak:true)
  #h3[When derivatives run out]

  A Taylor polynomial may exist even when the hypotheses for a Lagrange remainder fail. Check separately what happens at the centre and along the interval.

  #example("4.9",title:"A quadratic model without a third derivative",solution:[
    For $x>0$ the function is $x^3$, and for $x<0$ it is $-x^3$. At zero the difference quotient $abs(h)^3/h$ tends to zero. For $x != 0$ we have $f'(x)=3x abs(x)$. Dividing $f'(h)-f'(0)$ by $h$ gives $3abs(h)$, so $f''(0)=0$. Thus $T_(2,0)=0$.

    The second derivative is $6abs(x)$ everywhere. Its left and right slopes at zero are $-6$ and 6. The third derivative at zero does not exist. Our stated theorem for order two does not apply across zero, yet the exact error is simply $abs(x)^3$.
  ])[Construct the second-order Maclaurin polynomial for $f(x)=abs(x)^3$. Can we use the version of Taylor's theorem stated in this section on $[-1,1]$?]

  #activity([4.9])[For $g(x)=x abs(x)$ find $g'(0)$ from the definition. Show that $g''(0)$ does not exist. Give the linear model at zero and an exact formula for the magnitude of its error.]

  #panel([What a failed hypothesis tells us])[
    A failed hypothesis removes this justification for the conclusion. Direct algebra can still establish an error estimate. For instance, the model in Example 4.9 has absolute error at most $10^(-6)$ whenever $abs(x)<=0.01$.
  ]

  #pagebreak(weak:true)
  #h3[When every derivative exists]

  For a fixed target $x$, the polynomials approach $f(x)$ as $n$ increases exactly when $R_n(x)$ tends to zero. Having a formula for each finite remainder does not guarantee this limit.

  #example("4.10",title:"A function invisible to its Taylor polynomials",solution:[
    First observe that for each integer $m>=0$,
    $ lim_(x->0) abs(x)^(-m) e^(-1/x^2)=0. $
    Set $u=1/x^2$. The expression becomes $u^(m/2)e^(-u)$, which tends to zero because the exponential grows faster than any fixed power.

    Away from zero, every derivative has the form $P(1/x)e^(-1/x^2)$ for some polynomial $P$. Indeed, setting $z=1/x$ and differentiating gives the new polynomial $-z^2 P'(z)+2z^3 P(z)$. Start with $P=1$.

    At zero start with $f(0)=0$. If the current derivative has value zero there, its difference quotient is $P(1/h)e^(-1/h^2)/h$. The limit above makes every term tend to zero. By induction all derivatives at zero exist and vanish. Each is continuous there by the same limit.
  ])[Set $f(0)=0$ and $f(x)=e^(-1/x^2)$ for $x != 0$. Show that all derivatives at zero vanish.]

  #activity([4.10])[Find $T_(n,0)$ for the function in Example 4.10. Evaluate the remainder at $x=1/2$ for every $n$. Can the Taylor polynomials converge to the function throughout any open interval containing zero?]

  The distinction is between shrinking the step at a fixed order and increasing the order at a fixed step. Section 5 introduces notation for comparing quantities as a step shrinks.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 4]

  Taylor's theorem expresses the signed error through a derivative at an intermediate point. Bound that derivative on the entire interval joining the centre and target. A bound below the tolerance certifies the model. A larger bound may leave the question open. For convergence at a fixed target, the remainder must tend to zero as the order increases.

  #h2(numbered:false)[Exercises for Section 4]

  #prompt([4.1])[Find the exact second-order remainder of $x^3$ centred at 2. Determine the largest radius giving absolute error at most 0.008.]

  #prompt([4.2])[Apply the order-zero theorem to $f(t)=sqrt(t)$ between 4 and 9. Find the intermediate point.]

  #prompt([4.3])[For $f(t)=t^4$ at zero and $x=2$, use the linear model to find $xi$. Explain why only one root is admissible.]

  #prompt([4.4])[Trace the auxiliary function proof for $f(t)=t^3$, $a=1$, $x=3$ and $n=1$. Find $K$, $H(t)$ and both interior points.]

  #prompt([4.5])[Use the cubic sine polynomial as an order-four model. Find the largest radius certified by $M=1$ for an absolute tolerance of $10^(-5)$.]

  #prompt([4.6])[Use $M=2$ to find the first Maclaurin order certified for $e^x$ on $[-0.2,0.2]$ with absolute tolerance $10^(-6)$.]

  #prompt([4.7])[Bound the error of the linear approximation to $sqrt(3.8)$ at 4. Give the sign of the error and an interval containing the root.]

  #prompt([4.8])[For $ln(1+x)$ on $[-r,r]$, $0<r<1$, derive a uniform linear error bound. For which radii does it guarantee error at most $1/200$?]

  #prompt([4.9])[Can the order-one theorem be applied to $1/t$ from $-1$ to 1? Evaluate the tangent prediction and the actual signed error.]

  #prompt([4.10])[Let $g(x)=cos x+f(x)$ with $f$ from Example 4.10. Compare the Maclaurin polynomials of $g$ and cosine. Use Taylor's inequality for cosine to find the limit of the signed remainders of $g$ at 1.]
]
