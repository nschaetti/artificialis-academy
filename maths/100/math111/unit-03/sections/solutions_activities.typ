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
