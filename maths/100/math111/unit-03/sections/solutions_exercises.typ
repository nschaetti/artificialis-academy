#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[The terms are $5,2,-1,-4,-7$. Each step subtracts 3, so $a_n=5-3n$. The seventh term has index 6 and equals $-13$.]

    #solution([1.2])[#image("section01/figures/exercise2.svg",width:89%)

The heights are $1/2,4/3,3/4,6/5,5/6,8/7$. Even terms lie above 1. Since $abs(b_n-1)=1/(n+1)->0$, the limit is 1.]

    #solution([1.3])[After any threshold there are both even and odd indices beyond one million. The two values 1 and $-1$ cannot both be within $1/2$ of any single number. A finite initial segment cannot determine a limit.]

    #solution([1.4])[The error is $7/(2n+3)<=7/(2n)$. Given $epsilon>0$ choose $N=floor(7/(2epsilon))+1$. For $n>=N$ this makes the error less than $epsilon$. For 0.01 solve $2n+3>700$, giving $N=349$.]

    #solution([1.5])[The student can always choose $epsilon=2/n$ after seeing $n$. Even the constant sequence 1 would pass that test. Instead fix $epsilon>0$, take $N=floor(1/epsilon)+1$ and use $1/n<=1/N<epsilon$ for all $n>=N$.]

    #solution([1.6])[Divide by $n^2$ to get $(2-1/n^2)/(5+1/n)->2/5$. Rationalise the difference to get $(3n)/(sqrt(n^2+3n)+n)=3/(sqrt(1+3/n)+1)->3/2$, using $n>0$.]

    #colbreak()
    #solution([1.7])[The error from $3/2$ is $abs(cos n)/(2n)<=1/(2n)$. The two bounds $3/2 plus.minus 1/(2n)$ tend to $3/2$.]

    #solution([1.8])[Write $u_n=1+2/(n+1)$. The second term decreases strictly to zero. The first value 2 is the least upper bound. The limit 1 is the greatest lower bound, since the terms eventually fall below any larger number.]

    #solution([1.9])[The map $g(x)=sqrt(6+x)$ is increasing and maps $[1,3]$ into itself. Since $x_1>x_0$, induction gives an increasing sequence bounded above by 3. Its limit satisfies $L^2-L-6=0$. Only 3 lies in $[1,3]$.]

    #solution([1.10])[Solve $L=6-L/2$ to get 4. Subtracting gives $y_(n+1)-4=-(y_n-4)/2$, hence $y_n=4+3(-1/2)^n$. The error is $3/2^n$. We need $2^n>300$, first true at 9.]

    #solution([1.11])[Write $b_n=(1+1/n)^n$. The first expression is $b_n^2(1+1/n)->e^2$. The second is $sqrt(b_(2n))$. Since the even terms also tend to $e$, the limit is $sqrt(e)$.]

    #solution([1.12])[The blank length starts at 1 and is multiplied by $2/3$ each time. Step $n$ adds $1/3(2/3)^(n-1)$ metre. The total is $1-(2/3)^n$ metres. The ratio lies between 0 and 1, so the limits are 0 and 1 respectively.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[We have $S_0=0$, $S_1=1/2$ and $S_2=4/5$. Thus $a_1=1/2$ and $a_2=3/10$. Subtracting $S_(n-1)$ from $S_n$ gives $6/((n+2)(n+3))$. Dividing both parts of $S_n$ by $n$ gives the limit 2.]

    #solution([2.2])[The totals are $6,4,14/3,40/9$. The ratio is $-1/3$, so the sum is $6/(1+1/3)=9/2$.]

    #solution([2.3])[The first term is $40/27$. Dividing by $1-2/3$ gives $40/9$. The full sum from zero is 15. Subtracting $5+10/3+20/9=95/9$ again gives $40/9$.]

    #solution([2.4])[The initial drop contributes 2 metres. Each rebound height is travelled twice. The first height is 1.5 metres and the ratio is $3/4$. The distance is $2+2(1.5)/(1-3/4)=14$ metres.]

    #solution([2.5])[With $n$ terms the error is $(3/2)3^(-n)$. We need $3^n>15000$. Since $3^8=6561$ and $3^9=19683$, take nine terms. The last index is 8.]

    #solution([2.6])[The number is $1/10+6/100+6/1000+...$. The geometric tail has sum $(6/100)/(1-1/10)=1/15$. Adding $1/10$ gives $1/6$.]

    #colbreak()
    #solution([2.7])[Write the term as $1/(k+1)-1/(k+2)$. Summing gives $1/2-1/(n+2)$. The sum is $1/2$ and the remainder is $1/(n+2)$.]

    #solution([2.8])[Use $1/3(1/k-1/(k+3))$. For $n>=3$ the surviving positive terms inside the parentheses are $1,1/2,1/3$. Subtract the reciprocals of $n+1,n+2,n+3$. These vanish in the limit, giving $(1+1/2+1/3)/3=11/18$.]

    #solution([2.9])[The partial sums are $sqrt(n+1)-1$, which grow without bound. Each term is $1/(sqrt(k+1)+sqrt(k))$ and tends to zero. The divergence test alone is inconclusive.]

    #solution([2.10])[Since $1024=2^10$, we get $H_1024>=1+10/2=6$. There are three doublings to $8192=2^13$, so $H_8192-H_1024>=3/2$.]

    #solution([2.11])[The first terms tend to $1/2$ and the second alternate between 1 and $-1$. Both series diverge immediately by the test. The third terms tend to zero, but their totals $H_(n+1)-1$ are unbounded.]

    #solution([2.12])[Both components converge. Linearity gives $4 dot 1-3 dot 1=1$. The original first term is $4/2-3/2=1/2$. Replacing it by zero leaves $1/2$.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[The partial sums are non-decreasing and bounded above by 4. They converge to a value at most 4. For example $a_n=2^(-n)$ satisfies the bound and has sum 1.]

    #solution([3.2])[Since $0<=sin^2 n<=1$, the terms lie between 0 and $1/n^2$. The latter series converges with sum at most 2 by Example 3.1. Thus the given sum is at most 2.]

    #solution([3.3])[For $n>=2$, $sqrt(n^2+4)<=sqrt(2)n$. Each term is at least $1/(sqrt(2)n)$. This positive multiple of the harmonic series diverges.]

    #solution([3.4])[Divide by $1/n^(3/2)$. The ratio is $(1+2/n)/sqrt(1+1/n^5)->1$. The comparison series converges because $3/2>1$.]

    #solution([3.5])[Split the term into $1/n^(3-s)+1/n^3$. The second series converges. The first converges for $3-s>1$, giving $s<2$. At 2 it becomes harmonic and for larger $s$ it is at least as large.]

    #solution([3.6])[On $[2,infinity)$ the denominator is continuous, positive and increasing, so its reciprocal satisfies the test. Substitution $u=ln x$ gives $integral_(ln 2)^infinity 1/u dif u$, which diverges. A second logarithmic factor gives convergence as in Section 3.5.]

    #colbreak()
    #solution([3.7])[The lower bound is $1/(2 dot 11^2)=1/242$ and the upper bound is $1/(2 dot 10^2)=1/200$. Since $1/242>0.004$, ten terms cannot meet the target.]

    #solution([3.8])[The interval width is $1/n-1/(n+1)=1/(n(n+1))$. Half this width is at most 0.0001 if $n(n+1)>=5000$. Since $70 dot 71=4970$ and $71 dot 72=5112$, take 71 terms.]

    #solution([3.9])[The ratio is $(1+1/n)^2/3->1/3$, giving convergence. At $n=5$ the ratio is $12/25<1/2$ and it decreases thereafter. Thus $a_(n+1)<=a_n/2$ for $n>=5$.]

    #solution([3.10])[Cancelling factorials gives $a_(n+1)/a_n=(n/(n+1))^n=1/(1+1/n)^n$. The limit is $1/e<1$, so the series converges.]

    #solution([3.11])[The root tends to $c$. There is convergence for $0<c<1$ and divergence for $c>1$. At $c=1$ the terms approach $1/e$, so the divergence test settles the boundary.]

    #solution([3.12])[The ratio is undefined at every odd index. Comparison with $2^(-n)$ proves convergence. Only $n=2k$ contributes, giving $sum_(k=1)^infinity (1/4)^k=(1/4)/(1-1/4)=1/3$.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[The terms are $-1/2,1/4,-1/6,1/8$. The totals are $-1/2,-1/4,-5/12,-7/24$. Each term is $-1/2$ times the corresponding alternating harmonic term, so the sum is $-(ln 2)/2$.]

    #solution([4.2])[The magnitudes approach $1/2$. Hence the signed terms cannot approach zero. The divergence test is decisive.]

    #solution([4.3])[The magnitudes decrease to zero. Thus $S_4<=S<=S_5$. Adding the fractions gives $1-1/3+1/5-1/7=76/105$ and $S_5=76/105+1/9=263/315$.]

    #solution([4.4])[Solve $1/sqrt(n+1)<=0.01$. We need $n+1>=10000$, so $n=9999$. This odd partial sum is an upper bound because the next term is negative.]

    #solution([4.5])[The six terms sum to 0.4046875. The seventh term is positive with size $1/(7 dot 2^7)=1/896$. Thus the value lies between 0.4046875 and $0.4046875+1/896<0.405804$.]

    #solution([4.6])[In the first series $1/(n^2+4)<=1/n^2$, giving absolute convergence. The second magnitudes decrease to zero but give a tail of the divergent p-series with $p=1/2$. The second series converges conditionally.]

    #colbreak()
    #solution([4.7])[The magnitude divided by $n^(1-p)$ is $(n/(n+1))^p -> 1$. For $p<=1$ the terms fail to tend to zero. For $p>1$ they tend to zero and the derivative of $x/(x+1)^p$ has the sign of $1+(1-p)x$, eventually negative. Alternation gives convergence. It is absolute for $p>2$ and conditional for $1<p<=2$.]

    #solution([4.8])[Every pair sums to zero, so $S_(2k)=0$ and $S_(2k-1)=1/k$. Both tend to zero. The absolute sum through $2k$ is $2H_k$, which diverges. Convergence is conditional.]

    #solution([4.9])[The swap leaves every partial sum from the second onwards unchanged, so the sum is $ln 2$. Deleting the first term subtracts 1, giving $ln 2-1$.]

    #solution([4.10])[The indices are $1,2,4,3,6,8$. The total is $1-1/2-1/4+1/3-1/6-1/8=7/24$. This equals half of $S_4=7/12$.]

    #solution([4.11])[The magnitudes are at most $2^(-n)$, so there is absolute convergence. The triangle inequality bounds the error by $sum_(n=9)^infinity 2^(-n)=1/256$.]

    #solution([4.12])[For $abs(x)<1$ compare $abs(x)^n/n$ with $abs(x)^n$ to obtain absolute convergence. At 1 the series is alternating harmonic and conditionally convergent. At $-1$ every term is $-1/n$, giving divergence to $-infinity$.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[The centre is $-2$. Put $z=x+2$. Then $P_3=1+z/2+z^2/3+z^3/4$. At $-1$ this gives $25/12$. The infinite series there is harmonic and diverges.]

    #solution([5.2])[The distances give $3<=R<=5$. At 6 the distance is 2, so convergence is absolute. At 7 the distance is 3 and the outcome is undecided. At 10 the distance is 6, giving divergence.]

    #solution([5.3])[The ratio limit is $abs(x-1)/2$ away from 1, giving $R=2$. At $-1$ the signs cancel, giving the divergent harmonic series. At 3 the alternating harmonic series starts negative and converges conditionally. The interval is $(-1,3]$.]

    #solution([5.4])[The root tends to $3abs(x)$, so $R=1/3$. At each endpoint the magnitude $(n/(n+1))^n$ tends to $1/e$. Neither endpoint works. The interval is $(-1/3,1/3)$.]

    #solution([5.5])[Write $z=x-1$. Then $1/(3+z)=1/3-z/9+z^2/27-z^3/81+...$ with ratio $-z/3$. Thus $abs(z)<3$, or $-2<x<4$. At either endpoint the term magnitudes stay at $1/3$.]

    #solution([5.6])[Multiply $sum_(n=0)^infinity 3^n x^(2n)$ by $x^2$. The equation $2n+2=10$ gives $n=4$, so the coefficient is 81. The condition $3x^2<1$ gives $R=1/sqrt(3)$.]

    #colbreak()
    #solution([5.7])[The error is $(1/3)^(N+1)/(1-1/3)=1/(2 dot 3^N)$. We need $3^N>500$. Since $3^5=243$ and $3^6=729$, take $N=6$, which uses seven terms. The estimate is $1093/729$.]

    #solution([5.8])[The coefficient of $x^n$ is $sum_(k=0)^n (-1)^k$, equal to 1 for even $n$ and 0 for odd $n$. The series $1+x^2+x^4+...$ agrees with $1/(1-x^2)$ for $abs(x)<1$.]

    #solution([5.9])[Activity 5.10 gives $sum n(n-1)/2^n=4$. Example 5.10 gives $sum n/2^n=2$. Both converge, so their sum is 6.]

    #solution([5.10])[For $abs(x)<1$, integration gives $ln(1+x)=sum_(n=1)^infinity (-1)^(n-1) x^n/n$. At 1 the sum is $ln 2$ by Section 4. At $-1$ it is the negative harmonic series. The interval is $(-1,1]$.]

    #solution([5.11])[After $m$ terms the bound is $1/((2m+1)2^(2m+1))$. At $m=5$ the denominator is 22528. At $m=6$ it is 106496. Thus six terms suffice and five fail the stated bound.]

    #solution([5.12])[At the centre only the constant term survives, so $f(a)=c_0$. After one differentiation the constant is $c_1$, and after two it is $2c_2$. Differentiating again gives $f'''(a)=3 dot 2 dot 1 c_3=6c_3$.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[Write $h=x+1$. The coefficients are $2,0,-3,2$. Thus $P_3=2-3h^2+2h^3$. With $h=0.2$ the estimate is $2-0.12+0.016=1.896$.]

    #solution([6.2])[Taylor’s theorem gives $12(0.2)^5/(5!)=0.000032$ as an upper bound, assuming the stated smoothness hypotheses of the theorem.]

    #solution([6.3])[All derivatives of $g$ vanish at zero. The two series are identical and sum to $e^x$. Only the first function is analytic at zero, since $g$ is positive at every nonzero input.]

    #solution([6.4])[The powers are $2+2k$. For $k=3$ the coefficient is $(-3)^3/(3!)=-9/2$. The derivative is $8! dot (-9/2)=-181440$. The series converges everywhere.]

    #solution([6.5])[Substituting $2x$ gives $2x-(4x^3)/3+(4x^5)/15$. This is also $P_6$. Apply the sine remainder at argument 0.2 to get $(0.2)^7/(7!)<2.54 dot 10^(-9)$.]

    #solution([6.6])[Substitution gives $-sum_(n=1)^infinity (3x)^n/n$. The interval is $[-1/3,1/3)$. At $-1/3$ the sum is $ln 2$. At $1/3$ the negative harmonic series diverges.]

    #colbreak()
    #solution([6.7])[The polynomial is $x/2-x^3/24+x^5/160$. We require $abs(x/2)<=1$. The sums at $-2$ and 2 are $-pi/4$ and $pi/4$, respectively.]

    #solution([6.8])[With $h=x-1$, write $e^(2x)=e^2 e^(2h)=e^2 sum_(n=0)^infinity (2h)^n/(n!)$ for every real $x$. The linear coefficient is $2e^2$, equal to the derivative at 1.]

    #solution([6.9])[Centre 1 lies too far away for convergence. At centre 4 the variable is 0.1. The quadratic gives $ln 4+0.1-0.005=ln 4+0.095$. The error is at most $(0.1)^3/3=1/3000$.]

    #solution([6.10])[For exponent $-1/2$ the coefficients are $1,-1/2,3/8,-5/16$. Substituting $-2x$ gives $1+x+(3x^2)/2+(5x^3)/2$. The radius is $1/2$.]

    #solution([6.11])[The coefficient is $(-1)^7(7+1)=-8$. The radius is 1. At either endpoint the magnitudes $k+1$ do not tend to zero, so both series diverge.]

    #solution([6.12])[Write $u=h+h^2/2$. The expansion is $1/2(1-u+u^2-u^3+...)$. Collecting powers through degree 3 gives $1/2-h/2+h^2/4+0h^3$. For $abs(h)<1/2$ the expanded terms are absolutely summable since $abs(h)+abs(h)^2/2<5/8$. This justifies collecting equal powers.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[We have $E_6=1957/720 approx 2.718056$. The tail is at most $8/(7 dot 7!)<0.000227$. This proves the stated inequalities. The stated interval alone crosses 2.7185, but the sharper upper estimate of 2.718283 just obtained certifies 2.718.]

    #solution([7.2])[Solve $4/(2m+1)<0.001$, giving $m>1999.5$. The first admissible count is 2000. The next term is positive, so the estimate is low.]

    #solution([7.3])[The error is at most $4/11(2^(-11)+3^(-11))<0.000180$. Ten terms in total already beat the direct bound after 2000 terms, which is $4/4001 approx 0.00099975$.]

    #solution([7.4])[Integrating $1-t^2+t^4/2$ gives $1/2-1/24+1/320 approx 0.46145833$. The first omitted contribution is $-1/(42 dot 2^7)$. The approximation is high by at most $1/5376$.]

    #solution([7.5])[The expansion begins $1/2-t^2/24+t^4/720$, so $f(0)=1/2$. The first two terms give $1/2-1/72=35/72$. The next integrated term bounds the error by $1/3600$. The estimate is low.]

    #solution([7.6])[The cubic terms cancel. The numerator is $x^5/120+O(x^7)$, so dividing gives $1/120+O(x^2)$. The limit is $1/120$. The cubic alone omits the first surviving term.]

    #colbreak()
    #solution([7.7])[Even powers cancel in the numerator, leaving $2(x+x^3/6+x^5/120+O(x^7))$. Dividing by $2x$ gives $1+x^2/6+x^4/120+O(x^6)$ and the limit 1.]

    #solution([7.8])[At 0.6 the quadratic gives 1.78. The next term is 0.036 and subsequent ratios are at most 0.15. Hence $e^(0.6)<=1.78+0.036/0.85<2$. At 0.8 the quadratic alone gives 2.12 and the remaining terms are positive. Continuity gives a root and strict increase gives uniqueness.]

    #solution([7.9])[The rule $V_(n+1)=0.9V_n+2$ has fixed point 20. Subtract 20 to obtain $V_n-20=(5-20)(0.9)^n$. Thus $V_n=20-15(0.9)^n$ litres and the limit is 20 litres.]

    #solution([7.10])[The geometric sum is $(3h)/(1-e^(-2h))$. The denominator is $2h+O(h^2)$, so the limit is $3/2$. Direct integration gives $[-3e^(-2t)/2]_0^infinity=3/2$, interpreting the upper endpoint as a limit.]

    #solution([7.11])[Solve $e^(-lambda)=1/3$, giving $lambda=ln 3$ and $B(t)=3^(-t)$. The third minute contributes $B(2)-B(3)=1/9-1/27=2/27$ metre.]

    #solution([7.12])[The coefficients are $0,4/(3pi),4/(5pi)$. Including the fundamental gives $4/pi(1-1/3+1/5)=52/(15pi) approx 1.1035$, about 0.1035 above the target 1.]
  ]
]
