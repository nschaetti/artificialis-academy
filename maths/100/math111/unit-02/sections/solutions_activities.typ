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
