#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      Subtract the starting volume to obtain $200-250=-50$ litres. The relative change is $-50/250=-0.2$, a fall of 20%. The rate is $-50/20=-2.5$ litres per minute. To restore the initial volume we need an increase of $50/200=25%$.
    ]

    #solution([1.2])[
      The two displacements are $+60$ m and $-40$ m. Their sum is 20 m, whereas the distance travelled is $60+40=100$ m. Dividing by 25 seconds gives an average velocity of 0.8 m/s in the positive direction and an average speed of 4 m/s.
    ]

    #solution([1.3])[
      The points are $(1,2)$ and $(4,17)$. The slope is $(17-2)/(4-1)=5$. Using the first point gives $y-2=5(x-1)$, or $y=5x-3$. At 2 the line predicts 7. The curve gives $f(2)=5$, so the secant overestimates by 2.
    ]

    #colbreak()

    #solution([1.4])[
      We have $p(1)=2$ and
      $ p(1+h)=2+5h+3h^2. $
      Subtract 2 and divide by $h != 0$ to obtain $5+3h$. This approaches 5 m/s. The error is $3 abs(h)$, so we need $0<abs(h)<0.01$ seconds. Equality at 0.01 gives exactly 0.03 m/s and fails the strict inequality.
    ]

    #solution([1.5])[
      Both the base and height of each triangle triple. Its area is therefore multiplied by nine. The lower bound in square centimetres is
      $ 9 dot 3 sin(60 degree)=27 sqrt(3)/2. $
      The upper bound is
      $ 9 dot 6 tan(30 degree)=18 sqrt(3). $
      Thus the area lies between 23.38 and 31.18 square centimetres, rounding outwards.
    ]

    #solution([1.6])[
      For each integer $k$, $sin(2 pi k)=0$. Both models give 0, 1, 4, 9 and 16 metres at the five observation times. At 2.25 s the sine term is 1. The first model gives
      $ (5.0625-4)/0.25=4.25 $
      metres per second. The second gives
      $ (6.0625-4)/0.25=8.25 $
      metres per second. The photographs fix the average velocity between successive whole seconds. They leave the motion within each second undetermined.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[
      At times sufficiently close to five minutes, on either side, the temperature is as close to 18 °C as desired. The reading at the single instant $t=5$ does not contradict the limit. For example, the sensor could have recorded an isolated error.
    ]

    #solution([2.2])[
      For $x != 3$, factor $x^2-9$ as $(x-3)(x+3)$ and cancel to obtain $x+3$. Draw the line $y=x+3$ with a hole at $(3,6)$ and a filled point at $(3,-2)$. Both sides approach 6, so the two-sided limit is 6.
    ]

    #solution([2.3])[
      At $-1-d$ and $-1+d$ the outputs both equal $1+d^2$. The pairs of inputs are $(-1.1,-0.9)$, $(-1.01,-0.99)$ and $(-1.001,-0.999)$. The corresponding outputs are 1.01, 1.0001 and 1.000001. The limit is 1. Since $d^2<10^(-6)$ requires $d<0.001$, even the last row misses the strict target.
    ]

    #solution([2.4])[
      Multiplication by the conjugate gives
      $ ((4+x)-4)/(x(sqrt(4+x)+2))
        = 1/(sqrt(4+x)+2). $
      The denominator approaches 4, giving a limit of $1/4$. If the square root rounds to exactly 2, the original numerator becomes zero before division.
    ]

    #colbreak()
    #solution([2.5])[
      The left rule approaches 3 and the right rule approaches $c-1$. Equating these gives $c=4$. The limit is then 3. To make the value agree, replace 8 at the single input 1 by 3.
    ]

    #solution([2.6])[
      Squaring gives $x^2+y^2=9$ with $y>=0$. Draw the upper half of the circle of radius 3 centred at the origin. The domain is $[-3,3]$. The curve approaches the horizontal axis at each end.
      $ lim_(x -> -3^+) sqrt(9-x^2) &= 0, \
        lim_(x -> 3^-) sqrt(9-x^2) &= 0. $
      Outside the interval the radicand is negative.
    ]

    #solution([2.7])[
      The given inputs produce $cos(2n pi)=1$. Instead choose $x=1/(2n+1)$. Then $cos((2n+1)pi)=-1$. Both families approach zero from the right. Their outputs remain two units apart, so no single right-hand limit exists.
    ]

    #solution([2.8])[
      The ratio $abs(x)/x$ is $-1$ on the left and 1 on the right, a jump. The second function tends to $-infinity$ on both sides. Neither has a finite limit.

      Finally, $abs(sin(pi/x))<=1$, so
      $ abs(x sin(pi/x))<=abs(x). $
      For any desired positive error, make $abs(x)$ smaller than that error. The limit is zero. The oscillations continue, but their amplitude shrinks to zero.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[
      The first limit is $2^2-2(-3)=10$. The radicand in the second tends to 9 and is eventually positive. Division gives $sqrt(9)/(-3)=-1$. In the last quotient the denominator approaches zero, so the quotient law cannot be used.
    ]

    #solution([3.2])[
      The numerator is a polynomial and approaches $-8+12-1=3$. The radicand tends to 7 and is positive near $-2$. The limiting denominator is non-zero, giving $3/sqrt(7)$.
    ]

    #solution([3.3])[
      Group the first two and last two terms.
      $ x^2(x-1)-(x-1) &= (x-1)(x^2-1) \
        &= (x-1)^2(x+1). $
      Cancelling once leaves $(x^2-1)/(x-1)$, still of form $0/0$. Cancelling twice for $x != 1$ leaves $x+1$, with limit 2.
    ]

    #solution([3.4])[
      The numerator is $(3-x)/(3x)$. Since $3-x=-(x-3)$, the quotient equals $-1/(3x)$ on the given domain. Its limit $-1/9$ is the slope of the tangent to $y=1/x$ at $(3,1/3)$.
    ]

    #solution([3.5])[
      Multiply by the sum of the two roots above and below. The new numerator is $(1+2x)-(1-x)=3x$. Cancel $x$ off zero to obtain
      $ 3/(sqrt(1+2x)+sqrt(1-x)) -> 3/2. $
    ]

    #colbreak()
    #solution([3.6])[
      Both bounds approach 2. For $0<abs(x)<0.01$ the lower bound differs from 2 by less than 0.0001 and the upper bound by less than 0.03. Hence the error is below 0.03.
    ]

    #solution([3.7])[
      We have $abs((x-2)b(x))<=7abs(x-2)$. The right side approaches zero, so the product tends to zero. Boundedness suffices. For instance, $b(x)=sin(1/(x-2))$ has no limit at 2 and the argument still works.
    ]

    #solution([3.8])[
      For sufficiently small non-zero inputs, the quotient equals
      $ 4/3 (tan(4x))/(4x) (3x)/(sin(3x)). $
      The tangent ratio and the reciprocal sine ratio both tend to 1. The limit is $4/3$.
    ]

    #solution([3.9])[
      Since $1-cos(2x)=2sin^2 x$, the ratio equals $2(sin x/x)^2$ and tends to 2.

      Alternatively, multiply above and below by $1+cos(2x)$. The numerator becomes $sin^2(2x)$. This gives
      $ 4/(1+cos(2x)) ((sin(2x))/(2x))^2 -> 4/2=2. $
    ]

    #solution([3.10])[
      Bisect the central angle. The two right triangles each have hypotenuse $r$ and opposite side $r sin(theta/2)$. The chord is twice this length. Dividing by the arc length gives
      $ (2r sin(theta/2))/(r theta)
        = (sin(theta/2))/(theta/2) -> 1. $
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[
      Since $t>0$, the first inequality gives $0<t<12/600=0.02$. The second gives $t>12/0.02=600$. The corresponding limits are
      $ lim_(t -> 0^+) 12/t=+infinity, quad lim_(t -> +infinity) 12/t=0. $
    ]

    #solution([4.2])[
      At $x=n pi$ the function is zero. At $x=(2n+1)pi/2$ it equals $x^2$, which grows without bound. Both families contain arbitrarily large positive inputs. The zeros prevent the output from staying above even 1, so the claim fails.
    ]

    #solution([4.3])[
      For $x != 2,-1$ the expression equals $(x+2)/(x+1)^2$. Both limits at 2 are $4/9$, giving a hole at $(2,4/9)$. Near $-1$ the numerator tends to 1 and the denominator tends to zero from above. Both limits are $+infinity$, so $x=-1$ is a vertical asymptote.
    ]

    #solution([4.4])[
      The numerator approaches 2. The denominator is negative on the left and positive on the right. The limits are $-infinity$ and $+infinity$ respectively. If $0<abs(x-1)<0.02$, then $3-x>1.98$, so the magnitude exceeds $1.98/0.02=99$, which exceeds 50.
    ]

    #solution([4.5])[
      Divide by $abs(x)$ to get
      $ (3x/abs(x)-2/abs(x))/sqrt(4+1/x^2). $
      The denominator tends to 2. Draw $y=3/2$ on the right and $y=-3/2$ on the left, since $x/abs(x)$ changes sign.
    ]

    #colbreak()
    #solution([4.6])[
      The leading ratios are $4/x$, $-5/2$ and $-2x^3$. The first two give limits 0 and $-5/2$ respectively at either end. The third gives $-infinity$ at positive infinity and $+infinity$ at negative infinity.
    ]

    #solution([4.7])[
      Polynomial division gives
      $ (2x^2-3x+7)/(x-2)=2x+1+9/(x-2). $
      The non-zero remainder gives the vertical asymptote $x=2$. The last term tends to zero at both ends, so $y=2x+1$ is the oblique asymptote. The graph lies below it for $x<2$ and above it for $x>2$.
    ]

    #solution([4.8])[
      The average cost in francs is $7.50+1200/n$, approaching 7.50. The strict condition $1200/n<0.10$ gives $n>12 000$. At least 12 001 items are needed.
    ]

    #solution([4.9])[
      Subtracting the second from the first gives $100x -> +infinity$. Dividing gives $1+100/x -> 1$. Neither grows more slowly under our definition. Both ratios tend to 1, even though the absolute gap increases.
    ]

    #solution([4.10])[
      With $t=ln x$, we have $x=e^t$ and $t -> +infinity$. The quotient becomes
      $ t^3/sqrt(e^t)=t^3/(sqrt(e))^t. $
      The base $sqrt(e)$ exceeds 1, so the exponential grows faster than the cubic. The limit is zero.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[
      The set is $(-4.2,-4) union (-4,-3.8)$. The lower inequality excludes $-4$, where the distance from the centre is zero.
    ]

    #solution([5.2])[
      The error $6abs(x-1)$ is below 0.3 when $abs(x-1)<0.05$. Any larger radius admits $x=1.05$, where the error equals 0.3. Thus 0.05 is the largest valid radius.
    ]

    #solution([5.3])[
      The proposed radius depends on the test input. Instead, given $epsilon>0$, take $delta=min(1,epsilon/3)$. If $0<abs(x-1)<delta$, then $0<x<2$ and $abs(x+1)<3$. Thus $abs(x^2-1)<3delta<=epsilon$.
    ]

    #solution([5.4])[
      Given $epsilon>0$, take $delta=1$ for the constant function. The error is zero throughout. For the affine function take $delta=epsilon/5$. If $0<abs(x+1)<delta$, then $abs(3-5x-8)=5abs(x+1)<epsilon$.
    ]

    #solution([5.5])[
      Given $epsilon>0$, take $delta=epsilon$. If $0<abs(x-3)<delta$, then $x != 3$, so we can cancel $x-3$ in $(x-3)(x+3)/(x-3)$. The error is $abs(x+3-6)=abs(x-3)<epsilon$.
    ]

    #solution([5.6])[
      By the triangle inequality,
      $ abs(x+a)<=abs(x-a)+2abs(a). $
      Given $epsilon>0$, choose
      $ delta=min(1,epsilon/(1+2abs(a))). $
      If $0<abs(x-a)<delta$, then $abs(x+a)<1+2abs(a)$. Hence $abs(x^2-a^2)<delta(1+2abs(a))<=epsilon$.
    ]

    #colbreak()
    #solution([5.7])[
      Given $epsilon>0$, let $delta=min(1,2epsilon)$. If $0<abs(x-2)<delta$, then $x>1$, so
      $ abs(1/x-1/2)=abs(x-2)/(2abs(x))
        <delta/2<=epsilon. $
    ]

    #solution([5.8])[
      Fix $epsilon_0=1$. For every $delta>0$ choose $x=-delta/2$. Then $0<abs(x)<delta$ but $abs(x)/x=-1$, at distance 2 from 1. This violates the required inequality.
    ]

    #solution([5.9])[
      Given $epsilon>0$, use $epsilon/8$ for $f$ and $epsilon/2$ for $g$. Let $delta$ be the smaller radius. For $0<abs(x-a)<delta$,
      $ abs(4f(x)+g(x)-7)
        &<=4abs(f(x)-2)+abs(g(x)+1) \
        &<4epsilon/8+epsilon/2=epsilon. $
    ]

    #solution([5.10])[
      Given $epsilon>0$, choose
      $ delta=min(2,epsilon/3,sqrt(epsilon/2)). $
      For $0<abs(x)<delta$ we have $3abs(x)<epsilon$ and $2x^2<epsilon$, so $1-epsilon<q(x)<1+epsilon$. For 0.02 the minimum is $1/150$.
    ]

    #solution([5.11])[
      Given $epsilon>0$, take $delta=epsilon^2$. If $0<4-x<delta$, the error $sqrt(4-x)$ is below $epsilon$. For the second limit, given a threshold $M>0$, take $delta=1/M$. Then $0<x-4<delta$ implies $1/(x-4)>M$.
    ]

    #solution([5.12])[
      Given $epsilon>0$, take $N=1/epsilon$. For $x>N$, the error is $1/x<epsilon$. Given $M>0$, choose $N=(M+1)/2$. For $x< -N$ we have $2x+1< -2N+1=-M$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[
      On the left $f(x)=3-x$ and on the right $f(x)=x-3$. Both tend to $0=f(3)$. Given $epsilon>0$, choose $delta=epsilon$. Then $abs(x-3)<delta$ implies $abs(f(x)-f(3))=abs(x-3)<epsilon$.
    ]

    #solution([6.2])[
      The left limit is $1+2=3$. The right limit and actual value are $5-1=4$. There is a jump at 1. The meter is right-continuous there and fails the left-hand test.
    ]

    #solution([6.3])[
      The first tends to $+infinity$ on both sides. The second oscillates between $-1$ and 1 arbitrarily close to zero. For instance, take reciprocals of $pi/2+2n pi$ and $3pi/2+2n pi$. For the third, $abs(x cos(1/x))<=abs(x)$ gives a limit of zero. Only the third admits an extension, with value zero.
    ]

    #solution([6.4])[
      We require $x>=-2$ and $x != plus.minus 1$. The intervals are $[-2,-1)$, $(-1,1)$ and $(1,+infinity)$. At $-2$ the numerator approaches zero from the right while the denominator approaches 3. The right limit equals the value 0.
    ]

    #solution([6.5])[
      The argument must be positive, so $-2<x<2$. The composition is continuous there. At either end from within the interval, $4-x^2 -> 0^+$ and its logarithm tends to $-infinity$.
    ]

    #colbreak()
    #solution([6.6])[
      At 0 the left limit is 1, so $b=1$. At 2 the right limit is 4, so $2a+b=4$. Hence $a=3/2$. The middle rule gives the required values at both boundaries, and every piece is continuous inside its interval.
    ]

    #solution([6.7])[
      For $x>=-1$ with $x != 0$, multiplying by the conjugate gives
      $ (sqrt(1+x)-1)/x=1/(sqrt(1+x)+1). $
      The right side is continuous throughout $[-1,+infinity)$ and gives $1/2$ at zero. It defines the required extension.
    ]

    #solution([6.8])[
      Use $sin(4x)=2sin(2x)cos(2x)$. Wherever the quotient is defined it equals $2cos(2x)$, with limit 2 at zero. Set the value there to 2. All other points $x=k pi/2$ for non-zero integers $k$ are still missing. The cosine formula would extend the function at all of them.
    ]

    #solution([6.9])[
      Take $f(x)=x$. Every value lies between 0 and 1. For any $x$ in the interval, $(x+1)/2$ gives a larger value still below 1. For the unbounded example take $g(x)=1/x$. At $x=1/n$ for integers $n>=2$, the outputs are $n$. Both rules are continuous on $(0,1)$.
    ]

    #solution([6.10])[
      The endpoint outputs are $-1$ and 2. The only positive zero is $sqrt(2)$, which is irrational by Example 6.9. The rational domain omits that input. The full real interval contains it.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[
      The Intermediate Value Theorem gives at least one time strictly between 08:00 and 10:00 and another strictly between 10:00 and noon. A piecewise linear record joining the three readings peaks at 19 °C. Hence 20 °C is not guaranteed.
    ]

    #solution([7.2])[
      The polynomial is continuous and its endpoint values are $-6$ and 6. The sign change guarantees at least one root. The factorisation gives three distinct roots, 1, 2 and 3.
    ]

    #solution([7.3])[
      Write $f(x)=x^3+2x-5$. The endpoint values are $-2$ and 7, so continuity gives a root in $(1,2)$. For $1<=u<v<=2$,
      $ f(v)-f(u)=(v-u)(v^2+u v+u^2+2)>0. $
      Thus there is exactly one root.
    ]

    #solution([7.4])[
      At the midpoints 1.5, 1.25, 1.375 and 1.3125 the signs are respectively positive, negative, positive and positive. The successive right endpoints are 1.5, 1.5, 1.375 and 1.3125. The left endpoint becomes 1.25 at step 2. The final interval $[1.25,1.3125]$ has midpoint 1.28125 and half-length 0.03125. This bounds the absolute error in the root estimate.
    ]

    #solution([7.5])[
      We need $2^(n+1)>=50 000$. Since $2^15=32 768$ and $2^16=65 536$, the smallest sufficient number of halvings is 15.
    ]

    #colbreak()
    #solution([7.6])[
      At 2.5 the output is positive. Keep $[1,2.5]$. At 1.75 the output is negative. Keep $[1.75,2.5]$. Both intervals contain the pole at 2, where continuity fails. The numerator is always 1, so the function has no root.
    ]

    #solution([7.7])[
      The squared distance from $-1$ is least at $-1$ and greatest at $-4$. Thus the maximum is 9 at $-1$ and the minimum is 0 at $-4$. On $(-4,1]$ the maximum remains 9. The values approach 0 as $x -> -4^+$ but stay positive, so there is no minimum.
    ]

    #solution([7.8])[
      The function grows without bound on the right of zero, so it is discontinuous at zero and the theorem does not apply. The minimum is 0 at zero. There is no maximum since $g(1/n)=n$ for every positive integer $n$.
    ]

    #solution([7.9])[
      Since $0<13.5<30$, continuity guarantees a time when $z(t)=13.5$. The display then shows the greatest integer at most 4.5, namely 4. It never shows a non-integer.
    ]

    #solution([7.10])[
      For $h != 0$ close to zero, the displacement is
      $ (a+h)^2+2(a+h)-(a^2+2a)
        =2a h+h^2+2h. $
      Dividing by $h$ gives $2a+h+2$. Its limit is $2a+2$ metres per second. At $a=3$ the instantaneous velocity is 8 m/s.
    ]
  ]
]
