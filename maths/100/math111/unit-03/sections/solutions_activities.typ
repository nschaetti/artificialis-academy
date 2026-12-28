#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[The first piece now has index 0, so $b_k=a_(k+1)=2^(-(k+1))$. The eighth piece is $b_7=1/256$.]

    #solution([1.2])[The next terms are 7, 15 and 31. Since $c_(n+1)+1=2(c_n+1)$, the shifted values double from 4. Thus $c_n=4 dot 2^n-1$. It starts at 3 and $2(4 dot 2^n-1)+1=4 dot 2^(n+1)-1$.]

    #solution([1.3])[At step 10 the gap equals $1/1024$, so step 11 is needed. Both sequences tend to 1. One eventually has zero error and the other has a positive error that can be made arbitrarily small.]

    #solution([1.4])[For $p_n$ the even and odd values are 2.2 and 1.8. The distance stays 0.2 and the sequence diverges. For $q_n$ the values are $2+1/(5n)$ and $2-1/(5n)$ respectively. The distance $1/(5n)$ tends to zero.]

    #solution([1.5])[We need $n>20$ and $n>100/3$, respectively. The smallest thresholds are 21 and 34. Taking 34 for both works because the smaller band is contained in the larger one.]

    #solution([1.6])[The error is $9/(n+1)<=9/n$. For $epsilon>0$ take $N=floor(9/epsilon)+1$. Then every $n>=N$ works. At 0.1 this gives 91. The exact condition is $n+1>90$, so 90 already works.]

    #solution([1.7])[Dividing by $n^2$ gives $(5/n-3/n^2)/(1+1/n^2)->0$. The second quotient equals $1/2$ for every positive index. Its original denominator tends to zero, so direct substitution of the limits fails.]

    #colbreak()
    #solution([1.8])[The absolute value is at most $1/sqrt(n)$, which tends to zero since it equals $sqrt(1/n)$. The outer root tends to 3 by continuity. We have $n>=1$ and the outer radicand is at least 8.]

    #solution([1.9])[The difference is $-1/(n(n+1))$. Thus $b_n$ decreases from 3 towards 2. Its greatest lower bound is 2 and its least upper bound is 3. The sequence $(-1)^n$ is bounded and divergent, while $n$ increases without bound.]

    #solution([1.10])[The difference is $1/((n+1)(n+2))>0$ and $d_n<1$. The theorem gives convergence. Dividing by $n$ gives $1/(1+1/n)->1$.]

    #solution([1.11])[The equation $L=1-L$ gives $1/2$. Starting at zero gives $0,1,0,1,0,1$, which diverges. Starting at $1/2$ gives the constant sequence $1/2$.]

    #solution([1.12])[Subtract 20. The deviations form a geometric sequence starting at 8 with ratio 0.6. Thus $T_n=20+8(0.6)^n$. The deviations at steps 5 and 6 are 0.62208 and 0.373248 degrees. The first qualifying index is 6.]

    #solution([1.13])[The logarithm lies between $(2n)/(n+2)$ and 2, so the first limit is $e^2$. With exponent $3n$ the logarithm is tripled, giving $e^6$.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[We need $2^(-n)<0.01$, or $2^n>100$. Since $2^6=64$ and $2^7=128$, the first step is 7. The remaining fraction is $1/128$.]

    #solution([2.2])[Subtract $(n-1)/n$ from $n/(n+1)$. The numerator after taking a common denominator is $n^2-(n-1)(n+1)=1$. Thus $a_n=1/(n(n+1))$, giving $1/2$ and $1/20$.]

    #solution([2.3])[At $k=2$ the first term is $3/16$. The ratio is $1/4$, giving $(3/16)/(1-1/4)=1/4$. Indices 2 through 6 give five terms.]

    #solution([2.4])[The equation $S=1-S$ suggests $1/2$. Yet $S_(2m)=0$ and $S_(2m+1)=1$. Both values occur arbitrarily late, so the partial sums have no limit.]

    #solution([2.5])[The first term is $27/100$ and the ratio is $1/100$. The sum is $27/99=3/11$. After three blocks the error is $(3/11)10^(-6)$ because the next contribution begins at the seventh decimal place.]

    #solution([2.6])[We need $n+1>1000$, so the first valid index is 1000. The ribbon needs just 10 terms since $2^9<1000<2^10$. Both sums are 1 but the rates of approach differ greatly.]

    #colbreak()
    #solution([2.7])[Inside the parentheses the first fractions are $1/2$ and $1/3$. Their half-sum is $5/12$. Equivalently $3/4-1/3=5/12$. The two final fractions still tend to zero.]

    #solution([2.8])[The differences are $1/3+1/4=7/12$ and $1/5+1/6+1/7+1/8=533/840$. The replacements give $2(1/4)=1/2$ and $4(1/8)=1/2$.]

    #solution([2.9])[Both $H_(2m)$ and $H_m$ would approach $L$, forcing the difference to approach zero. Every such difference is at least $1/2$, which rules this out.]

    #solution([2.10])[Both terms tend to zero. Grouping proves that the harmonic partial sums are unbounded. For $1/2^n$ the finite geometric formula gives totals $1-2^(-n)$ tending to 1.]

    #solution([2.11])[Both separated series diverge. At a common finite cutoff the difference is $H_n-(H_(n+1)-1)=1-1/(n+1)$. Taking the limit only after subtraction gives 1.]

    #solution([2.12])[The sum is $H_(1000+n)-H_1000$. The first quantity grows without bound while the second is fixed. The remaining series diverges.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[The proposed bound grows with the index. For example the series with every term equal to 1 has $S_n=n$ and diverges. Even the harmonic series satisfies $H_n<=n$.]

    #solution([3.2])[Since $2^k-1>=2^(k-1)$ for $k>=1$, the proposed upper bound works. From $k=2$ it sums to $(1/2)/(1-1/2)=1$. The first term is 1, so the series from $k=1$ is bounded by 2.]

    #solution([3.3])[The upper bound diverges, so it gives no finite ceiling. Instead $0<1/(k^2+k)<=1/k^2$ proves convergence. In fact the sum is 1 by telescoping.]

    #solution([3.4])[Choose $b_k=1/k$. The ratio becomes $(5+3/k^2)/(2+1/k^2+1/k^3)->5/2$. This time the comparison series is harmonic, so the given series diverges.]

    #solution([3.5])[A lower bound by a convergent series is insufficient. Take $a_k=1/k^2$ and $b_k=1/k^3$. Both sums converge since $0<b_k<=a_k$, yet $a_k/b_k=k$.]

    #solution([3.6])[The function is continuous, positive and decreasing. The integral is $e^(-1)$, about 0.368. The series sums to $e^(-1)/(1-e^(-1))=1/(e-1)$, about 0.582. Both converge but their values differ.]

    #colbreak()
    #solution([3.7])[The midpoint is $S_10+1/2(1/11+1/10) approx 1.64522$. Its error before rounding is at most $1/220 approx 0.00455$. The partial sum alone misses at least $1/11$, twenty times this maximum error.]

    #solution([3.8])[The bound is $1/(2n^2)$. We need $n^2>=50$, so 8 terms suffice. An upper bound exceeding the target for 7 terms does not by itself prove the actual error exceeds it.]

    #solution([3.9])[For $s>0$, division by $k^(1/2-s)$ gives $1/(1+k^(-s))->1$. Hence $s-1/2>1$ is necessary and sufficient, giving $s>3/2$. For $s<=0$ the denominator is at most 2 and the terms cannot tend to zero.]

    #solution([3.10])[The ratio is $(n+1)/5$, which tends to infinity. The first terms decrease, but after the ratio reaches 1 the terms begin to grow and the series diverges.]

    #solution([3.11])[For $4n+5$ the root tends to $4/3>1$, giving divergence. For $3n+4$ the root tends to 1. But the base is greater than 1 for every $n$, so the terms exceed 1 and the series diverges.]

    #solution([3.12])[The ratio test compares consecutive terms of one sequence. Limit comparison compares two sequences at the same index. In the new problem divide by $1/n$ to obtain $n^3/(n^3+1)->1$. The harmonic comparison gives divergence.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[Adding $1/5$ gives $S_5=47/60$. Subtracting $1/6$ gives $S_6=37/60$. Thus $35/60<37/60<47/60<50/60$. The new interval has width $10/60=1/6$.]

    #solution([4.2])[The terms are $-1,1/3,-1/5,1/7$. Set $k=n+1$ to get $sum_(k=1)^infinity (-1)^k/(2k-1)$. Both the exponent and the denominator must change.]

    #solution([4.3])[The positive square roots increase without bound, so their reciprocals decrease to zero. The difference between these totals is $b_100=1/10$.]

    #solution([4.4])[Each pair contributes $1/(2k)$, so $S_(2m)=H_m/2$ grows without bound. Both lists of terms tend to zero, but for $k>1$ the magnitude rises from $1/(2k)$ to $1/(k+1)$ infinitely often.]

    #solution([4.5])[The midpoint is approximately 0.69109. Its maximum error before rounding is half the interval width, $1/(2 dot 11)=1/22$. Using one endpoint alone gives the bound $1/11$.]

    #solution([4.6])[For nine terms the bound is $1/(10 dot 2^10) approx 0.00009766$. For eight it is $1/(9 dot 2^9) approx 0.000217$. Nine suffice. The additional factor $2^(-(n+1))$ shrinks geometrically.]

    #solution([4.7])[The distance series is the reciprocal-square series. Example 3.1 bounds its sum by 2. The series of signed steps is absolutely convergent, hence the limiting position exists.]

    #colbreak()
    #solution([4.8])[Both sequences of magnitudes decrease to zero for $n>=2$. Substitution $u=ln x$ in the two integrals gives $1/u$ and $1/u^2$ as integrands on $[ln 2,infinity)$. The first absolute series diverges and the second converges. The signed series are respectively conditionally and absolutely convergent.]

    #solution([4.9])[The order begins $-1/2,1,-1/8,1/4,-1/32,1/16$. The absolute series has ratio $1/2$ and sum 2. Hence the rearrangement preserves the original sum $2/3$.]

    #solution([4.10])[The first extra term is $1/(2m+1)$. After the second extra term the net addition is $1/(4m+2)$. Both tend to zero. Thus all three index classes have the same limit. Checking only block endpoints could hide oscillation within blocks.]

    #solution([4.11])[Adding $1/7$ gives $389/420<1$. Adding $1/9$ then gives $1307/1260>1$. Every crossing uses at least one term of the required sign, always in order. Infinitely many crossings exhaust both lists.]

    #solution([4.12])[For $b_n=n^2/3^n$, $b_(n+1)/b_n=(1+1/n)^2/3->1/3$. The absolute series converges. A signed ratio tends to $-1/3$, while the test in Section 3 compares non-negative magnitudes.]

    #solution([4.13])[We have $0<n/(n^3+9)<=1/n^2$, giving absolute convergence. The ratio $((n+1)/n)(n^3+9)/((n+1)^3+9)$ still tends to 1.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[The centre is 0. The coefficients are $0,1,-1/2,1/3,-1/4$. For $n>=1$, $c_n=(-1)^(n-1)/n$. The constant term needs a separate definition because the formula divides by $n$.]

    #solution([5.2])[The signed error is $(-1/2)^7/(3/2)=-1/192$. The polynomial lies above the curve. For $P_7$ the exponent is 8 and the signed error becomes positive.]

    #solution([5.3])[Divergence at distance 4 gives $3<=R<=4$. If $R=4$, the series could converge at 6 and diverge at $-2$. Opposite endpoints need independent tests.]

    #solution([5.4])[The new ratio contains $(n/(n+1))^2$, still tending to 1. The radius is 3. At both ends the magnitudes are $1/n^2$, so convergence is absolute throughout $[-1,5]$.]

    #solution([5.5])[The ratios are $abs(x)/(n+1)->0$ and $(n+1)abs(x)->infinity$ for $x!=0$. Both sums equal 1 at zero. The first radius is infinite and the second is zero.]

    #solution([5.6])[Write $4-x=-(1+(x-5))$. Thus $f(x)=-sum_(n=0)^infinity (-1)^n(x-5)^n$ for $abs(x-5)<1$, or $4<x<6$. The constant is $f(5)=-1$.]

    #colbreak()
    #solution([5.7])[Take $u=-x^3/2$ and multiply by $1/2$. The terms are $1/2-x^3/4+x^6/8-x^9/16$. We need $abs(x)<root(3,2)$. At the positive endpoint the terms alternate between $1/2$ and $-1/2$. At the negative endpoint all terms are $1/2$. Neither series converges.]

    #solution([5.8])[Every coefficient after the constant cancels. The resulting polynomial 1 is defined on all of $RR$. The original two geometric sums can be subtracted only for $abs(x)<1$. In particular we have not assigned a sum to $1+1+...$.]

    #solution([5.9])[The coefficient is $1+2+...+2^n=2^(n+1)-1$. At degree 3 this is $1+2+4+8=15$. Both series converge absolutely for $abs(x)<1/2$. At either endpoint the product series terms fail to tend to zero.]

    #solution([5.10])[The second derivative is $2/(1-x)^3=sum_(n=2)^infinity n(n-1)x^(n-2)$. Multiplication by $x^2$ gives $(2x^2)/(1-x)^3$. Substitution of $1/2$ gives 4.]

    #solution([5.11])[At both endpoints the absolute series is $sum 1/n^2$. Differentiation gives $sum_(n=1)^infinity x^(n-1)/n$. At 1 this diverges. At $-1$ it is alternating harmonic, so only the positive endpoint is lost.]

    #solution([5.12])[The approximation is $1/2-1/24+1/160=223/480 approx 0.464583$. The next term is negative, so this is an overestimate. Its error is at most $1/(7 dot 2^7)=1/896$.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[The new coefficient is $-48/24=-2$, so $P_4(2.1)=2.94-2(0.1)^4=2.9398$. The difference measures the added term. Higher derivatives are still unknown.]

    #solution([6.2])[For $3^k$ the bound is $(3d)^k/(k!)$, still tending to zero. For $k!$ the bound becomes $2^k$. This estimate is inconclusive. A large upper bound alone cannot prove divergence.]

    #solution([6.3])[Every coefficient vanishes. Thus $P_8$ and the full series are identically zero. At $1/2$ the remainder is $e^(-4) approx 0.018316$ for every order. It does not tend to zero.]

    #solution([6.4])[The powers are $2n$ with coefficient $(-1)^n/(n!)$. At $n=3$ the coefficient is $-1/6$, so the sixth derivative is $-720/6=-120$. No term has degree 7, hence the seventh derivative at 0 vanishes.]

    #solution([6.5])[We have $P_4=1-x^2/2+x^4/24=P_5$. The error is at most $(1/2)^6/(6!)=1/46080$. The next nonzero term is negative and the magnitudes decrease at $1/2$, so the polynomial overestimates the cosine.]

    #solution([6.6])[Substitution gives $-sum_(n=1)^infinity x^n/n$ on $[-1,1)$. At $-1$ the value is $ln 2$. At $-2$ the term magnitudes are $2^n/n$, which fail to approach zero, although the function value is $ln 3$.]

    #solution([6.7])[The expansion begins $x^2-x^6/3+x^10/5$. The condition $x^2<=1$ gives radius 1. Both $1$ and $-1$ are squared to 1, so both endpoints give $pi/4$.]

    #colbreak()
    #solution([6.8])[Write $h=x-pi/2$. Then $cos(pi/2+h)=-sin h$, so $P_5=-h+h^3/6-h^5/120$. The linear coefficient is $-1$, agreeing with $-sin(pi/2)$.]

    #solution([6.9])[At centres 1 and 2 the variables are 0.2 and $-0.4$. The fourth magnitudes are 0.0004 and 0.0064 respectively. Centre 1 gives the smaller term. At centre 2 the contributions are all negative, so the alternating bound does not apply there.]

    #solution([6.10])[For 3 the coefficients are $1,3,3,1,0$. The multiplier at $k=3$ vanishes and all later coefficients stay zero. For $-2$ they are $1,-2,3,-4,5$. No multiplier vanishes.]

    #solution([6.11])[The magnitudes are $k+1$ at either endpoint, so both series diverge. At 1 the original function still has the finite value $1/4$. The value at a boundary cannot be inferred from the formula inside the interval.]

    #solution([6.12])[The absolute tail equals $1-(1/2+1/8+1/16)=5/16$. At 1 the alternating error bound is $b_4=5/128$, eight times smaller. The bound from magnitudes ignores cancellation.]

    #solution([6.13])[Write $1-x=(1-a)(1-(x-a)/(1-a))$. The geometric series gives $sum_(n=0)^infinity (x-a)^n/(1-a)^(n+1)$ for $abs(x-a)<abs(1-a)$. The radius is $abs(1-a)>0$.]

    #solution([6.14])[Factor out 4 to obtain $1/4 sum_(k=0)^infinity (-1)^k((x-1)/2)^(2k)$. It converges for $-1<x<3$. At either endpoint the terms have magnitude $1/4$. The complex zeros $1 plus.minus 2i$ are both at distance 2 from 1.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[We have $E_7 approx 2.718253968$ and the upper correction is $9/(8 dot 8!) approx 0.000027902$. The interval crosses several rounding boundaries. It cannot certify five places. Indices 0 through 7 give eight terms.]

    #solution([7.2])[Both next terms are negative, so both estimates are high. Allowing for displayed rounding gives $3.14159118<pi<3.14159935$. The interval crosses 3.141595. It does not certify the fifth decimal place.]

    #solution([7.3])[The next term is positive, so the eight-term estimate is low. It gives approximately 0.746822807. Using outward rounding at both ends gives $0.74682280<V<0.74682427$ litres.]

    #solution([7.4])[The first two alternating sums for the integrand bound it because the term magnitudes decrease for $0<=t<=1$. Integrating gives $17/18<=I<=1$. The four-term estimate lies within these bounds.]

    #solution([7.5])[The numerator is $x^2/2+O(x^3)$ and the denominator is $x^2/2+O(x^4)$. Division by $x^2$ gives limit 1. A linear approximation cancels completely and conceals the quadratic term.]

    #solution([7.6])[The quotient reduces to $tan(x/2)$ because $sin x=2sin(x/2)cos(x/2)$. It behaves like $x/2$. The series give the same result by dividing $x^2/2+O(x^4)$ by $x+O(x^3)$.]

    #colbreak()
    #solution([7.7])[The positive root is $sqrt(3)-1 approx 0.73205$, below 0.739. The missing fourth-order term near this point is about 0.012. Solving the quadratic exactly does not remove the error from replacing cosine.]

    #solution([7.8])[With $W_0=0$, the rule is $W_(n+1)=0.8(W_n+3)=0.8W_n+2.4$. Thus $W_n=12(1-0.8^n)$ and the readings tend to 12 litres. The readings are now taken just before the next refill.]

    #solution([7.9])[The right sum is $R(h)=h e^(-h)/(1-e^(-h))$. Subtraction gives $L(h)-R(h)=h$. The mean at $h=1/4$ is about 1.00520 litres.]

    #solution([7.10])[The constant-rate machine colours 0.25 metre by half a minute. The exponential model colours $1-1/sqrt(2) approx 0.29289$ metre. Both reach 0.5 metre at one minute and agree at every integer time.]

    #solution([7.11])[The fifth harmonic gives $2/pi$ times $pi/2$, which is 1. The second harmonic is absent, so all three products integrate to zero.]

    #solution([7.12])[At $pi/2$ the sines alternate between 1 and $-1$. The sum is $4/pi$ times the alternating odd reciprocal sum $pi/4$, hence 1. At 0 every sine is zero, giving 0 for every finite sum.]
  ]
]
