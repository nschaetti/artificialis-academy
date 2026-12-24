#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[The three standard forms give $4x^(3/2)-5ln x+4^x/(ln 4)+C$. The derivative of the first term is $4 dot 3/2 sqrt(x)$, and the exponential derivative cancels the factor $ln 4$.]

    #solution([1.2])[The proposed derivative is $1/8 dot 1/(1+x^2/4)=1/(2(4+x^2))$. Double the proposed coefficient to obtain $1/2 arctan(x/2)+C$.]

    #solution([1.3])[Write the numerator as $(x+2)(x+3)+1$. The quotient and remainder give $x+3+1/(x+2)$. A primitive is $x^2/2+3x+ln abs(x+2)$. Add independent constants on $(-infinity,-2)$ and $(-2,infinity)$.]

    #solution([1.4])[Put $D=(x-3)^2+4$. This is at least 4. Since $2x+1=(2x-6)+7$, the answer is $ln D+7/2 arctan((x-3)/2)+C$. Its two derivatives give $(2x-6)/D$ and $7/D$ respectively.]

    #solution([1.5])[The derivative of $u=3+cos(e^x)$ is $-sin(e^x)e^x$. Differentiating the cosine supplies the minus sign. The exponential supplies the remaining factor. Integrating $-1/u$ gives $-ln(3+cos(e^x))+C$ since $u>=2$.]

    #colbreak()
    #solution([1.6])[The new endpoints are 1 and 3. Since $x=u^2-1$ and $dif x=2u dif u$, the integral is $2[u^3/3-u]_1^3=40/3$. At 8 and 0 the primitive $2/3(1+x)^(3/2)-2sqrt(1+x)$ takes values 12 and $-4/3$, confirming the difference.]

    #solution([1.7])[The derivative of $x cos x$ is $cos x-x sin x$. Rearrange to obtain the primitive $sin x-x cos x+C$. For the composite sine, $u=x^2$ gives the primitive $-1/2 cos(x^2)+C$ directly.]

    #solution([1.8])[Use $u=cos x$ with limits 1 and 0. The integral becomes $integral_0^1 (1-u^2) dif u=1-1/3=2/3$. This lies between 0 and the integral of $sin x$, which equals 1.]

    #solution([1.9])[The chain rule gives $H'(x)=2x e^(-x^4)$. Opposite inputs give the same upper limit, so $H$ is even. Its minimum is $H(0)=0$. Every other input gives a positive upper limit and the integrand is strictly positive.]

    #solution([1.10])[The right sum is $1/8 sum_(k=1)^8 e^(-(k/8)^2) approx 0.706358$. Add $(1-e^(-1))/8$ for the left sum, approximately 0.785373. Thus $0.7063<G(1)<0.7854$. The lower bound certifies more than 0.70 L. The interval straddles 0.75 L, so these bounds alone do not decide the second question.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[Take $u=2x-1$ and $dif v=e^(3x) dif x$. Then $v=e^(3x)/3$ and $dif u=2 dif x$. The result is $(2x-1)e^(3x)/3-2e^(3x)/9+C$. The first integration supplies one factor $1/3$ and the second supplies another. The extra derivative terms cancel.]

    #solution([2.2])[Take $u=x$ and $v=sin(2x)/2$. The remaining integral of $sin(2x)/2$ has primitive $-cos(2x)/4$. Subtracting gives $x sin(2x)/2+cos(2x)/4+C$. The proposed minus sign makes the two half-sine terms add, giving the unwanted extra $sin(2x)$.]

    #solution([2.3])[Choose $u=ln(1+x)$ and $v=x$. Subtract the integral of $x/(1+x)=1-1/(1+x)$ from $x ln(1+x)$. This gives $(x+1)ln(1+x)-x+C$. Its derivative is $ln(1+x)+1-1$.]

    #solution([2.4])[Take $u=ln x$ and $v=x^2/2$. The boundary term is $e^2/2$ and the remaining integral is $integral_1^e x/2 dif x=(e^2-1)/4$. The difference is $(e^2+1)/4 approx 2.10$. Since $0<=ln x<=1$, the bounds are 0 and $(e^2-1)/2 approx 3.19$.]

    #solution([2.5])[With $u=t$ and $v=Q(t)$ the result is $T Q(T)-integral_0^T Q(t) dif t$. At $T=3$ the product is 27 and the integral is 9, giving 18 litre-minutes. Divide by 9 litres to obtain a mean delivery time of 2 minutes. The increasing rate puts more weight on the later times.]

    #colbreak()
    #solution([2.6])[Take $u=x^2$ and $v=sin x$. Subtract twice the integral of $x sin x$ from $x^2 sin x$. Example 2.3 gives $x^2 sin x+2x cos x-2sin x+C$. Differentiation cancels the terms $2x sin x$ and $-2x sin x$, as well as the cosine terms.]

    #solution([2.7])[With $u=(ln x)^2$ and $v=x$ we obtain $[x(ln x)^2]_1^e-2[x ln x-x]_1^e=e-2$. This is approximately 0.718, between 0 and the interval length $e-1$.]

    #solution([2.8])[Take $u=arctan x$ and $v=x^3/3$. The boundary term is $pi/12$. Subtract one third of $[x^2/2-1/2 ln(1+x^2)]_0^1$. This gives $pi/12-1/6+1/6 ln 2$.]

    #solution([2.9])[Take $u=e^x$ both times. For $I$ the boundary term is $[-e^x cos x]_0^pi=e^pi+1$, giving $I=e^pi+1+J$. For $J$ the boundary term is zero and $J=-I$. Hence $I=(e^pi+1)/2$ and $J=-(e^pi+1)/2$. The sine is positive in the interior, as is $I$.]

    #solution([2.10])[For $n>=1$ take $u=x^n$ and $v=e^x$. Then $[x^n e^x]_0^1=e$, leaving $E_n=e-n E_(n-1)$. From $E_0=e-1$ we get $E_1=1$, $E_2=e-2$ and $E_3=6-2e$. For $0<x<1$, $x>x^2>x^3$. Multiplication by $e^x>0$ and integration give $E_1>E_2>E_3>0$.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[The quotient is $x+2$ and the remainder is $-x-1$. Integrate $x+2-x/(1+x^2)-1/(1+x^2)$ to obtain $x^2/2+2x-1/2 ln(1+x^2)-arctan x+C$. All real inputs are allowed.]

    #solution([3.2])[Factor to obtain $(x-2)(x+2)/((x-2)(x+1))$. The simplified form is $1+1/(x+1)$, with a hole at 2 and a vertical asymptote at $-1$. Use $x+ln abs(x+1)+C$ separately on the three intervals separated by $-1$ and 2.]

    #solution([3.3])[Write $4x+7=A(x+2)+B(x-1)$. Matching coefficients gives $A+B=4$, $2A-B=7$. Substitution at 1 and $-2$ gives $3A=11$ and $-3B=-1$, the same solution. The primitive is $11/3 ln abs(x-1)+1/3 ln abs(x+2)+C$ on each interval avoiding 1 and $-2$.]

    #solution([3.4])[The fraction equals $1/2(1/(x+1)-1/(x+3))$. Evaluation gives $1/2 ln(3/2)$, approximately 0.203. The function decreases from $1/3$ to $1/8$ over a unit interval. These heights bound the answer.]

    #solution([3.5])[Clearing denominators gives $1=A(x+2)+B(2x+1)$. At $-1/2$ and $-2$ we obtain $A=2/3$, $B=-1/3$. Divide the first coefficient by 2 when integrating. The result is $1/3 ln abs(2x+1)-1/3 ln abs(x+2)+C$ on each interval avoiding both roots.]

    #solution([3.6])[Expand $x^2+1=(x-1)^2+2(x-1)+2$. Dividing gives reciprocal powers with coefficients 1, 2 and 2. The family is $ln abs(x-1)-2/(x-1)-1/(x-1)^2+C$ on each side of 1.]

    #colbreak()
    #solution([3.7])[Clearing denominators gives $1=A(x+1)^2+B x(x+1)+D x$. At 0 and $-1$ obtain $A=1$, $D=-1$. The quadratic coefficient gives $B=-1$. Evaluate $[ln x-ln(x+1)+1/(x+1)]_1^2=ln(4/3)-1/6$.]

    #solution([3.8])[Set $Q=(x+1)^2+4$. Since $4x+1=2Q'-3$, the primitive is $2ln Q-3/2 arctan((x+1)/2)+C$ on the real line. The first derivative contributes $(4x+4)/Q$ and the second contributes $-3/Q$.]

    #solution([3.9])[Write $2x^2+x+3=A(x^2+1)+(B x+D)x$. Then $A=3$, $B=-1$, $D=1$. Omitting $B$ would force the quadratic and constant coefficients to agree. Integrate $3/x+(1-x)/(1+x^2)$ to get $3ln abs(x)-1/2 ln(1+x^2)+arctan x+C$ for $x<0$ or $x>0$ separately.]

    #solution([3.10])[The lower value is zero. At 1 the primitive gives $pi/8+1/4$. This is smaller than $pi/4$, the integral of $1/(1+x^2)$, as expected since squaring the denominator reduces the height for $x>0$.]

    #solution([3.11])[Put $u=x^2$. The limits remain 0 and 1. The denominator becomes $(u+1)(u+2)$, so integrate $1/(u+1)-1/(u+2)$. The result is $ln 2-ln 3+ln 2=ln(4/3)$.]

    #solution([3.12])[The primitive $1/2 ln abs(x-1)-1/2 ln abs(x+1)$ differentiates to $1/(x^2-1)$ away from $-1$ and 1. On $[0,2]$ the singularity at 1 makes the integrand unbounded. The endpoint values belong to different branches, so the Fundamental Theorem cannot be applied across 1.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[Choose $u=sin x$ to integrate $u^5$ directly. The result is $(sin^6 x)/6+C$. Choosing cosine would require expanding $(1-u^2)^2$.]

    #solution([4.2])[The product is $(sin^2(2x))/4=(1-cos(4x))/8$. The sine in the primitive vanishes at both ends. The constant contributes $pi/16$.]

    #solution([4.3])[The product is $(cos(4x)+cos(10x))/2$. Its primitive is $(sin(4x))/8+(sin(10x))/20+C$. At $pi/4$ the sine values are 0 and 1, giving $1/20$ after subtracting the lower value.]

    #solution([4.4])[The mixed product integrates to zero by Activity 4.4. The squares contribute $pi/2$ each before scaling. Thus $A pi/2=2pi$ and $B pi/2=-pi/2$, giving $A=4$ and $B=-1$.]

    #solution([4.5])[In the first term use $u=tan x$. In the second replace $tan^2 x$ by $sec^2 x-1$. Subtraction gives $(tan^3 x)/3-tan x+x+C$.]

    #solution([4.6])[With tangent we obtain $integral_0^1 u(1+u^2) dif u=1/2+1/4=3/4$. With secant, reserve $sec x tan x dif x$ to obtain $integral_1^sqrt(2) u^3 dif u=(4-1)/4=3/4$.]

    #colbreak()
    #solution([4.7])[Put $x=2sin theta$. The angle runs from 0 to $pi/6$, where cosine stays positive. The radical cancels the corresponding factor in the differential, leaving $4integral_0^(pi/6) sin^2 theta dif theta=[2theta-sin(2theta)]_0^(pi/6)=pi/3-sqrt(3)/2$.]

    #solution([4.8])[Set $x=2tan theta$. Cancelling the secants gives $1/4 integral_0^(pi/4) cos theta dif theta=sqrt(2)/8$. This is below $2 dot 1/8=1/4$.]

    #solution([4.9])[Take $x=3sec theta$ with an acute angle. Cancellation gives $theta/3+C=(arccos(3/x))/3+C$. The derivative is $1/(x^2 sqrt(1-9/x^2))=1/(x sqrt(x^2-9))$.]

    #solution([4.10])[The upper limit is $b=ln(1+sqrt(2))$. Integrate $cosh^2 u=(1+cosh(2u))/2$ from 0 to $b$. Since $sinh(2b)=2sqrt(2)$, the result is $(b+sqrt(2))/2 approx 1.148$, between 1 and $sqrt(2)$.]

    #solution([4.11])[The denominator becomes $(8+2t^2)/(1+t^2)$. Including the differential gives $integral_0^1 1/(4+t^2) dif t=1/2 arctan(1/2)$.]

    #solution([4.12])[The substitution fails at $pi$. Reflect as in Example 4.13. The second quarter has denominator $5-3cos x$ after reflection, giving $integral_0^1 1/(1+4t^2) dif t=1/2 arctan 2$. Double the sum of the quarters. The two acute angles have reciprocal tangents, so their sum is $pi/2$.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[The truncated area is $3/2-3/R$ and tends to $3/2$. The error is $3/R$, so $R>=3000$.]

    #solution([5.2])[From $L$ to 0 the integral is $(1-e^(2L))/2$. As $L->-infinity$, the exponential vanishes and the answer is $1/2$.]

    #solution([5.3])[The truncated integral is $sin R$. The two sequences give 0 and 1 respectively, so there is no limit. Divergence here occurs through oscillation.]

    #solution([5.4])[Symmetric integration gives zero for every cutoff, hence principal value zero. But $integral_0^R x dif x=R^2/2$ diverges, so the ordinary integral fails.]

    #solution([5.5])[Stop at $b<3$. The primitive $-2sqrt(3-x)$ gives $2sqrt(3)-2sqrt(3-b)$, tending to $2sqrt(3)$ as $b->3^-$.]

    #solution([5.6])[On the left use $u=1-x$ to obtain $integral_0^1 u^(-1/2) dif u=2$. On the right use $u=x-1$ to get $integral_0^2 u^(-1/2) dif u=2sqrt(2)$. The total is $2+2sqrt(2)$.]

    #colbreak()
    #solution([5.7])[Near zero compare with $x^(-p)$. The ratio tends to 1, requiring $p<1$. At infinity compare with $x^(-p-1)$. The ratio $x/(1+x)$ tends to 1, requiring $p>0$. Thus $0<p<1$. At 0 and 1 respectively the tail and the origin give logarithmic divergence.]

    #solution([5.8])[From $t$ to 1 use $[x ln x-x]_t^1=-1-t ln t+t$. The limit is $-1$. The negative sign agrees with $ln x<0$ on $(0,1)$.]

    #solution([5.9])[Since $1<=2+sin x<=3$, compare with $1/x^2$ and $3/x^2$. Their integrals are 1 and 3, so the integral exists and lies between these numbers.]

    #solution([5.10])[Divide by $1/x$. The ratio $sqrt(1+1/x^2)/(1+4/x^2)$ tends to 1. The comparison integral diverges, so the given integral diverges.]

    #solution([5.11])[Example 5.3 gives total area $C pi$, so $C=1/pi$. The probability is $(arctan 1-arctan(-1))/pi=1/2$.]

    #solution([5.12])[Example 5.9 bounds the first tail by $e^(-9)/3$ litres and proves convergence. For the second, $[-e^(-t^2)]_0^R=1-e^(-R^2)$ tends to 1 litre. Exactly $e^(-9)$ litres remain at 3 minutes.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[The left sum is $2(1+3+4)=16$ metres. The right sum is $2(3+4+6)=26$ metres. Non-decreasing speed throughout the six seconds makes these lower and upper bounds.]

    #solution([6.2])[The heights are 0, $1/4$ and 0. Both sums give $1/8$ because the endpoints agree. The integral is $1/2-1/3=1/6$.]

    #solution([6.3])[The second derivative $2/x^3$ is positive. The midpoint sum is $2/3+2/5=16/15$. The trapezoidal sum is $1/2+1/2+1/6=7/6$. They enclose $ln 3 approx 1.09861$.]

    #solution([6.4])[The interval widths are 1, 0.5 and 1.5 hours. Their mean powers are 3, 3.5 and 2 kilowatts. The total is $3+1.75+3=7.75$ kilowatt-hours.]

    #solution([6.5])[After halving the width, the old nodes carry half their previous weights. Each new midpoint receives $h/2$, where $h$ was the old width. Only the $n$ new midpoints need to be evaluated if $T_n$ is stored.]

    #solution([6.6])[The heights are $0,1/16,1,81/16,16$. The result is $77/12$. Subtract $32/5$ to get $1/60$. With $D=2$, $K_4=24$ and $h=1/2$, the bound is also $1/60$.]

    #colbreak()
    #solution([6.7])[The weights sum to 14, giving $14h/3$ instead of $5h$. Five subintervals cannot be grouped into pairs.]

    #solution([6.8])[Here $K_4=1$ and $D=pi$. Solve $pi^5/(180n^4)<=10^(-4)$. The fourth root of $pi^5/0.018$ is about 11.42, giving $n=12$.]

    #solution([6.9])[The positive weights, including $h/3$, sum to one minute. Multiplying by 0.0005 litres per minute bounds the change by 0.0005 litres. The interpolation error remains separate.]

    #solution([6.10])[Use `rules(lambda x: 1/(1+x*x), 0, 1, n)[2]`. The estimates are 0.785392157, 0.785398126 and 0.785398163. The ratios exceed 16 here. A fourth-order bound allows a faster decrease if leading contributions cancel.]

    #solution([6.11])[The indicator is $abs(1.237-1.24)/15=0.0002$. It exceeds the tolerance, so refine again.]

    #solution([6.12])[For four strips the combined bound is $0.0005+76/(180 dot 4^4) approx 0.00215$ litres, too large to certify the result. For eight it is $0.0005+76/(180 dot 8^4) approx 0.000603$ litres, which suffices.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[The primitive is $2sqrt(x)+C$. At zero take $lim_(t->0^+)(4-2sqrt(t))=4$. At infinity $2sqrt(R)-4$ grows without bound.]

    #solution([7.2])[Put $u=x^2$ and integrate $1/2(1-1/(1+u))$ from 0 to 1. This gives $(1-ln 2)/2$. Alternatively divide first to get $x-x/(1+x^2)$ with primitive $x^2/2-1/2 ln(1+x^2)$.]

    #solution([7.3])[Set $u=1+x^2$. By parts the result is $1/2[u ln u-u]_1^2=ln 2-1/2$. It lies between 0 and $(ln 2)/2$ since $0<=ln(1+x^2)<=ln 2$.]

    #solution([7.4])[With $u=cos x$ reverse the limits to cancel the minus sign. Split $1/(9-u^2)$ as $1/6(1/(3-u)+1/(3+u))$. Evaluation from 0 to 1 gives $(ln 2)/6$.]

    #solution([7.5])[The proposed formula needs $x>1$. Use $ln abs(ln x)$ on both $(0,1)$ and $(1,infinity)$, with independent constants. Differentiation gives $1/(x ln x)$. The value is $ln 1-ln 2=-ln 2$.]

    #solution([7.6])[Equal cutoffs about zero give principal value zero. With cutoffs $h,k>0$ the sides are $ln h-ln 2$ and $ln 2-ln k$. Neither has a finite limit, so ordinary convergence fails.]

    #colbreak()
    #solution([7.7])[Integration by parts up to $R$ gives $1/4-(R/2+1/4)e^(-2R)$. The exponential dominates the linear factor, for example $e^(2R)>=2R^2$ for $R>0$. The limit is $1/4$.]

    #solution([7.8])[Use $1/3(1/(x+2)-1/(x+5))$ with a common cutoff. The upper logarithmic ratio tends to zero after taking the logarithm. The answer is $1/3 ln(5/2)$, below $integral_0^infinity 1/(x+2)^2 dif x=1/2$.]

    #solution([7.9])[Reflection about $1/2$ changes the numerator to $1-x$ and preserves the denominator. Adding the two forms gives $2I=J$, hence $I=J/2$.]

    #solution([7.10])[The estimate is $(1+4e^(1/4)+2e^(1/2)+4e^(3/4)+e)/12 approx 1.71831884$. The exact answer is $e-1$. The absolute error is about $0.00003701$, below $e/(180 dot 4^4) approx 0.00005899$.]

    #solution([7.11])[Straight segments form a triangle of area 4 litres. The parabola $4t(2-t)$ also fits all readings. Its integral from 0 to 2 is $16/3$ litres. The readings alone cannot select a model.]

    #solution([7.12])[The new lead has derivative $(1-4t)e^(-t^2)$, so it peaks at $1/4$ minute, then decreases strictly. At one minute the first volume is at most 1 litre and the second is $2(1-e^(-1))>1$. Continuity gives one positive tie and strict decrease excludes another.]
  ]
]
