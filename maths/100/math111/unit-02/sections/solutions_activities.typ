#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[The family is $x^4+2^x/(ln 2)+3cos x+C$. The derivative of the exponential contributes a factor $ln 2$ that cancels its denominator. The derivative of the cosine term is $-3sin x$.]

    #solution([1.2])[The chain rule gives $(1/3)/sqrt(1-x^2/9)$. The square root in the denominator equals $sqrt(9-x^2)/3$. The factors of 3 cancel. Thus the proposed primitive already works on $(-3,3)$.]

    #solution([1.3])[Expand the first product to $x^2-4$ and integrate to obtain $x^3/3-4x+C$. In the second preserve the sixth power. With $u=x^2-4$, $x dif x=1/2 dif u$, giving $(x^2-4)^7/14+C$.]

    #solution([1.4])[The factorisation $(x+1)(x+2)$ gives quotient $x+2$ and zero remainder. The family is $x^2/2+2x+C$ on each interval. The original expression excludes $-1$, so the two intervals may have independent constants.]

    #solution([1.5])[Write $D=(x-2)^2+4$ and $x+1=1/2(2x-4)+3$. The result is $1/2 ln D+3/2 arctan((x-2)/2)+C$. The inverse tangent term differentiates to $3/D$. The logarithm contributes $(x-2)/D$.]

    #solution([1.6])[Set $u=2+sin(ln x)$. The derivative of $ln x$ supplies $1/x$ and that of the sine supplies $cos(ln x)$. Thus the answer is $ln(2+sin(ln x))+C$. The inner expression is at least 1 for every positive input.]

    #colbreak()
    #solution([1.7])[The endpoints become 1 and 2. The integral is $2[u^3/3-u]_1^2=2(2/3+2/3)=8/3$. The original integrand is positive except at the left endpoint, so the sign agrees.]

    #solution([1.8])[The derivative is $sin x+x cos x$. Remove the extra sine by adding $cos x$, whose derivative is $-sin x$. Thus the family is $x sin x+cos x+C$.]

    #solution([1.9])[Write $sin^3 x=(1-cos^2 x)sin x$ and use $u=cos x$. The result is $-cos x+(cos^3 x)/3+C$. Its derivative is $sin x(1-cos^2 x)$. The square gives $x/2-sin(2x)/4+C$, whose derivative is $(1-cos(2x))/2$.]

    #solution([1.10])[The integral over a zero-length interval is zero. The Fundamental Theorem gives $G'(x)=e^(-x^2)>0$ and the chain rule gives $G''(x)=-2x e^(-x^2)$. For positive $x$ the graph rises with decreasing slope.]

    #solution([1.11])[All interior heights cancel in the difference between the sums. The width is $1/n$, so the gap is $(1-e^(-1))/n$. We need $n>100(1-e^(-1)) approx 63.212$, giving 64 strips. The midpoint error is at most half the gap, below 0.005 L.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[We have $u'=1$ and $v=sin x$. Thus $integral x cos x dif x=x sin x-integral sin x dif x=x sin x+cos x+C$. Differentiation gives $sin x+x cos x-sin x=x cos x$.]

    #solution([2.2])[The product gains $5(3x+1)=15x+5$. The integral being subtracted gains a primitive of $5 dot 3$, for which we can take $15x$. The net extra term is 5, absorbed into the final constant.]

    #solution([2.3])[For $u=x$ the remaining integrand is $-e^(-3x)/3$. For $u=e^(-3x)$ it is $-3x^2 e^(-3x)/2$, which has higher polynomial degree. The first route gives $-x e^(-3x)/3-e^(-3x)/9+C$. The derivative terms $-e^(-3x)/3$ and $e^(-3x)/3$ cancel.]

    #solution([2.4])[The chain rule gives $2/(2x)=1/x$. Take $u=ln(2x)$ and $v=x$ to obtain $x ln(2x)-x+C$. Splitting the logarithm first gives $x ln 2+x ln x-x+C$, the same family.]

    #solution([2.5])[The boundary product is $[x sin x]_0^(pi/2)=pi/2$. At zero the product is zero. The remaining integral of sine is 1, so the result is $pi/2-1$. The comparison gives $0<=pi/2-1<=pi/2$ because the integral of cosine here is 1.]

    #solution([2.6])[The blue area is $[x^4/4]_0^1=1/4$. The horizontal width is $y^(1/3)$, so the orange area is $integral_0^1 y^(1/3) dif y$. Substituting $y=x^3$ gives $integral_0^1 3x^3 dif x=3/4$. The total is 1.]

    #colbreak()
    #solution([2.7])[Here $P=x^2/2-x/2+1/4$ and $P'=x-1/2$. Hence $2P+P'=x^2$. For the second integral take $u=x^2$ and $v=e^x$. Subtracting twice the primitive in Example 2.1 gives $e^x(x^2-2x+2)+C$.]

    #solution([2.8])[The primitive gives $pi^2-2$ at $pi$ and 2 at zero. The difference is $pi^2-4$, approximately 5.87. The upper bound is $pi^2 integral_0^pi sin x dif x=2pi^2$, so the value is consistent.]

    #solution([2.9])[Integrating the comparison gives bounds 0 and $pi/8 approx 0.393$. The answer $pi/4-1/2 approx 0.285$ is inside. For the second integral, evaluate $[x arctan x-1/2 ln(1+x^2)]_0^1=pi/4-1/2 ln 2$.]

    #solution([2.10])[Substitution gives $J(x)=(e^x(sin x-cos x)+1)/2$. This vanishes at zero. The product rule gives $J'(x)=e^x sin x$ because the cosine terms cancel. The full family is $1/2 e^x(sin x-cos x)+C$.]

    #solution([2.11])[We have $S_7=6/7 dot 8/15=16/35$ and $S_8=7/8 dot (5pi)/32=(35pi)/256$. At $n=1$ the factor $u$ is the constant 1. The lower product is $-1$, so the boundary term is $[-cos x]_0^(pi/2)=1$, not zero.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[The quotient is $2x-1$ and the remainder is $-2x+4$. Indeed, $(2x-1)(x^2+1)-2x+4=2x^3-x^2+3$. The denominator is at least 1, so all real inputs are allowed.]

    #solution([3.2])[The extended domain now has two intervals separated by $-2$, so two independent constants remain. On $[0,2]$ the integral is $[x-ln(x+2)]_0^2=2-ln 2$. Near $-2$ the function is unbounded regardless of any assigned value at that single point.]

    #solution([3.3])[The equations $A+B=5$ and $A-B=-1$ give $A=2$, $B=3$. For $B=0$ the numerator must be a multiple of $x+1$, for instance $5x+5$. This factor cancels, leaving a hole at $-1$ for a non-zero multiple.]

    #solution([3.4])[At $0,-1,-2$ the equations are $3=2A$, $1=-B$ and $-1=2C$. Thus $A=3/2$, $B=-1$, $C=-1/2$. At 1 the right side is $3/2-1/2-1/6=5/6$. A non-zero quadratic difference can vanish at one point, so one check alone cannot prove equality.]

    #solution([3.5])[The first logarithm contributes $3/2 ln 3$ and the second contributes $2ln(4/3)$. The result is $ln(16/sqrt(3))$. The interval from 0 to 2 contains $1/2$, where the integrand is unbounded. The ordinary integral does not exist there.]

    #solution([3.6])[On $(-1,1)$ use $x^2/2+2x+4ln(1-x)-ln(1+x)+C$. The derivative of the first logarithmic term is $-4/(1-x)=4/(x-1)$. The second contributes $-1/(1+x)$. Adding $x+2$ gives the required decomposition.]

    #colbreak()
    #solution([3.7])[Write $2x-5=2(x-1)-3$. The terms are $2/(x-1)$ and $-3/(x-1)^2$. The primitive is $2ln abs(x-1)+3/(x-1)+C$ on each side of 1. Differentiating the positive reciprocal gives the required negative square term.]

    #solution([3.8])[At 2 the equation is $13=3+2B+12$, giving $B=-1$. The five terms are $A/x+B/x^2+D/(x+1)+E/(x+1)^2+H/(x+1)^3$. There are five unknowns.]

    #solution([3.9])[With $Q=(x-2)^2+9$, the first numerator is $2Q'$, giving $2ln Q+C$ with no inverse tangent. The second gives $2arctan((x-2)/3)+C$ with no logarithm.]

    #solution([3.10])[The substitution gives $integral u^(-2) dif u=-1/u+C$. Add the primitive from Example 3.10 to obtain $-1/(1+x^2)+1/2 arctan x+x/(2(1+x^2))+C$. The first term contributes $2x/(1+x^2)^2$ and the last two together contribute $1/(1+x^2)^2$.]

    #solution([3.11])[The polynomial contributes 1. The logarithms give $ln 2+ln(5/2)=ln 5$. The result is $1+ln 5+3(arctan 2-pi/4)$. This is positive, as are the numerator and denominator on $[1,2]$.]

    #solution([3.12])[The new numerator is $u$. Its coefficients over $u+1$ and $u+4$ are $-1/3$ and $4/3$. Integration gives $-1/3 ln 2+4/3 ln(5/4)$. This is smaller than the previous integral because the new integrand is the old one multiplied by $x^2<1$ in the interior.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[Save $cos x dif x$ and set $u=sin x$. The remaining factors give $u^2(1-u^2)$. The primitive is $(sin^3 x)/3-(sin^5 x)/5+C$. Its derivative is $sin^2 x(1-sin^2 x)cos x$.]

    #solution([4.2])[Squaring $(1+cos(2x))/2$ leaves another square. Replace it by $(1+cos(4x))/2$ to obtain $(3+4cos(2x)+cos(4x))/8$. Both cosines integrate to zero. The constant gives $(3pi)/16=S_4$.]

    #solution([4.3])[The difference frequency is $-3$. Since sine is odd, we get $(sin(7x)-sin(3x))/2$. A primitive is $-(cos(7x))/14+(cos(3x))/6+C$. At $pi/2$ the original sum gives $-1$ and the new difference gives 0.]

    #solution([4.4])[The cosine frequencies are $m-n$ and $m+n$. For any nonzero integer $k$, $(sin(k pi))/k=0$. When $m=n$, the first cosine is 1 throughout. Its half contributes $pi/2$.]

    #solution([4.5])[The remaining product is $(u^2-1)u^2$. Integrating gives $(sec^5 x)/5-(sec^3 x)/3+C$. Differentiation gives $(sec^4 x-sec^2 x)sec x tan x$, as required.]

    #solution([4.6])[For $0<x<=pi/4$, $sec x>1$ so its cube is larger. Write $L=ln(sqrt(2)+1)$. The lower endpoint contributes zero in both primitives. The results are $L$ and $(sqrt(2)+L)/2$ respectively.]

    #solution([4.7])[The upper angle is $pi/2$. The integral becomes $4integral_0^(pi/2) cos^2 theta dif theta=pi$. The quarter disk has area $pi dot 2^2/4=pi$.]

    #colbreak()
    #solution([4.8])[The differential supplies $3sec^2 theta$ and the denominator gives $27sec^3 theta$. Integration yields $(sin theta)/9+C=x/(9sqrt(9+x^2))+C$. The derivative simplifies to $(9+x^2-x^2)/(9(9+x^2)^(3/2))$.]

    #solution([4.9])[We have $dif x=-2sec theta tan theta dif theta$. The denominator is $-4sec theta tan theta$. Thus the primitive is $theta/2+C=1/2 arccos(2/abs(x))+C$. Each interval admits its own constant.]

    #solution([4.10])[At the upper limit $sinh u=1$ and $cosh u=sqrt(2)$, hence $e^u=1+sqrt(2)$. The lower limit gives $u=0$. The result $ln(1+sqrt(2)) approx 0.881$ is below $3 dot 1/3=1$.]

    #solution([4.11])[For $u>0$ the factors cancel to give $u+C=ln((x+sqrt(x^2-4))/2)+C$. With $r=sqrt(x^2-4)$ the derivative is $(1+x/r)/(x+r)=1/r$. For $u<0$, $r=-2sinh u$, giving $-u+C$, the same function of $x$.]

    #solution([4.12])[Subtracting a positive cosine makes the denominator smaller. We obtain $integral_0^1 2/(1+3t^2) dif t=2/sqrt(3) arctan sqrt(3)=(2pi)/(3sqrt(3))$, twice the earlier value.]

    #solution([4.13])[Reflection gives Example 4.12. Directly, integrate $1/((t+1/2)^2+3/4)$ from 0 to 1. The primitive is $2/sqrt(3) arctan((2t+1)/sqrt(3))$. The angles differ by $pi/3-pi/6=pi/6$, giving $pi/(3sqrt(3))$.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[The totals are $ln 2,2ln 2,3ln 2$ and $1/2,3/4,7/8$. In general $ln R$ increases without bound, while $1-1/R$ approaches 1.]

    #solution([5.2])[Solve $ln R=10$ to obtain $R=e^10 approx 22026.5$. At 100 the area is only $ln 100 approx 4.61$. Very slow growth can look like a plateau.]

    #solution([5.3])[The left area is $pi/4+pi/2=(3pi)/4$ and the right area is $pi/2-pi/4=pi/4$. The integral over $[0,1]$ was transferred from the right to the left.]

    #solution([5.4])[Divide numerator and denominator by $R^2$. The limit is $1/2 ln(k^2)=ln k$, so take $k=1/3$.]

    #solution([5.5])[The area is $2-2sqrt(1-b)$ and tends to 2 as $b->1^-$, so $2sqrt(1-b)<=0.02$ requires $b>=0.9999$.]

    #solution([5.6])[The left contribution is $ln h -> -infinity$ and the right is $-ln k -> infinity$. Endpoint subtraction gives zero by ignoring the singularity. Equal cutoffs hide the divergence.]

    #colbreak()
    #solution([5.7])[Near zero $3(1-t^(1/3))$ tends to 3. At infinity $3(R^(1/3)-1)$ is unbounded. No exponent satisfies both $p<1$ and $p>1$.]

    #solution([5.8])[The remaining area is $1/(ln R)$, so $R>=e^100$. For exponential decay $e^(-R)<=0.01$ requires only $R>=ln 100 approx 4.605$.]

    #solution([5.9])[Taking reciprocals gives $1/(x+1)>=1/(2x)$. The smaller integral diverges. An upper bound with infinite area gives no information, since even $1/x^2<=1/x$ on this interval.]

    #solution([5.10])[Near zero the ratio is $1/sqrt(1+x^2)->1$. At infinity divide by $x^(-3/2)$ to obtain $1/sqrt(1+1/x^2)->1$. Both tests give convergence.]

    #solution([5.11])[Solve $4/m^2=1/2$ with $m>=2$ to obtain $m=2sqrt(2)$. Every positive multiple of $1/x$ has infinite area on this interval. Zero would give total area zero.]

    #solution([5.12])[Both start at 6 and approach zero. With $u=1+t/4$ the second volume is $24ln(1+T/4)$ litres. It grows without bound and reaches 30 litres at $T=4(e^(5/4)-1)$ minutes.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[The estimate is $0.25(0.939+0.779+0.570+0.368)=0.664$ litres. A brief pulse between sample times could leave every reading unchanged.]

    #solution([6.2])[We need $(1-e^(-1))/n<=0.01$, so $n>=64$. For an increasing function the left endpoints give the lower estimate and the right endpoints the upper one.]

    #solution([6.3])[The two readings give $M_2=0.5(0.939+0.570)=0.7545$ litres. For $M_4$ the times are 0.125, 0.375, 0.625 and 0.875 minutes.]

    #solution([6.4])[The widths are 1 and 2. The areas are $1(2+6)/2=4$ and $2(6+4)/2=10$ litres, giving 14 litres. The longer interval must carry more weight.]

    #solution([6.5])[We get $r'=-2t e^(-t^2)$ and $r''=(4t^2-2)e^(-t^2)$. The sign changes at $1/sqrt(2)$. The contributions can oppose each other, so the global curvature argument does not apply.]

    #solution([6.6])[The estimate is $(0+4+8)/3=4$, equal to $[x^4/4]_0^2$. The cubic term $u^3$ integrates to zero on $[-1,1]$ and its opposite endpoint values also cancel in the rule. Lower powers are exact.]

    #colbreak()
    #solution([6.7])[Eight samples give seven intervals. Apply Simpson’s rule to the first six intervals and one trapezoid to the last. The combined method no longer inherits the pure Simpson bound.]

    #solution([6.8])[The average height is $m^2+h^2/4$. The trapezoid has area $h m^2+h^3/4$ and the integral is $h m^2+h^3/12$. The excess is $h^3/6$ per strip, giving $1/(6n^2)$ overall.]

    #solution([6.9])[For midpoint $n>=sqrt(10^6/12) approx 288.68$, so take 289. Simpson requires $n>=(76 dot 10^6/180)^(1/4) approx 25.49$. Choose 26, the next even integer.]

    #solution([6.10])[The integral is $[3x^2/2+x]_0^2=8$. All three return 8 because a straight line is integrated exactly. An odd count triggers the explicit error before any evaluations.]

    #solution([6.11])[The results are 0.746826121, 0.746824257 and 0.746824141 litres. The value 0.2 belongs to the fourth power. For the pump we can compare successive values but cannot call their difference the exact error.]

    #solution([6.12])[All sampled values at 0, 0.25, 0.5, 0.75 and 1 vanish. Both estimates and the error indicator are zero. The area is $0.05 dot 4/2=0.1$. Split at the known edges and peak to integrate each linear part exactly.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[With $h=1/2$, $S_2=(1+4(0.8)+0.5)/6=47/60$. It falls short by $pi/4-47/60 approx 0.002065$. Other curves through the readings can have different areas.]

    #solution([7.2])[Set $u=e^x$ to obtain $integral_1^2 u^2/(1+u) dif u$. Division gives $u-1+1/(1+u)$. Evaluating $[u^2/2-u+ln(1+u)]_1^2$ gives $1/2+ln(3/2)>0$.]

    #solution([7.3])[The new upper bound is 2. The result is $1/2[-(u+1)e^(-u)]_0^2=(1-3e^(-2))/2$. Using $sqrt(2)$ as the new limit would stop at $x=2^(1/4)$.]

    #solution([7.4])[The new denominator is larger on the open interval. The new integral is $integral_0^1 1/(4+u^2) dif u=1/2 arctan(1/2) approx 0.232$, smaller than $(ln 3)/4 approx 0.275$.]

    #solution([7.5])[Both approach $-infinity$, since the absolute ratios are $h/(2-h)$ and $h/(2+h)$. The left integral tends to $-infinity$ and the right to $infinity$. The integral diverges.]

    #solution([7.6])[Here $cos x dif x=dif u$ is present. A primitive is $(sin^2 x)/2$ on the entire interval. Its endpoint values agree. The positive and negative halves cancel, giving zero.]

    #colbreak()
    #solution([7.7])[The derivative of $-e^(-x^2)$ is $2x e^(-x^2)$. The definite integral is $1-e^(-1)$. Any primitive differing by a constant gives the same answer.]

    #solution([7.8])[The bound is about $6.44 dot 10^(-6)$. The permitted interval crosses 0.746825, so this particular bound cannot certify the rounding. The estimate still agrees with the reference value to five places.]

    #solution([7.9])[The primitive gives $pi/8-(ln 2)/4$. Reflection maps the first half to the second half, so it no longer produces a second expression for the same integral. The integrand is smaller on the first half.]

    #solution([7.10])[The coefficient becomes $1/(a-1)$ and the answer is $(ln a)/(a-1)$. This tends to 1 by the derivative of $ln$ at 1. Direct integration of $1/(x+1)^2$ also gives 1.]

    #solution([7.11])[At one minute $D(1) approx 0.746824-0.632121=0.114703$ litres using rounded inputs. The second rate is twice the first, but the first vessel still contains more water.]

    #solution([7.12])[The bracket is 80.52 to 80.58 seconds. Its midpoint is 80.55 seconds with error at most 0.03 second. Halving the count multiplies the bound by 16, giving about 0.0000775 litre, too large to guarantee that sign.]
  ]
]
