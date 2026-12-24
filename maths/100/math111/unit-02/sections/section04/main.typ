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
  #h1(new-page:false)[Trigonometric and Hyperbolic Integration]
  #h2[Integrals involving trigonometric functions]

  Compare $sin^3 x cos^2 x$ with $sin^2 x cos^2 x$. Removing just one sine changes the most convenient first step. In the first product we can keep a single sine for a differential and express everything else in terms of cosine. Try doing that in the second product. Which factor is left over?

  Throughout this section angles are measured in radians. We write $sin^3 x$ for $(sin x)^3$. This is different from $sin(3x)$, where the factor 3 changes the angle.

  #example("4.1",title:"Keeping one sine for the differential",solution:[
    Write $sin^3 x=sin^2 x sin x$ and replace the square by $1-cos^2 x$. Set $u=cos x$, so $dif u=-sin x dif x$. Then
    $ integral sin^3 x cos^2 x dif x
      &= -integral (1-u^2)u^2 dif u \
      &= -u^3/3+u^5/5+C \
      &= -(cos^3 x)/3+(cos^5 x)/5+C. $
    Differentiation gives $sin x cos^2 x(1-cos^2 x)$, exactly the original product.
  ])[Find a primitive of $sin^3 x cos^2 x$. Explain the minus sign in the transformed integral.]

  #activity([4.1])[Swap the powers and integrate $sin^2 x cos^3 x$. Which factor now supplies the differential? Check your answer by differentiation.]

  #panel([An odd power supplies a spare factor])[
    For non-negative integer powers, an odd sine power suggests $u=cos x$. An odd cosine power suggests $u=sin x$. If both powers are odd either route works. Compare the powers that will need expanding.
  ]

  #pagebreak(weak:true)
  #h3[When both powers are even]

  Removing a single factor from an even power leaves an odd one. Instead, use the double-angle identities to reduce the powers:
  $ sin^2 x=(1-cos(2x))/2, quad cos^2 x=(1+cos(2x))/2. $
  To recover these signs without a table, set $x=0$. The sine square must vanish and the cosine square must equal 1.

  #example("4.2",title:"Reducing two squares together",solution:[
    The product $sin x cos x$ is half of $sin(2x)$. Square this identity, then reduce the remaining square:
    $ sin^2 x cos^2 x=1/4 sin^2(2x)=(1-cos(4x))/8. $
    Hence
    $ integral sin^2 x cos^2 x dif x
       =x/8-(sin(4x))/32+C. $
    The factor 32 comes from the 8 in the identity and a factor of 4 from integrating the cosine.
  ])[Integrate the second product from the opening question. Look for a way to avoid multiplying out two double-angle formulas.]

  #activity([4.2])[Use $cos^4 x=(cos^2 x)^2$ to express $cos^4 x$ as a constant plus multiples of $cos(2x)$ and $cos(4x)$. Integrate from 0 to $pi/2$ and compare with $S_4$ from Section 2.]

  #h3[An independent check using an average]

  Over $[0,pi/2]$ the cosine in Example 4.2 completes one cycle. Its integral vanishes, leaving area $pi/16$. Dividing by the interval length gives an average of $1/8$. Since $sin^2(2x)$ varies between 0 and 1, the original product ranges from 0 to $1/4$. The average lies halfway between these extremes.

  #pagebreak(weak:true)
  #h2[Products of trigonometric functions]

  For $sin(5x)cos(2x)$ the angles differ. The identity $sin^2 x+cos^2 x=1$ does not combine these factors. Instead write the addition and subtraction formulas:
  $ sin(A+B)&=sin A cos B+cos A sin B, \
    sin(A-B)&=sin A cos B-cos A sin B. $
  Add the equations. The unwanted terms cancel. The corresponding cosine formulas give two more identities.

  #panel([Product-to-sum identities])[
    $ 2sin A cos B &= sin(A+B)+sin(A-B), \
      2cos A cos B &= cos(A-B)+cos(A+B), \
      2sin A sin B &= cos(A-B)-cos(A+B). $
  ]

  #example("4.3",title:"Separating angular frequencies",solution:[
    The sum and difference of the angles are $7x$ and $3x$. Thus
    $ integral sin(5x)cos(2x) dif x
      &=1/2 integral (sin(7x)+sin(3x)) dif x \
      &=-(cos(7x))/14-(cos(3x))/6+C. $
    Each new frequency has its own divisor. Differentiate to recover half the sum of the two sines.
  ])[Integrate $sin(5x)cos(2x)$ by replacing the product with a sum.]

  #activity([4.3])[Exchange the frequencies and integrate $sin(2x)cos(5x)$. Why does one sign change? Evaluate both transformed integrands at $x=pi/2$ as a quick check.]

  The difference angle can also be zero. When you multiply two cosines of equal frequency, the term $cos(0)$ is the constant 1. Integrate it as a constant before dealing with the oscillating term.

  #pagebreak(weak:true)
  #h3[When two oscillations cancel]

  Compare the shaded areas on $[0,pi]$. On the left, the positive and negative regions balance. On the right the product is a square, so all contributions are non-negative.

  #pair("freq3","freq2",[Different frequencies],[Matching frequencies])

  #example("4.4",title:"Testing for a matching frequency",solution:[
    For the left graph, the product is $1/2(cos x-cos(5x))$. Its integral is
    $ 1/2 [sin x-(sin(5x))/5]_0^pi=0. $
    For the right graph, $sin^2(2x)=(1-cos(4x))/2$. Only the constant term survives integration. The result is $pi/2$.
  ])[Find both signed integrals and explain why matching the frequencies changes the answer.]

  #activity([4.4])[For positive integers $m$ and $n$ with $m!=n$, apply the same identity to $sin(m x)sin(n x)$. Why do both cosine terms integrate to zero on $[0,pi]$? What changes when $m=n$?]

  Two functions are called *orthogonal* on an interval when the integral of their product is zero. For example, suppose a measured signal is $s(x)=3sin(2x)+5sin(3x)$. Multiply it by $sin(2x)$ and integrate on $[0,pi]$. By linearity the second term vanishes and the first gives $(3pi)/2$. Multiplying by $2/pi$ recovers the coefficient 3. This calculation anticipates a central idea of Fourier analysis.

  #pagebreak(weak:true)
  #h2[Integrals involving tangent and secant]

  Recall that $tan x=(sin x)/(cos x)$ and $sec x=1/(cos x)$. Work on an interval where $cos x!=0$. Divide the Pythagorean identity by $cos^2 x$ and recall the derivatives:
  $ 1+tan^2 x=sec^2 x, quad
    (tan x)'=sec^2 x, quad (sec x)'=sec x tan x. $
  These formulas offer two possible differentials. Look at the factors that would remain after reserving each one.

  #example("4.5",title:"Saving a secant square",solution:[
    Reserve $sec^2 x dif x$ for $dif u$ with $u=tan x$. The other secant square becomes $1+u^2$. We obtain
    $ integral tan^2 x sec^4 x dif x
       &=integral u^2(1+u^2) dif u \
       &=(tan^3 x)/3+(tan^5 x)/5+C. $
    Differentiating gives $(tan^2 x+tan^4 x)sec^2 x$. Factor out $tan^2 x$ to recover the original integrand.
  ])[Find a primitive of $tan^2 x sec^4 x$.]

  #activity([4.5])[For $tan^3 x sec^3 x$ reserve $sec x tan x dif x$ and put $u=sec x$. Convert the remaining tangent square, integrate and check the derivative.]

  #h3[When tangent appears alone]

  Two short calculations help with other powers. First, put $u=cos x$ in the quotient for tangent. Then use the identity for a tangent square:
  $ integral tan x dif x &= -ln abs(cos x)+C, \
    integral tan^2 x dif x &= integral (sec^2 x-1) dif x=tan x-x+C. $
  The logarithm needs an absolute value because cosine can be negative on an entire interval where tangent is defined.

  #pagebreak(weak:true)
  #h3[The primitive of secant]

  A single secant supplies neither of the differentials in Example 4.5. Look for a logarithmic derivative instead. The derivatives of secant and tangent have a common factor:
  $ (sec x+tan x)'=sec x tan x+sec^2 x
     =sec x (sec x+tan x). $
  Since $(sec x+tan x)(sec x-tan x)=1$, neither factor vanishes where both are defined. We may divide by the sum to obtain
  $ integral sec x dif x=ln abs(sec x+tan x)+C. $

  #example("4.6",title:"A returning integral",solution:[
    Write $I=integral sec^3 x dif x$. Differentiate $sec x$ and integrate $sec^2 x$. Suppressing constants until the end gives
    $ I &=sec x tan x-integral sec x tan^2 x dif x \
       &=sec x tan x-I+integral sec x dif x. $
    Add $I$ to both sides and divide by 2. The result is
    $ 1/2 (sec x tan x+ln abs(sec x+tan x))+C. $
    The return of $I$ is useful for the same reason as in Section 2. The new coefficient lets us solve an equation.
  ])[Use integration by parts to obtain a primitive of $sec^3 x$ on $(-pi/2,pi/2)$.]

  #activity([4.6])[Evaluate $integral_0^(pi/4) sec x dif x$ and $integral_0^(pi/4) sec^3 x dif x$. Which should be larger? Compare the two heights on the interval before calculating.]

  The same primitives apply on any interval that avoids the zeros of cosine. In particular, the values at the endpoints of $[0,pi]$ cannot be used to integrate secant across $pi/2$ by direct subtraction.

  #pagebreak(weak:true)
  #h2[Trigonometric substitutions]

  A square root can hide a right triangle. If $a>0$ and $0<x<a$, the missing side of a right triangle with hypotenuse $a$ and opposite side $x$ has length $sqrt(a^2-x^2)$. The ratio $x/a$ is the sine of the marked angle.

  #align(center,image("figures/sine.svg",width:51%))

  #example("4.7",title:"An area inside a circle",solution:[
    Put $x=2sin theta$ with $0<=theta<=pi/2$. Then $dif x=2cos theta dif theta$ and
    $ sqrt(4-x^2)=2sqrt(cos^2 theta)=2cos theta $
    because cosine is non-negative on this interval. The limits 0 and 1 become 0 and $pi/6$. Hence
    $ integral_0^1 sqrt(4-x^2) dif x
      &=4 integral_0^(pi/6) cos^2 theta dif theta \
      &=[2theta+sin(2theta)]_0^(pi/6)
       =pi/3+sqrt(3)/2. $
    The height on this unit interval lies between $sqrt(3)$ and 2. The value of about 1.913 fits those bounds.
  ])[Find the area under $y=sqrt(4-x^2)$ from 0 to 1.]

  #activity([4.7])[Extend the upper limit to 2. What is the new angle? Evaluate the integral and check it using the area of a quarter disk.]

  For negative $x$ use $-pi/2<=theta<=pi/2$ and the signed value $theta=arcsin(x/a)$. The square root is still $a cos theta$. Choosing this interval avoids an ambiguous sign when we take the square root.

  #pagebreak(weak:true)
  #h3[Choosing between tangent and secant]

  With a sum of squares, $sqrt(a^2+x^2)$ is the hypotenuse. For $sqrt(x^2-a^2)$ with $x>a$, the hypotenuse is $x$ itself. In both drawings the adjacent side has length $a$.

  #pair("tangent","secant",[$x=a tan theta$],[$x=a sec theta$])

  #example("4.8",title:"Returning from an angle to a length",solution:[
    Set $x=2tan theta$ for $-pi/2<theta<pi/2$. Then $dif x=2sec^2 theta dif theta$ and $sqrt(4+x^2)=2sec theta$. Thus
    $ integral 1/sqrt(4+x^2) dif x
       &=integral sec theta dif theta \
       &=ln abs(sec theta+tan theta)+C. $
    The triangle gives $sec theta=sqrt(4+x^2)/2$ and $tan theta=x/2$. The logarithm therefore becomes
    $ ln ((sqrt(4+x^2)+x)/2)+C. $
    The argument is positive even for negative $x$, since $sqrt(4+x^2)>abs(x)$.
  ])[Use a tangent substitution to find a primitive of $1/sqrt(4+x^2)$ on the real line.]

  #activity([4.8])[With $x=3tan theta$, find a primitive of $1/(9+x^2)^(3/2)$. Use the left triangle to express $sin theta$ in terms of $x$. Differentiate the final answer.]

  #pagebreak(weak:true)
  #h3[Handling the outside of an interval]

  The real domain of $1/sqrt(x^2-a^2)$ consists of two separate intervals. For $x>a$ choose $x=a sec theta$ with $0<theta<pi/2$. Here $tan theta$ is positive, so $sqrt(x^2-a^2)=a tan theta$.

  #example("4.9",title:"A secant substitution",solution:[
    For $x>2$, set $x=2sec theta$. Then
    $ dif x=2sec theta tan theta dif theta, quad
      sqrt(x^2-4)=2tan theta. $
    Cancelling the common factor gives
    $ integral 1/(x sqrt(x^2-4)) dif x
       =1/2 integral 1 dif theta=theta/2+C. $
    From the triangle $cos theta=2/x$, so the answer is $1/2 arccos(2/x)+C$. At $x=4$ the angle is $pi/3$, a useful check on the branch.
  ])[Find a primitive of $1/(x sqrt(x^2-4))$ on $(2,infinity)$.]

  #activity([4.9])[For $x<-2$ put $x=-2sec theta$ with the same acute angle. Write the differential and simplify the transformed integral. Recover the angle using $cos theta=-2/x$. Can you write a single formula using $abs(x)$ for the two branches?]

  #panel([Keep the sign until the interval is known])[
    The identity $sqrt(tan^2 theta)=abs(tan theta)$ holds wherever tangent exists. Dropping the absolute value requires a sign check. The analogous issue occurs with cosine in the sine substitution and secant in the tangent substitution.
  ]


  #pagebreak(weak:true)
  #h2[Hyperbolic substitutions]

  In Example 4.8 a tangent substitution left us with a secant to integrate. Could we arrange for the differential to cancel the entire square root? We would need a function whose derivative, when squared, is one more than the square of the function itself.

  #h3[Two functions built from exponentials]

  Define the hyperbolic sine and cosine by
  $ sinh u=(e^u-e^(-u))/2, quad cosh u=(e^u+e^(-u))/2. $
  Differentiating the exponentials gives $(sinh u)'=cosh u$ and $(cosh u)'=sinh u$. Adding and subtracting the definitions gives $cosh u plus.minus sinh u=e^(plus.minus u)$. Multiply the two equations to obtain
  $ cosh^2 u-sinh^2 u=1. $
  Since $cosh u$ is positive, $sqrt(1+sinh^2 u)=cosh u$. This is precisely the cancellation we wanted.

  #example("4.10",title:"A second route to the same logarithm",solution:[
    Put $x=2sinh u$. This covers the real line once because $sinh u$ increases from $-infinity$ to $infinity$. We get
    $ integral 1/sqrt(4+x^2) dif x
      =integral (2cosh u)/(2cosh u) dif u=u+C. $
    To recover $u$, use $e^u=cosh u+sinh u$. This gives
    $ u=ln ((sqrt(4+x^2)+x)/2). $
    This agrees exactly with Example 4.8. Both choices give zero at $x=0$ when $C=0$.
  ])[Revisit the integral of $1/sqrt(4+x^2)$ using hyperbolic sine.]

  #activity([4.10])[Evaluate $integral_0^3 1/sqrt(9+x^2) dif x$ using $x=3sinh u$. At the upper limit find $sinh u$, then $cosh u$, then $e^u$. Check the answer against an upper bound obtained from the maximum height.]

  #pagebreak(weak:true)
  #h3[Which half of the hyperbola?]

  The graph of $cosh u$ has its minimum at $u=0$ and is symmetric about the vertical axis. If $x=2cosh u$, then both $u$ and $-u$ give the same $x$. To work on $x>2$ choose $u>0$. Now $sinh u>0$ and $sqrt(x^2-4)=2sinh u$.

  #example("4.11",title:"A square root in the numerator",solution:[
    Both the radical and the differential supply a factor $2sinh u$. Thus
    $ integral sqrt(x^2-4) dif x=4integral sinh^2 u dif u. $
    Squaring the exponential definitions and adding gives $cosh^2 u+sinh^2 u=cosh(2u)$. Subtract the identity $cosh^2 u-sinh^2 u=1$ to obtain
    $ 2sinh^2 u=cosh(2u)-1. $
    Hence the integral becomes
    $ 2integral (cosh(2u)-1) dif u=sinh(2u)-2u+C. $
    Multiplying the exponential definitions gives $sinh(2u)=2sinh u cosh u$. With $e^u=cosh u+sinh u$ the result is
    $ (x sqrt(x^2-4))/2-2ln ((x+sqrt(x^2-4))/2)+C. $
  ])[Find a primitive of $sqrt(x^2-4)$ for $x>2$.]

  #activity([4.11])[Use the same substitution to integrate $1/sqrt(x^2-4)$ for $x>2$. Differentiate your logarithm. What changes if you choose $u<0$ instead?]

  #panel([Look at the whole integrand])[
    In Example 4.9 the extra factor $x$ in the denominator cancelled the secant in the differential. Here the hyperbolic choice produces a simple square. Predict the factors that will survive before committing to a substitution.
  ]

  #pagebreak(weak:true)
  #h2[Rational trigonometric substitutions]

  Suppose the integrand is $1/(2+cos x)$. Substituting $u=cos x$ would require a sine in the numerator. Instead, we can express both sine and cosine as rational functions of a single variable. This brings the methods of Section 3 back into play.

  #h3[The tangent of half the angle]

  Write $v=x/2$ and $t=tan v$. Divide the double-angle identities by $1=cos^2 v+sin^2 v$, then divide top and bottom by $cos^2 v$. For example,
  $ sin x=(2sin v cos v)/(cos^2 v+sin^2 v)=(2t)/(1+t^2). $
  The numerator for cosine is $cos^2 v-sin^2 v$. Also $(dif t)/(dif x)=1/2 sec^2 v=(1+t^2)/2$. Collecting the results gives
  $ sin x=(2t)/(1+t^2), quad cos x=(1-t^2)/(1+t^2), quad dif x=(2 dif t)/(1+t^2). $

  #example("4.12",title:"Changing the endpoints as well",solution:[
    As $x$ goes from $0$ to $pi/2$, $t$ goes from $0$ to $tan(pi/4)=1$. The denominator simplifies to
    $ 2+cos x=(2(1+t^2)+1-t^2)/(1+t^2)=(3+t^2)/(1+t^2). $
    The differential cancels the common denominator. We obtain
    $ integral_0^1 2/(3+t^2) dif t
       =2/sqrt(3) arctan(1/sqrt(3))=pi/(3sqrt(3)). $
  ])[Evaluate $integral_0^(pi/2) 1/(2+cos x) dif x$.]

  #activity([4.12])[Replace $2+cos x$ by $2-cos x$. Predict which integral is larger. Find the new quadratic denominator and compute the exact value.]

  #pagebreak(weak:true)
  #h3[When the new variable breaks down]

  The function $1/(2+cos x)$ is continuous on $[0,2pi]$. Yet $t=tan(x/2)$ is undefined at $pi$. Both endpoints map to zero. Using just these endpoint values would give a zero integral for a strictly positive function.

  #example("4.13",title:"A full period without crossing a pole",solution:[
    Reflect the second half of the interval by setting $y=2pi-x$. Since $cos(2pi-y)=cos y$, both halves contribute equally. Next reflect the second quarter by setting $y=pi-x$. This time $cos(pi-y)=-cos y$. We obtain
    $ integral_0^(2pi) 1/(2+cos x) dif x
      =2integral_0^(pi/2) (1/(2+cos y)+1/(2-cos y)) dif y. $
    Example 4.12 and Activity 4.12 now give
    $ 2(pi/(3sqrt(3))+(2pi)/(3sqrt(3)))=(2pi)/sqrt(3). $
    The mean height is $1/sqrt(3)$, between the extreme heights $1/3$ and $1$.
  ])[Integrate $1/(2+cos x)$ over a full period using only substitutions that are defined throughout their intervals.]

  #activity([4.13])[Evaluate $integral_0^(pi/2) 1/(2+sin x) dif x$ twice. First reflect the interval with $y=pi/2-x$. Then use the half-angle substitution directly and complete the square in $t^2+t+1$.]

  #panel([Before changing variables])[
    Check where the new variable is defined and how it moves between the endpoints. Here the difficulty at $pi$ belonged to the substitution. In Section 5 we will meet integrals where the original function itself becomes unbounded.
  ]


  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 4]

  Begin by asking which factor could become a differential. If several choices are available, mentally remove that factor and inspect what remains.

  #h3(numbered:false)[Powers and products]

  - For an odd power of sine, save one sine and put $u=cos x$. For an odd power of cosine, save one cosine and put $u=sin x$. If both powers are even, use the double-angle formulas.
  - Products at different frequencies can be expressed as sums. When frequencies agree, watch for a constant term. This term explains why the integral of a sine square over $[0,pi]$ is $pi/2$ for positive integer frequencies.
  - With tangent and secant, reserve $sec^2 x dif x$ or $sec x tan x dif x$ when the remaining factors become a polynomial in the new variable.

  #h3(numbered:false)[Square roots]

  For $a>0$ the following choices keep the indicated radical non-negative. The last two rows cover the positive branch $x>=a$.

  #readings(3,[Radical],[Substitution],[Range],
    [$sqrt(a^2-x^2)$],[$x=a sin theta$],[$abs(theta)<=pi/2$],
    [$sqrt(a^2+x^2)$],[$x=a tan theta$],[$abs(theta)<pi/2$],
    [$sqrt(a^2+x^2)$],[$x=a sinh u$],[$u in RR$],
    [$sqrt(x^2-a^2)$],[$x=a sec theta$],[$0<=theta<pi/2$],
    [$sqrt(x^2-a^2)$],[$x=a cosh u$],[$u>=0$])

  #h3(numbered:false)[Rational expressions]

  With $t=tan(x/2)$, replace sine, cosine and the differential together. Check whether the interval contains an odd multiple of $pi$ before transforming the limits. Finally, check a primitive by differentiation or a definite integral by estimating its sign and size.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 4]

  State your choice of identity or substitution. For indefinite integrals, work on an interval where the integrand is defined.

  #prompt([4.1])[Find a primitive of $sin^5 x cos x$. Explain why one choice of differential requires less expansion than the other.]

  #prompt([4.2])[Evaluate $integral_0^(pi/2) sin^2 x cos^2 x dif x$ using the double-angle formula for sine.]

  #prompt([4.3])[Integrate $cos(3x)cos(7x)$ and evaluate the integral from $0$ to $pi/4$.]

  #prompt([4.4])[A signal $f(x)=A sin(2x)+B sin(5x)$ satisfies $integral_0^pi f(x)sin(2x) dif x=2pi$ and $integral_0^pi f(x)sin(5x) dif x=-pi/2$. Recover both amplitudes.]

  #prompt([4.5])[Integrate $tan^4 x$ by writing it as $tan^2 x(sec^2 x-1)$.]

  #prompt([4.6])[Find $integral_0^(pi/4) tan x sec^4 x dif x$ in two ways, using tangent and then secant as the variable.]

  #prompt([4.7])[Evaluate $integral_0^1 x^2/sqrt(4-x^2) dif x$. Explain the sign of the cosine in your substitution.]

  #prompt([4.8])[Find $integral_0^2 1/(4+x^2)^(3/2) dif x$ using tangent. Check your result against the maximum height times the width.]

  #prompt([4.9])[For $x>3$, integrate $1/(x sqrt(x^2-9))$. Verify the coefficient of the inverse cosine by differentiation.]

  #prompt([4.10])[Use $x=sinh u$ to evaluate $integral_0^1 sqrt(1+x^2) dif x$. Compare your result with the endpoint heights.]

  #prompt([4.11])[Use the half-angle substitution to evaluate $integral_0^(pi/2) 1/(5+3cos x) dif x$.]

  #prompt([4.12])[A student applies $t=tan(x/2)$ to $integral_0^(2pi) 1/(5+3cos x) dif x$ and obtains zero. Explain the error and use symmetry and Exercise 4.11 to find the correct value.]
]
