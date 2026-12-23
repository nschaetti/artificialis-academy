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
