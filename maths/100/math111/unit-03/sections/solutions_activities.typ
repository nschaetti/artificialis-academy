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
