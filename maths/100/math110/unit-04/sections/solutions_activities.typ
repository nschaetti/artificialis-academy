#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      The period is multiplied by 0.95, so the frequency becomes $120/0.95 = 2400/19$ Hz. This is about 126.31579 Hz. Rounding gives 126.32 Hz, high by $126.32-2400/19=2/475$ Hz.
    ]
    #solution([1.2])[
      Since $1.4142^2=1.99996164<2$ and squaring is increasing on positive numbers, the display is low. The symbol $sqrt(2)$ specifies the unique positive number whose square is 2, regardless of how many digits we know.
    ]
    #solution([1.3])[
      Subtract each prediction from $5000/49$ Hz. The signed errors are
      $ 5000/49 - 2551/25 = 1/1225, $
      $ 5000/49 - 2041/20 = -9/980. $
      Only the first magnitude is below $1/1000$ Hz.
    ]
    #solution([1.4])[
      In centimetres the ratios are $2/50=0.04$ and $2/500000=0.000004$. The percentage errors are 4% and 0.0004%. Converting to metres divides both numerator and denominator by 100, preserving each ratio.
    ]
    #solution([1.5])[
      The midpoint is 1.41425. The distance to either endpoint is 0.00005, so the absolute error is smaller than this. Dividing by the lower endpoint gives a safe relative bound
      $ 0.00005/1.4142 < 3.536 times 10^(-5). $
    ]
    #solution([1.6])[
      The area error is $x^2-(4x-4)=(x-2)^2$. Thus $abs(x-2)<=sqrt(0.0025)=0.05$, giving $[1.95,2.05]$ metres. Outside this interval the error exceeds the tolerance. A check at 2 alone gives no information about its growth.
    ]
    #colbreak()
    #solution([1.7])[
      The displacement is $h=-0.2$. With slope $1/10$ we obtain $5-0.2/10=4.98$. Since $4.98^2=24.8004>24.8$, the estimate is high. The signed error is negative on both sides of 25, as in Example 1.7.
    ]
    #solution([1.8])[
      We have $F(-0.1)=10/11$. The constant prediction 1 gives $10/11-1=-1/11$. The linear prediction 0.9 gives $10/11-9/10=1/110$. Only the constant model switches to an overestimate.
    ]
    #solution([1.9])[
      Both $f(0)$ and $f'(0)$ vanish, so $P_0(h)=P_1(h)=0$. At 0.1 both miss the true value by 0.01. Adding $h^2$ recovers the function exactly.
    ]
    #solution([1.10])[
      The prediction is $100(1-0.02+0.0004)=98.04$ Hz. The signed error in hertz is
      $ (100(-0.02)^3)/1.02 = -1/1275. $
      The prediction is high by about 0.000784 Hz, within 0.01 Hz.
    ]
    #solution([1.11])[
      Compare $abs(h)$, $abs(h)^2$ and $abs(h)^3$ with 0.01. Taking the corresponding roots gives the largest fractions
      $ 0.01, quad 0.1, quad root(3,0.01). $
      These correspond to 1%, 10% and approximately 21.544% of the original period.
    ]
    #solution([1.12])[
      Choose $P_2(h)=h-h^2/2$. For $h != 0$ the scaled error is
      $ (ln(1+h)-h)/h^2 + 1/2. $
      Its limit is $-1/2+1/2=0$. The logarithm requires $1+h>0$, so the domain is $h> -1$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[
      The tangent is $V(T)=2.4-0.08(T-20)$. At 20 the second term vanishes. At 20.5 the predicted change is $-0.08 dot 0.5=-0.04$ V, giving 2.36 V.
    ]
    #solution([2.2])[
      Expanding gives $1+3h+3h^2+h^3$. Subtract $1+B h$ and divide by $h$ to get $3-B+3h+h^2$. Its limit is $3-B$, which vanishes only for $B=3$.
    ]
    #solution([2.3])[
      The slope is $1/(2 sqrt(16))=1/8$. The step is $-0.16$, so the tangent gives $4-0.16/8=3.98$. Its square is 15.8404, slightly above 15.84. Equivalently, $4(1+u/2)=4(1-0.005)=3.98$.
    ]
    #solution([2.4])[
      For $A=pi r^2$ the relative sensitivity is 2. The predicted magnitude is $2(0.2/50)=0.008$ or 0.8%. At the upper endpoint the actual fractional increase is
      $ (50.2/50)^2-1=0.008016. $
      This is 0.8016%, so 0.8% fails as an upper bound. The extra area comes from the positive square term.
    ]
    #solution([2.5])[
      The slope $-sin(60 degree)=-sqrt(3)/2$ and the step $-pi/180$ are both negative. Their product is positive. Adding it to $1/2$ gives about 0.515115. The complementary-angle identity gives $cos(59 degree)=sin(31 degree)$.
    ]
    #colbreak()
    #solution([2.6])[
      The estimates are $1-0.04=0.96$ and $-0.04$. The exponential lies above its tangent on both sides of zero. The logarithm lies below its tangent on both sides of 1. The first estimate remains low and the second high.
    ]
    #solution([2.7])[
      With $h=t-3$, the model is $5+2h-3h^2$. At $h=-0.1$ it gives $5-0.2-0.03=4.77$ m. At $h=0.1$ it gives $5+0.2-0.03=5.17$ m. The quadratic correction lowers both estimates by 0.03 m.
    ]
    #solution([2.8])[
      The derivatives are $-(1+h)^(-2)$ and $2(1+h)^(-3)$. Hence $P_2(h)=1-h+h^2$. Only the linear coefficient changes sign. Since $(1+h)P_2(h)=1+h^3$, the signed error is $-h^3/(1+h)$.
    ]
    #solution([2.9])[
      The true factor is $5/7$. Subtract 1, 0.6 and 0.76 in turn. The signed errors are
      $ -2/7, quad 4/35, quad -8/175. $
      The constant and quadratic models are above the curve. The magnitudes decrease from left to right in this list, as they did for the positive step.
    ]
    #solution([2.10])[
      We need $4h<abs(1-4h)$. Both sides are nonnegative, so squaring preserves the comparison. This gives
      $ 16h^2 < 1-8h+16h^2, $
      or $0<h<1/8$ for positive steps. At $1/8$ the errors have opposite signs and equal magnitudes.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[
      The third derivative at zero is 1, so $6C=1$. Add $x^3/6$. At 0.3 the quadratic gives 1.345 and the cubic gives $1.345+0.0045=1.3495$. The shortfalls are approximately 0.004859 and 0.000359.
    ]
    #solution([3.2])[
      Divide each derivative by its factorial to get $8/2=4$, $0/6=0$ and $-12/24=-1/2$. After four or fewer derivatives a fifth power still contains a factor of $x+1$, zero at $-1$.
    ]
    #solution([3.3])[
      With $h=x-2$ the polynomial is
      $ 4+3h-h^2+2h^3. $
      At $h=-0.1$ this gives $4-0.3-0.01-0.002=3.688$. Adding $h^4$ preserves the four data because this term and its first three derivatives vanish at zero.
    ]
    #solution([3.4])[
      The difference is $ln(4.04/4)=ln(1.01)$. Using $u=0.01$ gives $u-u^2/2+u^3/3 approx 0.00995033$. At 4 the derivatives are $1/4,-1/16,1/32$. Thus with $h=x-4$ the polynomial is
      $ ln 4+h/4-h^2/32+h^3/192. $
      Subtract $ln 4$ and set $h=0.04$. Since $h/4=0.01$, the two predictions agree.
    ]
    #solution([3.5])[
      The polynomial $1+x+x^2/2+x^3/6+x^4/24$ gives about 0.818733 at $-0.2$. The new sine term is $0.5^5/120=1/3840$, giving $23/48+1/3840 approx 0.479427$, closer to 0.47943.
    ]
    #colbreak()
    #solution([3.6])[
      The logarithm polynomial is
      $ x-x^2/2+x^3/3-x^4/4. $
      Its derivative is $1-x+x^2-x^3$. The term $x^4$ in the reciprocal model would require $x^5/5$ in the logarithm. Differentiation lowers the order by one.
    ]
    #solution([3.7])[
      The successive factors are $-1/2,-3/2,-5/2$. Dividing their running products by the factorials gives
      $ 1-x/2+3x^2/8-5x^3/16. $
      At 0.04 this is $1-0.02+0.0006-0.00002=0.98058$. In the product the linear terms cancel. The quadratic coefficient is $(3-2-1)/8=0$ and the cubic coefficient is $(-5+3+1+1)/16=0$, leaving 1 through order three.
    ]
    #solution([3.8])[
      Use three nonzero terms, $u-u^2/2+u^3/3$. Substituting $u=x^2$ gives
      $ x^2-x^4/2+x^6/3. $
      At 0.1 this gives about 0.00995033. The next power of $u$ would have degree eight in $x$.
    ]
    #solution([3.9])[
      Multiply $1+x+x^2/2+x^3/6$ by $x-x^3/6$. Keeping terms through degree three gives
      $ x+x^2+(1/2-1/6)x^3=x+x^2+x^3/3. $
      Subtract $x-x^3/6$ to obtain $x^2+x^3/2$. Directly, only $x dot x$ and $(x^2/2) dot x$ contribute through degree three after removing the exponential's constant.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[
      Expanding gives $1+4h+6h^2+4h^3+h^4$. Keep the first three terms for $T_(2,1)$. The remainder $4h^3+h^4$ gives $-0.0039$ and $0.0041$ respectively. The fourth power contributes positively on both sides, so the magnitudes differ.
    ]
    #solution([4.2])[
      The tangent is zero. Thus $-27=(6xi)/2 dot 9$, giving $xi=-1$, inside $(-3,0)$. The second derivative is negative there, making the remainder negative.
    ]
    #solution([4.3])[
      Here $K=27/9=3$. Thus $H(t)=t^3-3t^2$ and $H'(t)=3t(t-2)$, giving $c=2$. From $6xi-6=0$ obtain $xi=1$. A nonzero linear correction would make $H'(0)$ nonzero and remove the endpoint equality needed in the second application.
    ]
    #solution([4.4])[
      The model is zero, so $K=1$ and $H(t)=t^4-t^3$. We have $H(0)=H'(0)=H''(0)=0$. As $H'''(t)=24t-6$, the final point is $xi=1/4$.
    ]
    #solution([4.5])[
      The fifth derivative at zero vanishes. The sixth derivative is $-cos t$, bounded in magnitude by 1. Hence the uniform bound is
      $ (1/2)^6/(6!)=1/46080<0.00003. $
    ]
    #colbreak()
    #solution([4.6])[
      The bounds decrease with order. At order three the bound is $2/(4^4 dot 24)=1/3072$, above the tolerance. At order four it is $2/(4^5 dot 120)=1/61440$, below it. Thus four suffices. Halving the radius divides the fifth power by $2^5=32$.
    ]
    #solution([4.7])[
      On the full interval take $M=2/0.8^3$. The error bound is
      $ (2 dot 0.2^3)/(6 dot 0.8^3)=1/192>0.005. $
      This is inconclusive. On the right half use $M=2$. The bound becomes $0.2^3/3=1/375<0.005$, so the test succeeds.
    ]
    #solution([4.8])[
      The bound is $125(0.02)^2=0.05$. The tangent gives
      $ 1/0.22+0.02/0.22^2=600/121. $
      The signed error is $5-600/121=5/121 approx 0.04132$, within the bound.
    ]
    #solution([4.9])[
      At zero the difference quotient is $abs(h)$, tending to zero. Elsewhere $g'(x)=2abs(x)$. The quotient $2abs(h)/h$ has one-sided limits $-2$ and 2, so the second derivative fails to exist at zero. The tangent is zero and the error magnitude is $h^2$.
    ]
    #solution([4.10])[
      Every coefficient vanishes, so $T_(n,0)=0$ and $R_n(1/2)=e^(-4)$ for every order. In any open interval containing zero choose a nonzero $x$. There $R_n(x)=e^(-1/x^2)>0$ independently of $n$, precluding convergence to the function.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[
      At 0.1 the magnitudes are 0.1 and 0.01, so the cubic term is larger. The ratio is $100abs(h)$. It falls below 1 for $0<abs(h)<0.01$ and tends to zero. The coefficient delays the point at which the lower power dominates.
    ]
    #solution([5.2])[
      Factor out $h^2$. The remaining magnitude satisfies $abs(3-5h)<=3+5abs(h)$. For $delta=1$ choose $C=8$. For $delta=0.1$ choose $C=3.5$.
    ]
    #solution([5.3])[
      Dividing by $h^2$ gives $1+4h^2$, bounded by 5 for $abs(h)<1$. The ratio to $h$ tends to zero. Both bounds hold, with $O(h^2)$ stronger. The ratio of magnitudes for the cubic test is $1/abs(h)+4abs(h)$, unbounded near zero.
    ]
    #solution([5.4])[
      Divide the difference by $h^2$ to get $5-A-2h$. Its limit is zero only for $A=5$. For any fixed real $A$ this expression stays bounded near zero, so the big-O version admits every $A$.
    ]
    #solution([5.5])[
      The difference quotient is $-3+h sin(1/h)$. The second term has magnitude at most $abs(h)$, so $f'(2)=-3$. The remainder divided by $h^2$ is $sin(1/h)$. Along the steps in Example 5.3 this equals 1, ruling out $o(h^2)$.
    ]
    #colbreak()
    #solution([5.6])[
      After division by $h^2$, the first remainder is $O(h)$ and the second is $o(1)$. Both tend to zero, so the limit is zero. Take the first remainder to be zero and the second to be $abs(h)^(5/2)$. The difference divided in magnitude by $abs(h)^3$ is $1/sqrt(abs(h))$, unbounded.
    ]
    #solution([5.7])[
      The linear coefficient is $2 dot 2-1=3$. The quadratic coefficient is $-2-2+3=-1$. Thus $A B=2+3h-h^2+O(h^3)$. Each remainder multiplies a bounded polynomial or another remainder, so no such product contributes through degree two.
    ]
    #solution([5.8])[
      Divide both expansions by $h$. The numerator becomes $1-h/2+O(h^2)$ and the denominator $1+h/2+O(h^2)$. The latter tends to 1. In the given identity $u^2=O(h^2)$ and $1+u$ stays away from zero. The reciprocal is $1-h/2+O(h^2)$, giving the quotient $1-h+O(h^2)$.
    ]
    #solution([5.9])[
      The numerator equals $h^4/24+O(h^6)$ since the fifth derivative of cosine vanishes at zero. Dividing gives $1/24+O(h^2)$, so the limit is $1/24$.
    ]
    #solution([5.10])[
      The first derivative ratio is $(e^h-1)/sin h$, still of form $0/0$. The next is $e^h/cos h$, tending to 1. Both denominator derivatives are nonzero for small nonzero steps. Subtract 1 from the original expansion and divide by $h$ to obtain $1/3+O(h)$, with limit $1/3$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[
      Use $2+x(-3+x(4-x))$. At $-0.5$ the inner value is 4.5, then $-3-2.25=-5.25$, then $2+2.625=4.625$. Direct substitution gives $2+1.5+1+0.125=4.625$.
    ]
    #solution([6.2])[
      The odd powers change sign. The terms after 1 are $-0.2$, $0.02$, $-1/750$ and $1/15000$. The successive totals are 0.8, 0.82, about 0.818667 and about 0.818733. Their last gap is $1/15000$.
    ]
    #solution([6.3])[
      At order two the bound is $2(0.1)^3/6 approx 0.000333$. At order three it is $2(0.1)^4/24 approx 8.33 times 10^(-6)$. Three suffices. The fourth power of the radius makes this bound 16 times smaller than on the original interval.
    ]
    #solution([6.4])[
      The first sum 1000.3 rounds to 1000, giving zero after subtraction. The second calculation gives $0+0.3=0.3$. Cancelling the large terms first keeps the small increment.
    ]
    #solution([6.5])[
      Since $h=2u$, the quotient is
      $ (2sin^2 u)/(4u^2)=1/2 (sin u/u)^2. $
      This approaches $1/2$. If the stored cosine equals 1, the direct numerator vanishes and the computed quotient is zero for a nonzero representable denominator.
    ]
    #colbreak()
    #solution([6.6])[
      Expanding $(1 plus.minus h)^3$ and dividing the differences by $h$ gives $D_+=3+3h+h^2$ and $D_-=3-3h+h^2$. At 0.1 these give 3.31 and 2.71. The quadratic correction is positive in both.
    ]
    #solution([6.7])[
      Since sine is odd, $D_0=sin h/h$. The signed error is
      $ 1-sin h/h=h^2/6+O(h^4). $
      A tenfold reduction in the step should reduce the truncation error by a factor close to 100 for small steps.
    ]
    #solution([6.8])[
      The bounds are $0.01/2=0.005$ °C/s and $0.01/0.2=0.05$ °C/s. If the two offsets are identical, their difference is zero and they contribute no slope error.
    ]
    #solution([6.9])[
      Setting $A-B/h^2=0$ gives $h=sqrt(B/A)$. The derivative changes from negative to positive. With the given numbers $h=0.0002$. Both $A h$ and $B/h$ equal 0.0004, giving a total bound of 0.0008.
    ]
    #solution([6.10])[
      The central error falls from about $1.67 times 10^(-5)$ to $1.67 times 10^(-7)$, then later rises from about $1.21 times 10^(-11)$ to $2.68 times 10^(-11)$. At $k=16$ our run gave `expm1(h) == h`, so division gave 1. Computing the increment directly avoids subtracting two stored ones.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[
      Solve $1200 abs(theta)^3/6<=0.1$. The radius is $root(3,0.0005) approx 0.07937$ radian. Doubling the length divides the radius by $root(3,2)$. Halving it would be unnecessarily restrictive.
    ]
    #solution([7.2])[
      At 20 ms the value is 50 Hz and the slope is $-1000/400=-2.5$ Hz per millisecond. The estimate is $50-2.5(-0.2)=50.5$ Hz. Doubling the reference period divides the slope magnitude by four.
    ]
    #solution([7.3])[
      The linear multiplier is zero. The exact update is
      $ h-h/(1-h)=-h^2/(1-h). $
      At 0.02 this is $-1/2450 approx -0.000408$. A quadratic deviation survives, so the new state is close to zero but does not reach it.
    ]
    #solution([7.4])[
      The quadratic increase is $9u^2$. Solving $9u^2<=0.09$ gives radius 0.1. At $u=0.1$ the increase is $0.09+0.002=0.092$, too large. At $-0.1$ it is 0.088, within tolerance.
    ]
    #solution([7.5])[
      At 1 the slope is $e-3$ and the positive curvature $e$ gives a minimum of the parabola. The step is $(3-e)/e approx 0.10364$. The new setting is $3/e approx 1.10364$ and the cost is about $-0.29580$, below $J(1) approx -0.28172$.
    ]
    #colbreak()
    #solution([7.6])[
      The bound is $80(0.2)^(n+1)/(n+1)!$ mV. At order three it is about 0.00533 mV. At order four it is about 0.000213 mV. The bounds decrease since the ratio of successive bounds is $0.2/(n+2)<1$. Order four is the first certified.
    ]
    #solution([7.7])[
      Add the implementation allowance to the earlier bound. The total is below $0.000817+0.005+0.002=0.007817$ Hz. This certifies 0.01 Hz but leaves the 0.007 Hz test inconclusive.
    ]
    #solution([7.8])[
      For nonzero $u$, the area difference divided by $u$ is $pi(2r+u)$. Its limit gives $A'(r)=2pi r>0$. The constant second derivative $2pi$ is positive, so the graph increases and is concave up. At 3 the model is
      $ 9pi+6pi u+pi u^2=pi(3+u)^2. $
      The remainder is identically zero.
    ]
    #solution([7.9])[
      The second reading is $35+100t+t^2$, which gives 451 cycles at 4 s. The difference is always $35-12=23$ cycles. Both increases are 416 cycles because the initial constants cancel.
    ]
    #solution([7.10])[
      The left rates are 100 through 107 and the right rates are 101 through 108. Multiplying their sums by 0.5 s gives 414 and 418 cycles. The gap falls from 8 to 4 cycles. Summing rates without multiplying by time would still give units of cycles per second.
    ]
  ]
]
