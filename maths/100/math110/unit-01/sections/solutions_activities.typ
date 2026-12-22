#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      The gain is 20 litres. The starting volume is now 60 litres, so the relative change is $20/60=1/3$, an increase of $33 1/3 %$. The original loss was measured against 80 litres. With an empty tank the denominator would be zero, so the percentage increase is undefined.
    ]

    #solution([1.2])[
      The secant passes through $(0,12)$ and $(9,24)$. Its slope is $12/9=4/3$ cm per day. After three days it predicts $12+3(4/3)=16$ cm. The observed height is 18 cm, two centimetres higher. The shoot grew faster in the first stage than over the whole period.
    ]

    #solution([1.3])[
      At 1.99 s the position is 3.9601 m. The quotient is $(-0.0399)/(-0.01)=3.99$ m/s. At 2.01 s the position is 4.0401 m and the quotient is $0.0401/0.01=4.01$ m/s. Both suggest 4 m/s. At zero increment the quotient becomes $0/0$. A single photograph supplies no time interval.
    ]

    #solution([1.4])[
      The tangent gives $4+4(0.1)=4.4$ m and $4+4(0.01)=4.04$ m. The actual positions are 4.41 m and 4.0401 m. The respective errors are 0.01 m and 0.0001 m. Reducing the step by a factor of ten reduces the error by a factor of 100. Indeed, the term omitted from $(2+h)^2$ is $h^2$.
    ]

    #colbreak()

    #solution([1.5])[
      We obtain
      $ A_128=64 sin(360 degree/128) approx 3.1403. $
      The polygon supplies a lower bound before rounding. It gives no upper bound by itself. For the disk to round to 3.1403, its area would have to lie between 3.14025 and 3.14035, with endpoints handled according to the rounding convention. In fact $pi approx 3.14159$, so the proposed answer is too small.
    ]

    #solution([1.6])[
      The inner area is $4 sin(45 degree)=2 sqrt(2)$ and the outer area is $8 tan(22.5 degree)$. Rounding outwards,
      $ 2.8284 < D < 3.3138. $
      This interval contains both 3.0 and 3.2, which round differently to one decimal place. The bounds alone cannot establish 3.1.
    ]

    #solution([1.7])[
      At times 0, 0.5, 1, 1.5 and 2 seconds the velocities are 0, 1, 2, 3 and 4 m/s. Since velocity increases, use the left endpoints for the lower estimate and the right endpoints for the upper one.
      $ 0.5(0+1+2+3) &= 3, \
        0.5(1+2+3+4) &= 5. $
      The gap has halved from 4 m to 2 m. The exact displacement is $2^2-0^2=4$ m, between the two estimates.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[
      At inputs near 3 we expect outputs near $10-2(3)=4$. The error is
      $ abs(10-2x-4)=2 abs(x-3). $
      Choose $0<abs(x-3)<0.05$. For instance, 2.96 and 3.04 give 4.08 and 3.92. Both errors are 0.08, below 0.1.
    ]

    #solution([2.2])[
      The new value is 9. The nearby outputs still equal $x+2$ for $x != 2$, so the limit remains 4. Placing the dot at $(2,4)$ makes the value and the limit agree.
    ]

    #solution([2.3])[
      At either input $2 plus.minus d$, the output is $4+d^2$. Both columns therefore read 4.01, 4.0001 and 4.000001. Both approach 4 from above. The graph is an upward-opening parabola with vertex $(2,4)$. The side of approach for the input does not determine the side of approach for the output.
    ]

    #solution([2.4])[
      The square root of 0.99999 rounds to 1.0000. Direct subtraction gives a zero numerator and a quotient of zero. The rewritten expression gives $1/(1+1)=0.5$. In exact arithmetic the square root is slightly less than 1, so the denominator is positive and slightly less than 2. The true quotient is slightly above 0.5.
    ]

    #colbreak()
    #solution([2.5])[
      Fill the point $(2,2)$ and leave $(2,4)$ open. The left-hand limit is still 2 and the right-hand limit is still 4. Only a parcel with mass exactly 2 kg changes price, from four francs to two.
    ]

    #solution([2.6])[
      The condition $5-x>=0$ gives $x<=5$. Only a left-hand approach is possible.
      $ lim_(x -> 5^-) sqrt(5-x)=0. $
      We need $5-x<0.02^2=0.0004$. Thus $4.9996<x<5$ works. The lower endpoint gives exactly 0.02 and is excluded.
    ]

    #solution([2.7])[
      Put $n=500$ in the two families. Both $2/2001$ and $2/2003$ are below 0.001. They give 1 and $-1$ respectively. Sampling at $1/n$ gives $sin(n pi)=0$ every time. Joining only those points would suggest a horizontal line along the axis.
    ]

    #solution([2.8])[
      At $-0.1$ and $-0.01$ the reciprocals are $-10$ and $-100$. At 0.1 and 0.01 they are 10 and 100. The squared reciprocals are 100 at either sign of 0.1 and 10 000 at either sign of 0.01. As $x$ approaches zero from the left, $1/x$ decreases without bound. Only $1/x^2$ grows towards positive infinity on both sides.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[
      The limits are $4-3=1$ cm, $4/3$ with no units, and $4^2+3^2=25$ square centimetres. Only division by the height needs its limit to be non-zero.
    ]

    #solution([3.2])[
      The real cube root approaches $-2$. Eventually $u(x)<0$, so the real square root is undefined there. The quotient $v(x)/u(x)$ tends to zero because the denominator approaches $-8$. The quotient law does not apply to $u(x)/v(x)$. If that quotient is defined arbitrarily close to the point, its magnitude grows without bound there.
    ]

    #solution([3.3])[
      The first denominator approaches 2, so substitution gives $2/2=1$. The second gives $0/0$. Cancelling $x-1$ leaves $x+1$ and gives limit 2. In the third, the numerator approaches 2 while the denominator approaches zero. No finite limit is possible.
    ]

    #solution([3.4])[
      Since $x^2+x-6=(x+3)(x-2)$, the quotient equals $x-2$ for $x != -3$. Its limit is $-3-2=-5$. Fill the hole at $(-3,-5)$.
    ]

    #solution([3.5])[
      For $h != 0,-a$, combining the reciprocals gives
      $ (1/(a+h)-1/a)/h = (-h)/(a(a+h)h)
        = -1/(a(a+h)). $
      This approaches $-1/a^2$, strictly negative for every real $a != 0$.
    ]

    #colbreak()
    #solution([3.6])[
      Rationalise the denominator. Multiply by the conjugate $sqrt(9+x)+3$ above and below. The new denominator is $(9+x)-9=x$. Cancelling $x$ for $x != 0$ leaves $sqrt(9+x)+3$, with limit 6.
    ]

    #solution([3.7])[
      Take $0<abs(x)<0.02$. Since the absolute value of sine is at most 1, the product has magnitude at most $abs(x)<0.02$. Cosine has the same bound, so the same distance works.
    ]

    #solution([3.8])[
      The distance from 5 is at most $3 abs(t-2)$. Hence
      $ 5-3abs(t-2) <= R(t) <= 5+3abs(t-2). $
      Both bounds tend to 5. Require $0<abs(t-2)<0.06/3=0.02$ to guarantee the requested accuracy.
    ]

    #solution([3.9])[
      The areas, in increasing order, are
      $ 1/4 < pi/12 < 1/(2 sqrt(3)). $
      Indeed $sin(pi/6)=1/2$ and $tan(pi/6)=1/sqrt(3)$. For negative $x$, apply the positive-angle inequality to $-x$. Then $abs(sin x)=sin(-x)< -x=abs(x)$. At zero both sides vanish.
    ]

    #solution([3.10])[
      Write the first ratio as
      $ 5/2 (sin(5x))/(5x) (2x)/(sin(2x)). $
      Both variable factors approach 1, giving $5/2$. For the second, multiply and divide by 9 to obtain
      $ 9 (1-cos(3x))/(3x)^2 -> 9/2. $
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[
      The slowest operating flow gives the longest wait, $1/0.002=500$ minutes. The idealised model allowed positive flows arbitrarily close to zero. The real pump has a positive lower bound while running.
    ]

    #solution([4.2])[
      We need $x^2<1/100$, so choose $0<abs(x)<0.1$. For any $M>0$ the condition $0<abs(x)<1/sqrt(M)$ gives $1/x^2>M$ on both sides.
    ]

    #solution([4.3])[
      Away from 1 and 3 the new rule is $(x+1)/(x-3)^2$. The hole is at $(1,1/2)$. Near 3 the numerator stays positive and the denominator approaches zero through positive values. Both sides tend to $+infinity$. The extra factor removes the sign change at the vertical asymptote $x=3$.
    ]

    #solution([4.4])[
      Since $450/n -> 0$, the limit is 6 francs. We need $450/n<0.03$, or $n>15 000$. The first acceptable size is 15 001 items. At every finite positive size the setup cost per item is positive, so the average exceeds 6.
    ]

    #solution([4.5])[
      Divide by $abs(x)$ to obtain
      $ (2x/abs(x)+1/abs(x))/sqrt(1+4/x^2). $
      The denominator approaches 1. The numerator approaches 2 on the right and $-2$ on the left. Using $x$ for $sqrt(x^2)$ would give the wrong sign for the left asymptote $y=-2$.
    ]

    #solution([4.6])[
      Choose $N=10$. Cubing preserves order, so $x< -10$ implies $x^3< -1000$. In general take $N=root(3,M)$.
    ]

    #colbreak()
    #solution([4.7])[
      The first quotient tends to 0 at both ends because the denominator degree is higher. The second tends to $-3/2$ at both ends by the ratio of leading coefficients. The horizontal asymptotes are respectively $y=0$ and $y=-3/2$.

      The last quotient behaves like $-2x^3$. It tends to $-infinity$ on the right and $+infinity$ on the left, so it has no horizontal asymptote.
    ]

    #solution([4.8])[
      The numerator is $(x+1)^2+4$. Division gives $x+1+4/(x+1)$, so the asymptote is $y=x+1$. The gap is $4/abs(x+1)$. It is below 0.1 when $abs(x+1)>40$, giving $x< -41$ or $x>39$.
    ]

    #solution([4.9])[
      For positive inputs the ratio is $5/x$. This is below 0.01 when $x>500$. The difference $x^5-5x^4=x^4(x-5)$ grows without bound even as the ratio tends to zero.
    ]

    #solution([4.10])[
      The binomial expansion gives $2^n>=n(n-1)/2$. Divide $n$ by this lower bound to get
      $ 0<=n/2^n<=2/(n-1). $
      The bound tends to zero and holds for every integer $n>=2$. A finite table alone gives no guarantee beyond its last row.
    ]

    #solution([4.11])[
      The order is $log_10 x$, $x^(1/3)$, $x^4$, $1.01^x$. The first ratio tends to zero by the logarithm comparison. The second is $1/x^(11/3)$. The third tends to zero because the exponential base exceeds 1.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[
      We need $abs(x-2)<0.009/3=0.003$. The interval is $(1.997,2.003)$. The left endpoint fails the strict test. Both 2 and 2.002 work, but only 2.002 remains when we remove the centre.
    ]

    #solution([5.2])[
      The error is $3abs(x-2)$. Both 0.02 and 0.04 work because $3(0.04)=0.12$ and the input inequality is strict. For 0.05 take $x=2.045$. Its input distance is 0.045, yet the error is 0.135.
    ]

    #solution([5.3])[
      Choose $delta=1$. On the punctured interval the reading is always 7, so the error is zero for every positive tolerance. The value at 2 plays no role.
    ]

    #solution([5.4])[
      Given $epsilon>0$, choose $delta=epsilon$. If $0<abs(x-2)<delta$, then $abs(k(x)-4)=abs(x-2)<epsilon$. Including 2 would introduce an error of 96 there, violating even $epsilon=1$.
    ]

    #solution([5.5])[
      Both entries of the minimum are positive. Hence $0<x<=delta/2<delta$. Also $x<=1/2$, so $abs(x^2-1)=1-x^2>=3/4$. This exceeds the fixed tolerance $1/2$ for every radius.
    ]

    #solution([5.6])[
      Given $epsilon>0$, take $delta=epsilon/2$. For $0<abs(x-3)<delta$ the error is $abs(6-2x)=2abs(x-3)<epsilon$. In general take $epsilon/abs(m)$ for slope $m != 0$. At zero slope this would divide by zero. Any positive radius works then.
    ]

    #colbreak()
    #solution([5.7])[
      Given $epsilon>0$, let $delta=min(1,epsilon/7)$. If $0<abs(x+3)<delta$, then $-4<x< -2$, so $abs(x-3)<7$. Thus
      $ abs(x^2-9)=abs(x+3)abs(x-3)
        <7delta<=epsilon. $
    ]

    #solution([5.8])[
      With $epsilon=d/2$, the strict estimates imply $d<d/2+d/2=d$, a contradiction. With $epsilon=d$ they give only $d<2d$, true for every positive $d$.
    ]

    #solution([5.9])[
      Apply the constant multiple law to $-g$ and add $f$ to obtain $L-K$. For the second claim choose tolerances $epsilon/6$ for $f$ and $epsilon/4$ for $g$. Within the smaller radius, the error is at most
      $ 3abs(f(x)-L)+2abs(g(x)-K)
        <epsilon/2+epsilon/2=epsilon. $
    ]

    #solution([5.10])[
      Choose $delta=min(0.1,sqrt(epsilon)/2)$. If $0<abs(x-1)<delta$, the given estimate applies and gives an error at most $4(x-1)^2<4delta^2<=epsilon$. Outside radius 0.1 we have no such estimate.
    ]

    #solution([5.11])[
      Given $epsilon>0$, take $delta=epsilon^2$. For $0<5-x<delta$, we get $sqrt(5-x)<epsilon$. On the right of 5 the radicand is negative, so no real inputs are available there.
    ]

    #solution([5.12])[
      Given $epsilon>0$, choose $N=1/epsilon$. If $x< -N$, then $abs(1/x)=1/abs(x)<epsilon$. Given $M>0$, choose $delta=1/M$. If $0< -x<delta$, then $1/(-x)>M$, hence $1/x< -M$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[
      The exceptional value is $4(2)-1=7$, so the affine rule holds everywhere. Given $epsilon>0$, take $delta=epsilon/4$. For $abs(x-2)<delta$, the error is $4abs(x-2)<epsilon$. This proves continuity at 2.
    ]

    #solution([6.2])[
      The polynomial is continuous on $[0,3)$, including from the right at 0. At the other end, $lim_(t -> 3^-) t^2=9$, whereas $s(3)=10$. Left-continuity fails at 3, so the recording is not continuous on $[0,3]$.
    ]

    #solution([6.3])[
      The four rules match D, C, A and B respectively. The sine oscillates, the squared reciprocal grows on both sides, the line has been given a displaced point, and the sign function jumps from $-1$ to 1.
    ]

    #solution([6.4])[
      Since $abs(x^2 sin(pi/x))<=x^2$, the second limit is zero and agrees with its value. For the first function choose $x=2/(4n+1)$. Then $pi/x=2n pi+pi/2$, giving output 1 for inputs arbitrarily close to zero. Continuity at zero fails.
    ]

    #solution([6.5])[
      We need $4-x^2>=0$ and $x != -1$. The domain is $[-2,-1) union (-1,2]$. The quotient is continuous on each interval. At $-2$ use the right-hand limit and at 2 the left-hand limit. Both equal zero because the numerator tends to zero and the denominators tend to $-1$ and 3.
    ]

    #colbreak()
    #solution([6.6])[
      The right limit is $4(1)-1=3$. The left limit is $1+k$, so $k=2$. Set $m=3$ to match both limits. The other inputs lie inside polynomial pieces.
    ]

    #solution([6.7])[
      Factor the numerator as $(x-2)(x-3)$. The original domain excludes 2. The extension $P(x)=x-3$ on $RR$ gives $P(2)=-1$. Replacing an existing value of 8 would change the function on its old domain. An extension must preserve every existing value.
    ]

    #solution([6.8])[
      The first limit is $1/2$ by the half-angle calculation in Section 3. The second has left and right limits $-1$ and 1. For the third, write
      $ (sin x)/abs(x)=(sin x)/x dot x/abs(x). $
      The first factor tends to 1 while the second changes sign. Only the first formula can be extended continuously at zero.
    ]

    #solution([6.9])[
      The squares are 1.99996164 and 2.00024449. Hence $1.4142<sqrt(2)<1.4143$. At 1.4142 the error is $-0.00003836$. Its magnitude is below 0.00005, so rounding to four decimal places gives zero.
    ]

    #solution([6.10])[
      On $(0,1)$ the function is bounded but has neither extremum. On $[0,1]$ its smallest value is 0 and its largest is 1. On $[0,+infinity)$ it has minimum 0 and no maximum. It is unbounded above.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[
      In $(0,6)$ the depth passes from below 2 to above 2. In $(6,9)$ it passes from above 2 to below 2. The Intermediate Value Theorem guarantees a distinct time in each interval. A peak of 4 m between readings is possible, although none is guaranteed.
    ]

    #solution([7.2])[
      The function is undefined at zero and so is not continuous throughout $[-1,1]$. For any allowed input, $1/x=0$ would give $1=0$ after multiplication by $x$. No root exists.
    ]

    #solution([7.3])[
      The polynomial $f(x)=x^3+x-1$ is continuous and takes values $-1$ and 1 at 0 and 1. There is a root between them. For $0<=u<v<=1$,
      $ f(v)-f(u)=(v-u)(v^2+u v+u^2+1)>0. $
      Strict increase gives uniqueness.
    ]

    #solution([7.4])[
      At 1.40625 the output is negative, so keep $[1.40625,1.4375]$. At 1.421875 it is positive, so keep $[1.40625,1.421875]$. The midpoint of this last interval is 1.4140625.
    ]

    #solution([7.5])[
      We require $3/2^(n+1)<=0.001$, or $2^(n+1)>=3000$. Since $2048<3000<4096$, take $n=11$. With ten halvings the bound is $3/2048$, above the target.
    ]

    #colbreak()
    #solution([7.6])[
      The root is 100, so the input error at zero is 100. The small multiplier makes the output error tiny even far from the root. An input error estimate needs additional information, such as a valid narrow bracket.
    ]

    #solution([7.7])[
      The minimum is 2 at $x=1$. The endpoint farthest from 1 is $-2$, so the maximum is $2+9=11$ there. On $[2,3]$ the distance from 1 increases from 1 to 2. The minimum is 3 at 2 and the maximum is 6 at 3.
    ]

    #solution([7.8])[
      A constant function attains both extrema at every input. A non-constant example is $sin(2pi x)$. It reaches 1 at $1/4$ and $-1$ at $3/4$. The theorem provides sufficient conditions. Some functions still attain both extrema when an endpoint is excluded.
    ]

    #solution([7.9])[
      Solving $H(t)=h$ for $t>=0$ gives $t=sqrt(2(h-1))$. The earliest time is $sqrt(1.96)=1.4$ minutes. The latest is $sqrt(2.04) approx 1.428286$ minutes. The width is
      $ 60(sqrt(2.04)-1.4) approx 1.70 $
      seconds. This spread comes from the range of possible switch levels.
    ]

    #solution([7.10])[
      The quotient is $-abs(h)/h$, equal to 1 on the left and $-1$ on the right. The trolley approaches the turning point at 1 m/s and leaves at $-1$ m/s. There is no common limiting velocity, although the position is continuous.
    ]
  ]
]
