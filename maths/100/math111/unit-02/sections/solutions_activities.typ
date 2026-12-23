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
