#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Constructing Taylor Polynomials]
  #h2[Matching derivatives]

  In Section 2, both the linear and the quadratic models for $sin x$ at zero gave $x$. Yet at $x=0.5$ the sine is about 0.47943. How can we bend the line towards the curve without changing its height, slope or second derivative at zero?

  Try adding $C x^3$. The first two derivatives of this term vanish at zero. The third derivative is $6C$, so we can adjust it independently. This is the key to building a polynomial one coefficient at a time.

  #example("3.1",title:"The first correction to the sine",solution:[
    For $P(x)=x+C x^3$ we have $P'(x)=1+3C x^2$, $P''(x)=6C x$ and $P'''(x)=6C$. The third derivative of $sin x$ is $-cos x$, which has value $-1$ at zero. Therefore $6C=-1$, giving
    $ P(x)=x-x^3/6. $
    At half a radian we get $1/2-1/48=23/48 approx 0.479167$. The absolute error falls from about 0.02057 to about 0.00026.
  ])[Match the third derivative of the sine at zero. Test the resulting cubic at $x=0.5$ radians.]

  #activity([3.1])[Start from $1+x+x^2/2$ for $e^x$. Add a cubic term to match the third derivative at zero. Evaluate the new model at $x=0.3$ and compare both estimates with 1.349859.]

  #panel([A quick diagnostic])[
    If a proposed cubic has coefficient $-1$ on $x^3$, its third derivative is $-6$. Always distinguish a derivative value from the coefficient it determines.
  ]

  #pagebreak(weak:true)
  #h2[Deriving the general Taylor polynomial]

  #h3[Why the factorial appears]

  Set $h=x-a$. As $h$ changes by exactly the same amount as $x$, differentiating a power of $h$ with respect to $x$ gives the usual power rule. Consider what happens to $h^4$.
  #align(center,table(columns:6,align:center,inset:6pt,stroke:none,
    fill:(i,j)=>if j==0 {rgb("#E4EFF9")},
    [Derivative number],[0],[1],[2],[3],[4],
    [Expression],[$h^4$],[$4h^3$],[$12h^2$],[$24h$],[$24$],
    [Value at $a$],[0],[0],[0],[0],[24]))

  The fourth derivative picks up $4 dot 3 dot 2 dot 1=4!$. A fifth differentiation gives zero. More generally, at $x=a$, the $k$th derivative of $(x-a)^j$ vanishes for $j<k$ because the term has already disappeared. It also vanishes for $j>k$ because a positive power remains. Only $j=k$ contributes, and it contributes $k!$. Use $0!=1$ for the constant term.

  #example("3.2",title:"Reading a coefficient backwards",solution:[
    The cubic and lower terms vanish after four differentiations. The fifth power leaves a multiple of $x-2$, zero at 2. The fourth power contributes $4! dot (-3)=-72$. The fifth derivative at 2 is $5! dot 2=240$.
  ])[For $P(x)=7+(x-2)^3-3(x-2)^4+2(x-2)^5$, find its fourth and fifth derivatives at 2 without expanding.]

  #activity([3.2])[A polynomial in powers of $x+1$ has second, third and fourth derivatives 8, 0 and $-12$ at $-1$. Find the corresponding three coefficients. Could a fifth power affect your answers?]

  #pagebreak(weak:true)
  #h3[From derivative data to a unique polynomial]

  Let $n$ be a nonnegative integer and assume that $f$ has derivatives through order $n$ at $a$. Write $f^((0))=f$ and start with
  $ P(x)=c_0+c_1(x-a)+dots+c_n(x-a)^n. $
  The previous calculation gives $P^((k))(a)=k! c_k$. Matching this with $f^((k))(a)$ forces $c_k=f^((k))(a)/k!$ for each $k$.

  #definition("Taylor polynomial of order n")[
    The polynomial of degree at most $n$ that matches $f$ and its first $n$ derivatives at $a$ is
    $ T_(n,a)(x)=sum_(k=0)^n (f^((k))(a))/(k!) (x-a)^k. $
    The sum stops at $n$. In the displacement notation of Section 2, $P_n(h)=T_(n,a)(a+h)$.
  ]

  This proves existence because the displayed coefficients work. It also proves uniqueness among polynomials of degree at most $n$ because every coefficient is forced. Without the degree restriction we could add any multiple of $(x-a)^(n+1)$.

  #example("3.3",title:"Building a model from measurements",solution:[
    Divide the four readings by $1,1,2,6$ respectively. With $h=x-3$ we obtain
    $ T_(3,3)(x)=5-2h+3h^2-2h^3. $
    At $x=3.1$ the prediction is $5-0.2+0.03-0.002=4.828$.
  ])[At 3 a function has value 5 and successive derivatives $-2,6,-12$. Construct its third-order model and estimate $f(3.1)$.]

  #activity([3.3])[At 2 a function has value 4 and successive derivatives $3,-2,12$. Construct its third-order polynomial. Predict $f(1.9)$ and give a different polynomial with the same four data.]

  #pagebreak(weak:true)
  #h2[Taylor and Maclaurin polynomials]

  A Taylor polynomial centred at zero is called a *Maclaurin polynomial*. We write $T_(n,0)(x)$, or simply $T_n(x)$ when the centre is understood. A change of centre changes the derivative data as well as the powers.

  #example("3.4",title:"Which logarithm should we expand?",solution:[
    The function $ln x$ has no value at zero. At 1 its value and first three derivatives are $0,1,-1,2$. Hence
    $ T_(3,1)(x)=(x-1)-(x-1)^2/2+(x-1)^3/3. $
    Alternatively set $u=x-1$. The function $g(u)=ln(1+u)$ has Maclaurin polynomial $u-u^2/2+u^3/3$. At $x=1.06$ use $u=0.06$ to get $0.06-0.0018+0.000072=0.058272$.
  ])[Estimate $ln(1.06)$ by expanding $ln x$ at 1. Reinterpret the calculation as a Maclaurin approximation.]

  #activity([3.4])[Estimate $ln(4.04)-ln 4$ by writing it as a single logarithm near 1. Then calculate the Taylor polynomial of $ln x$ at 4 through order three and check that it gives the same change.]

  #h3[Order and actual degree]

  The order counts how far we match derivatives. The degree records the highest power with a nonzero coefficient. For the sine at zero the fourth derivative is zero, so $T_(4,0)(x)=x-x^3/6$ has degree three. A zero coefficient still carries information.

  #panel([Choose the centre before differentiating])[
    Check the domain, look for derivatives you can evaluate exactly and keep the displacement small. For instance, to estimate $sqrt(100.2)$ choose 100. At zero the square root lacks even a finite first derivative.
  ]

  #pagebreak(weak:true)
  #h2[Fundamental examples]

  #h3[Repeated derivatives and cycles]

  Some functions have a derivative pattern that makes the coefficient calculation particularly short. The following table gives derivative values at zero. Read along a row, then divide each entry by the factorial in its column.
  #align(center,table(columns:7,align:center,stroke:none,inset:6pt,
    fill:(i,j)=>if j==0 {rgb("#E4EFF9")},
    [$k$],[0],[1],[2],[3],[4],[5],
    [$k!$],[1],[1],[2],[6],[24],[120],
    [$exp$],[1],[1],[1],[1],[1],[1],
    [$sin$],[0],[1],[0],[$-1$],[0],[1],
    [$cos$],[1],[0],[$-1$],[0],[1],[0]))

  Every derivative of the exponential equals the exponential, so at any centre $a$ we have
  $ T_(n,a)(x)=e^a sum_(k=0)^n (x-a)^k/(k!). $

  #example("3.5",title:"Two different fifth-order models",solution:[
    For the sine, only columns 1, 3 and 5 contribute. For the cosine, only 0, 2 and 4 contribute. Thus
    $ S_5(x)=x-x^3/6+x^5/120, quad C_5(x)=1-x^2/2+x^4/24. $
    Differentiating $S_5$ gives $1-x^2/2+x^4/24=C_4(x)$. Here $C_4=C_5$ because the coefficient of $x^5$ vanishes.
  ])[Construct the fifth-order Maclaurin polynomials of sine and cosine. Check the derivative of the sine polynomial.]

  #activity([3.5])[Use the table to obtain the fourth-order polynomial for $e^x$. Evaluate it at $x=-0.2$. Then use $S_5$ at half a radian and compare with Example 3.1.]

  #pagebreak(weak:true)
  #h3[Reciprocals and logarithms]

  Return to the sensor factor $F(x)=1/(1-x)$. Its first three derivatives are $(1-x)^(-2)$, $2(1-x)^(-3)$ and $6(1-x)^(-4)$. Each differentiation raises the denominator power by one and brings down a new factor. At zero this gives $F^((k))(0)=k!$. Dividing by $k!$ leaves 1 in every column.

  #example("3.6",title:"Changing the sign of the input",solution:[
    Replacing $x$ by $-x$ changes the signs of the odd powers. The fourth-order polynomial becomes
    $ 1-x+x^2-x^3+x^4. $
    Multiplication by $1+x$ gives $1+x^5$. Therefore the exact signed error is $-x^5/(1+x)$ for $x != -1$.
  ])[Find the fourth-order Maclaurin polynomial of $1/(1+x)$ and check it by multiplication.]

  The derivative of $g(x)=ln(1+x)$ is this same reciprocal. For $k>=1$ we therefore have $g^((k))(0)=(-1)^(k-1)(k-1)!$. Dividing by $k!$ leaves $(-1)^(k-1)/k$. The constant is zero.

  #activity([3.6])[Write the fourth-order Maclaurin polynomial of $ln(1+x)$. Differentiate it and compare with the reciprocal polynomial in Example 3.6. Explain the missing power.]

  #panel([A finite identity has a wider use])[
    For $x=2$ the polynomial in Example 3.6 gives 11, far from $1/3$. Its exact error is still $-32/3$. Matching derivatives at zero alone gives no promise of small error at 2.
  ]

  #pagebreak(weak:true)
  #h3[Generalised powers]

  Let $f(x)=(1+x)^p$ for real $p$ and $x> -1$. Each differentiation multiplies by the current exponent and reduces that exponent by one. At zero the remaining power of $1+x$ equals 1. The first four terms give
  $ T_(3,0)(x)=1+p x+(p(p-1))/2 x^2+(p(p-1)(p-2))/6 x^3. $
  In general the coefficient of $x^k$ for $k>=1$ is
  $ binom(p,k)=(p(p-1) dots (p-k+1))/(k!). $
  The numerator contains $k$ factors. For a nonnegative integer $p$, all coefficients beyond $p$ vanish, recovering the ordinary binomial formula.

  #example("3.7",title:"A square root near a perfect square",solution:[
    Put $p=1/2$. The coefficient of $x^2$ is $(1/2)(-1/2)/2=-1/8$. The next is $(1/2)(-1/2)(-3/2)/6=1/16$. Hence
    $ sqrt(1+x) approx 1+x/2-x^2/8+x^3/16. $
    Since $104=100(1+0.04)$, the prediction is
    $ 10(1+0.02-0.0002+0.000004)=10.19804. $
  ])[Construct a cubic for $sqrt(1+x)$ at zero. Use it to estimate $sqrt(104)$.]

  #activity([3.7])[Use $p=-1/2$ to construct the cubic for $1/sqrt(1+x)$. Estimate $1/sqrt(1.04)$. Check the signs by multiplying your polynomial by the one in Example 3.7 through degree three.]

  #pagebreak(weak:true)
  #h2[Constructing approximations of composite expressions]

  #h3[Substituting a new input]

  Suppose we want the terms through degree five in $e^(-x^2)$. Differentiating five times would work. Instead observe that a power $u^k$ becomes $(-1)^k x^(2k)$ when $u=-x^2$. The third power of $u$ already has degree six in $x$.

  #example("3.8",title:"Saving three differentiations",solution:[
    Take $1+u+u^2/2$ for the exponential and substitute $u=-x^2$. This gives
    $ T_(5,0)(x)=1-x^2+x^4/2. $
    The polynomial has degree four. At $x=0.2$ it gives $1-0.04+0.0008=0.9608$.
  ])[Construct the fifth-order Maclaurin polynomial of $e^(-x^2)$ and estimate its value at 0.2.]

  #activity([3.8])[Find the Maclaurin polynomial of $ln(1+x^2)$ through degree six. How many nonzero terms of the polynomial for $ln(1+u)$ did you need? Estimate $ln(1.01)$ by taking $x=0.1$.]

  #panel([Why substitution works])[
    Apply the chain rule repeatedly to $f(u(x))$. A term involving the third derivative of $f$ contains three factors that are derivatives of $u$. For example, after three differentiations it contains $(u')^3$. With $u=-x^2$, only $u''$ is nonzero at zero. To get three factors of $u''$ takes six differentiations. Thus only the value and first two derivatives of $f$ at zero can contribute through order five.
  ]

  If the inner value is nonzero, shift the outer centre first. For example, write $e^(2+x^2)=e^2 e^(x^2)$ before substituting.

  #pagebreak(weak:true)
  #h3[Adding and multiplying models]

  For sums, add coefficients of the same power. For products, all pairs of powers whose degrees add to $k$ contribute to the coefficient of $x^k$. For example, the coefficient of $x^2$ in a product is $a_0 b_2+a_1 b_1+a_2 b_0$.

  #example("3.9",title:"A cancellation in a product",solution:[
    Use the two third-order models
    $ (1+x+x^2/2+x^3/6)(1-x^2/2). $
    The quadratic terms cancel. The cubic receives $x^3/6$ from the first factor and $-x^3/2$ from the cross product. Keeping powers through three gives
    $ T_(3,0)(x)=1+x-x^3/3. $
    Although multiplication also produced a fourth power, we omitted the fourth powers of both original functions. We cannot use that coefficient as it stands.
  ])[Find the third-order Maclaurin polynomial of $e^x cos x$. Explain why the quadratic term disappears.]

  #activity([3.9])[Find the polynomial for $e^x sin x$ through degree three. Then subtract the polynomial for $sin x$ to obtain the model of $(e^x-1)sin x$. Verify by multiplying directly.]

  #panel([Why truncation is legitimate])[
    For smooth functions, each differentiation of a product acts on one factor at a time. After $k$ differentiations neither factor has been differentiated more than $k$ times. Matching both factors through order $n$ therefore matches the product through order $n$. Terms of degree above $n$ have zero derivatives through order $n$ at zero and can be discarded.
  ]

  All these operations use finite polynomials. No assertion about an infinite sum is needed.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  Match derivatives at $a$ by using powers of $x-a$. The coefficient of the $k$th power is $f^((k))(a)/k!$. Order $n$ specifies which derivatives to match, even if the highest coefficient vanishes. For composite expressions, choose the target order first and track powers in the final variable. Section 4 will use the next derivative to bound the error.

  #h2(numbered:false)[Exercises for Section 3]

  #prompt([3.1])[At $a=-2$, a function has value 3 and first four derivatives $-1,6,0,-24$. Find $T_(4,-2)$ and predict $f(-1.8)$.]

  #prompt([3.2])[For $P(x)=2-3(x-1)^2+5(x-1)^5$, list the derivative values at 1 from order zero to order five.]

  #prompt([3.3])[Two polynomials of degree at most four match through the third derivative at 2. Describe all possible differences between them. What extra condition makes them identical?]

  #prompt([3.4])[Construct the third-order Taylor polynomial of $e^x$ at 1. Use it to estimate $e^(0.9)$ as a multiple of $e$.]

  #prompt([3.5])[Find the fourth-order Taylor polynomial of $cos x$ at $pi/2$. State its degree and estimate $cos(pi/2+0.1)$.]

  #prompt([3.6])[Find the cubic for $1/x$ at 2 using $h=x-2$. Multiply by $2+h$ to determine the exact signed error.]

  #prompt([3.7])[Use the generalised power formula to construct the cubic for $(1+x)^(1/3)$ at zero. Estimate $root(3,8.24)$.]

  #prompt([3.8])[Find the sixth-order Maclaurin polynomial of $cos(x^2)$. Explain why its degree is less than six.]

  #prompt([3.9])[Construct the fourth-order Maclaurin polynomial of $(1+x)ln(1+x)$. Check by differentiating.]

  #prompt([3.10])[A student squares $1+x$ to find the quadratic model for $e^(2x)=(e^x)^2$. Identify the missing contributions and correct the calculation in two ways.]
]
