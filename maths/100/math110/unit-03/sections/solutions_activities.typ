#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      The minimum $-1$ still occurs at 2. For $1<t<3$, $abs(t-2)<1$, so $D(t)<0$. Moving halfway from $t$ towards the nearer endpoint increases $abs(t-2)$ and hence $D(t)$. Either direction works at 2. No maximum is attained.
    ]

    #solution([1.2])[
      The derivative $3(x^2-1)$ vanishes at $-1$ and 1. The points are $(-1,2)$ and $(1,-2)$. Since $f(x)-f(-1)=(x+1)^2(x-2)<=0$ near $-1$, the first is a local maximum. The value $f(3)=18$ is higher.
    ]

    #solution([1.3])[
      At a minimum the numerator is non-negative. The quotient is non-positive for $h<0$ and non-negative for $h>0$. For $abs(x)$ at zero the quotients are $-1$ and 1 respectively. There is no common limit, so we cannot conclude that the derivative is zero.
    ]

    #solution([1.4])[
      The minimum is 0 at 0 and the maximum is 1 at 1. Neither input is interior. The extended line has slope 1 everywhere, but on the restricted interval one side of the comparison is missing at each endpoint.
    ]

    #solution([1.5])[
      Sine is continuous and differentiable everywhere, with value zero at both endpoints. Its derivative $cos x$ vanishes at $pi/2$ and $3pi/2$ inside the interval. The theorem allows more than one point.
    ]

    #solution([1.6])[
      Both endpoint values equal 1. In the interior the derivative exists and equals 1. At zero the right limit is 0, different from $f(0)=1$. Continuity on the closed interval fails, and there is no horizontal tangent inside.
    ]

    #colbreak()
    #solution([1.7])[
      The slope is $(36-4)/(6-2)=8$. The secant is $S=4+8(t-2)=8t-12$. Subtracting gives $D(t)=t^2-8t+12=(t-4)^2-4$. Its derivative $2t-8$ vanishes at four seconds. Both velocities are then 8 m/s.
    ]

    #solution([1.8])[
      The square root is continuous on $[0,4]$ and differentiable on $(0,4)$. The slope between the endpoints is $2/4=1/2$. Solving $1/(2sqrt(c))=1/2$ gives $c=1$. The theorem requires only continuity at zero.
    ]

    #solution([1.9])[
      At 1 and 3 the positions are 1 and 9 metres. Solve $3(t-1)^2=4$. Only $1+2/sqrt(3) approx 2.155$ seconds lies inside the interval. The quadratic model reached this rate at two seconds.
    ]

    #solution([1.10])[
      The function is constant at $-1$ to the left of zero and 1 to the right. Its derivative is zero everywhere in its domain. The interval $[-1,1]$ includes zero, where the function is undefined, so the theorem cannot connect the two pieces.
    ]

    #solution([1.11])[
      Equal inputs give equality. Otherwise apply the Mean Value Theorem to sine between the two inputs, in increasing order. For some intermediate $c$,
      $ abs(sin u-sin v)=abs(cos c) abs(u-v). $
      Since $abs(cos c)<=1$, the sine error is at most 0.003.
    ]

    #solution([1.12])[
      The polynomial changes sign from $-1$ to 2. Continuity gives a root, and $2x>=2$ on $[1,2]$ precludes two roots by Rolle's theorem. The residual is $1.41^2-2=-0.0119$. The error is at most $0.0119/2=0.00595$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[
      For $abs(x)>1$, $3(x^2-1)>0$. The Mean Value Theorem proves strict increase on each interval separately. Across the gap $-1<1$ but $f(-1)=2>f(1)=-2$. Strict increase fails on the union.
    ]

    #solution([2.2])[
      At $-1$ the quotient is $h^2$ from the left and zero from the right. At 1 it is zero from the left and $h^2$ from the right. Both limits are zero. The derivative vanishes on $[-1,1]$ and is positive elsewhere. Non-decrease permits equal outputs.
    ]

    #solution([2.3])[
      The derivative $3(x+2)(x-2)$ has signs $+,-,+$ across $-2$ and 2. The function increases strictly on $(-infinity,-2]$ and $[2,infinity)$ and decreases strictly on $[-2,2]$. There is a local maximum at $(-2,17)$ and a local minimum at $(2,-15)$.
    ]

    #solution([2.4])[
      Outside $[-1,1]$ use $x^2-1$ with slope $2x$. Inside use $1-x^2$ with slope $-2x$. Across $-1,0,1$ the successive signs are $-,+,-,+$. The corners $(-1,0)$ and $(1,0)$ are minima. The stationary point $(0,1)$ is a local maximum.
    ]

    #solution([2.5])[
      Reflection through the origin exchanges maxima and minima. At $-3,-1,1,2$ the values are $-18,2,-2,2$. The minimum is $-18$ at $-3$. Both $-1$ and 2 give the maximum 2.
    ]

    #solution([2.6])[
      The function decreases strictly for positive inputs. On $(0,2]$ the range is $[1/5,1)$, with minimum $1/5$ at 2 and no maximum. On $(0,2)$ the range is $(1/5,1)$ and neither bound is attained.
    ]

    #colbreak()
    #solution([2.7])[
      Both stretches rise since $3(x^2-1)>0$. On $(-2,-1)$ the slope decreases because $6x<0$. On $(1,2)$ the slope increases because $6x>0$.
    ]

    #solution([2.8])[
      The second derivative $e^x$ is positive, so the graph lies above the tangent at zero, whose equation is $Y=1+x$. Thus $e^(-0.2)>=0.8$. For a negative step the intermediate slope is smaller than 1, but multiplication by the negative step reverses the inequality.
    ]

    #solution([2.9])[
      From $p'=4x^2(x-3)$ we get $p''=12x(x-2)$. Its signs across 0 and 2 are $+,-,+$. Both $(0,0)$ and $(2,-16)$ are inflections. Only the first is stationary since $p'(2)=-16$.
    ]

    #solution([2.10])[
      The second derivative $2/x^3$ is negative on the left and positive on the right. There is no point at zero on this graph. In Example 2.10 the two pieces join continuously, so the change of bend occurs at a graph point.
    ]

    #solution([2.11])[
      The derivative $1-4/x^2$ vanishes at $plus.minus 2$. Since $f''=8/x^3$, we have a local maximum at $(-2,-4)$ and a local minimum at $(2,4)$. Neither is absolute. The function is unbounded above and below as $x$ approaches zero from opposite sides.
    ]

    #solution([2.12])[
      At 3 the second derivative $12x(x-2)$ is 36, confirming a strict minimum. At zero it vanishes. The negative first derivative on both sides shows continued descent. The bend changes from up to down, so the origin is a stationary inflection.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[
      For $x!=1$, cancellation gives $x(x-1)/(x-1)=x$. Both intercepts are at $(0,0)$. The line must have a hole at $(1,1)$ since the original denominator vanishes there.
    ]

    #solution([3.2])[
      Cosine is even and adding $pi$ to $x$ adds $2pi$ to its argument. Every period must carry the zero at 0 to another zero. The zeros are $k pi$ for integers $k$, so the least positive period is $pi$. Reflect $[0,pi/2]$ across zero and repeat the resulting piece every $pi$.
    ]

    #solution([3.3])[
      The reciprocal square tends to $+infinity$ from both sides, giving a vertical asymptote. The quotient equals $x+1$ off 1 and tends to 2 from both sides, giving a hole at $(1,2)$. The square root tends to zero from the right only. Plot the included endpoint $(1,0)$.
    ]

    #solution([3.4])[
      The horizontal asymptote is $Y=2$ since $g(x)-2=(x-2)/(x^2+1) -> 0$ at both ends. The difference changes sign at 2. The left tail approaches from below and the right tail from above.
    ]

    #solution([3.5])[
      Strict decrease holds on $(-1,0]$ and $[0,1)$ separately. For $-1<u<0<v<1$, $f(u)>f(0)>f(v)$, joining the two intervals. At 1 the graph breaks. The left limit is negative infinity and the right limit positive infinity.
    ]

    #solution([3.6])[
      Write $A=3sqrt(3)/2$. From left to right the ranges are $(-infinity,-A]$, $RR$ and $[A,infinity)$. Since $3>A$, there is one intersection on the middle branch and two on the right, one on each side of its minimum. Continuity and strict monotonicity on each stretch give exactly three.
    ]

    #colbreak()
    #solution([3.7])[
      Substitution gives $f''(plus.minus sqrt(3))=plus.minus 12sqrt(3)/8$. The negative sign on the left confirms a local maximum and the positive sign on the right a local minimum. At zero the test is inconclusive since $f''(0)=0$.
    ]

    #solution([3.8])[
      The formula $1-(x^2+1)/(x^2-1)^2$ gives limits $-infinity$ at $1^+$ and 1 at positive infinity. Since $f''>0$ there, $f'$ rises strictly, crossing zero at $sqrt(3)$. The limiting slope agrees with the line $Y=x$.
    ]

    #solution([3.9])[
      Reflection in the horizontal axis gives the line $Y=-x$ and a right-hand local maximum at $(sqrt(3),-3sqrt(3)/2)$. The origin remains a stationary inflection. The central branch now rises.
    ]

    #solution([3.10])[
      The new function is $(x^2-1)^2$. Its zeros are $plus.minus 1$, both stationary minima. Its vertical intercept is $(0,1)$. The inflections keep their inputs $plus.minus 1/sqrt(3)$ and rise to height $1-5/9=4/9$.
    ]

    #solution([3.11])[
      Since $S(x)=T(2x)/2$, both coordinates are halved. The maximum is $(1/2,1/(2e))$ and the inflection is $(1,e^(-2))$. Indeed $S'=(1-2x)e^(-2x)$ changes from positive to negative at $1/2$ and $S''=4(x-1)e^(-2x)$ changes from negative to positive at 1.
    ]

    #solution([3.12])[
      For $x!=1$ the formula is $x+1$. Draw the line with an open circle at $(1,2)$. A fine grid can still miss the exact input 1. Even if sampled, a single missing pixel may be hidden by the width of the line.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[
      A depth of 20 m leaves 20 m along the wall, giving 400 m². These three trials show that 450 m² is attainable. They leave infinitely many other feasible depths unchecked.
    ]

    #solution([4.2])[
      The interior candidates give $P(-1)=2$ and $P(1)=-2$. The endpoints give $P(-2)=-2$ and $P(2)=2$. Thus $-1$ and 2 both maximise the score, with common value 2.
    ]

    #solution([4.3])[
      Write $x=(60-y)/2$ for $0<y<60$. Then $A(y)=30y-y^2/2$ and $A'(y)=30-y$. The sign changes from positive to negative at $y=30$. This gives depth 15 m and area 450 m².
    ]

    #solution([4.4])[
      From $60-2x<=36$ obtain $x>=12$, so $12<=x<30$. The unrestricted optimum $x=15$ is feasible. Its length is 30 m, leaving 6 m free. The inequality is inactive.
    ]

    #solution([4.5])[
      The derivative $2-1200/x^2$ is positive for $x>=30$. The shortest frame uses the smallest feasible width, 30 cm, and height $600/30=20$ cm. The perimeter is 100 cm, an increase of $100-40sqrt(6) approx 2.02$ cm.
    ]

    #solution([4.6])[
      The smaller cut gives $3.5 dot 25 dot 13=1137.5$ cm³. The larger gives $4.5 dot 23 dot 11=1138.5$ cm³. The losses are 14.5 and 13.5 cm³ respectively. Choose the 4.5 cm cut.
    ]

    #colbreak()
    #solution([4.7])[
      Keep $h=250/r^2$ and remove one disk. Now $S=pi r^2+500pi/r$ and $S'=2pi(r^3-250)/r^2$. The sign changes from negative to positive at $r=root(3,250)$ cm. Here $h=r$ and the minimum area is $3pi dot 250^(2/3)$ cm².
    ]

    #solution([4.8])[
      Launching at $B$ takes $6/15+4/9=38/45$ hours. Launching at $A$ takes $sqrt(52)/9 approx 0.801$ hours. The straight route from $A$ is shortest, but it is entirely on water. Cycling part of the route saves enough time to justify the extra distance.
    ]

    #solution([4.9])[
      The derivative is $5(-1+x/sqrt(x^2+16))<0$ for $0<=x<=6$. Hence the minimum occurs at $x=6$. Equal prices favour the shortest route, the straight segment $A C$, costing $5sqrt(52)$ units.
    ]

    #solution([4.10])[
      Profit increases up to 50 since $60-q>0$ on the feasible interval. At 50 kits profit is $3000-1250-300=1450$ francs. Another 150 francs of fixed cost reduces it to 1300 francs at the same output. Every feasible profit falls by the same amount.
    ]

    #solution([4.11])[
      The depths 12, 15 and 19 give lengths 36, 30 and 22 respectively. The areas are 432, 450 and 418 m². The maximum uses 15 m by 30 m and the minimum 19 m by 22 m.
    ]

    #solution([4.12])[
      Both unrestricted lengths exceed 24 m. In each case area falls with depth on the feasible interval. At 60 m the dimensions are 18 m by 24 m. At 61 m they are 18.5 m by 24 m. Area rises from 432 to 444 m². The fixed wall forces all the extra fence into the two sides.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[
      The new coordinate is $2-s(t)$. At $0,1,3,4$ seconds it gives $2,-2,2,-2$ metres. The displacement is $-2-2=-4$ m. The three stages still contribute 4 m each, so the distance is 12 m.
    ]

    #solution([5.2])[
      The positions are 4 m at both ends. Average velocity is zero. The trip from 4 to 0 and back gives 8 m in 3 s, so the average speed is $8/3$ m/s. The two signed displacements cancel.
    ]

    #solution([5.3])[
      The velocity $3(t-2)^2$ vanishes only at 2 and stays positive on both sides. There is no reversal. From $-8$ m to 8 m the distance is 16 m.
    ]

    #solution([5.4])[
      The signs of $v$ and $a$ agree on $(1,2)$ and $(3,4)$. At 1 the acceleration is $-6$ m/s². Speed equals $v$ immediately before 1 and $-v$ just after it. Its one-sided slopes are $-6$ and 6 m/s², so there is no derivative there.
    ]

    #solution([5.5])[
      Solving $12pi=2pi r dot(r)$ gives $dot(r)=6/r$ in the stated units. The two rates are 2 and 1 cm/s. A longer circumference needs less radial advance to add the same area.
    ]

    #solution([5.6])[
      The height is $sqrt(25-16)=3$ m. With $dot(x)=-0.6$ m/s, $dot(y)=-(4/3)(-0.6)=0.8$ m/s. The slider rises. Indeed $4(-0.6)+3(0.8)=0$.
    ]

    #colbreak()
    #solution([5.7])[
      At 1 m the radius is 0.5 m. The area is $pi/4$ m², one quarter of the area at 2 m. The same inflow produces four times the rate, $0.48/pi approx 0.153$ m/min.
    ]

    #solution([5.8])[
      The surface radius is 1.5 m. The net rate is $2.25pi dot 0.01$ m³/min, or $22.5pi$ litres/min. Add the outflow to find the inflow $60+22.5pi approx 130.7$ litres/min. The level responds to net flow.
    ]

    #solution([5.9])[
      We have $R=sqrt(g^2+16)$ and $dot(R)=g dot(g)/R$. At 3 s, $g=3$ and $R=5$, giving $-9/5$ m/s. At 4 s, $g=0$ and $R=4$, giving zero. The positive lateral gap keeps the denominator away from zero.
    ]

    #solution([5.10])[
      In metres and seconds,
      $ D^2&=(300-12t)^2+(400+5t)^2 \
         &=250000-3200t+169t^2. $
      Its derivative changes from negative to positive at $t=1600/169 approx 9.47$ s. Both vehicles keep moving. Only their separation has zero rate at this instant.
    ]

    #solution([5.11])[
      With time in hours, $N=30000e^(0.04t)$ and $V=50e^(0.06t)$. Division gives $C=600e^(-0.02t)$. Solving $e^(-0.02t)=1/2$ gives $t=(ln 2)/0.02 approx 34.66$ h.
    ]

    #solution([5.12])[
      Use $-2 dot 0.01/h$ with depths in metres. The estimates are $-4%$ at 0.5 m and $-1%$ at 2 m. The same absolute bias matters more in shallow water.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[
      Let $f(x)=cos x-x$. It is continuous with $f(0)=1$ and $f(1)<0$. Its derivative $-sin x-1$ is negative on $[0,1]$, giving exactly one root there. Every solution must lie in $[-1,1]$ since $abs(cos x)<=1$. On $[-1,0)$ cosine is positive and $x$ negative.
    ]

    #solution([6.2])[
      At 0.65625 and 0.671875 the residuals are both negative. Replace the left endpoint twice to get $[0.671875,0.6875]$. The midpoint 0.6796875 has error at most 0.0078125. The last tested point became the left endpoint of the new interval.
    ]

    #solution([6.3])[
      At $3/4$ the slope is $43/16$ and the height is $11/64$. The line is $y=11/64+(43/16)(x-3/4)$. Its zero is $3/4-11/172=59/86 approx 0.68604651$.
    ]

    #solution([6.4])[
      Direct substitution gives $f(p)=0.000000470168151552$. Since $f'>=1$, the error is below $4.71 times 10^(-7)$. The reported decimal differs from the internal iterate, so the residual of the latter no longer measures the reported value.
    ]

    #solution([6.5])[
      For $x!=2$, $N(x)=x-(x-2)/2=(x+2)/2$. From 6 we get 4, 3 and 2.5. The error halves at every step because $N(x)-2=(x-2)/2$.
    ]

    #solution([6.6])[
      The update is $x(1-ln x)$. At 3 it is negative since $3>e$. Starting at $1.5$ works since $ln(1.5)<1$, so the first update is positive.
    ]

    #colbreak()
    #solution([6.7])[
      The ratio $f(x)/f'(x)=3(root(3,x))^3=3x$ gives $N(x)=-2x$. The sequence $1,-2,4,-8,16,dots$ alternates but doubles its distance from zero each time.
    ]

    #solution([6.8])[
      The outputs are 2, 1, 2 and 1. For non-zero $x$, Newton gives $x-(x^2-2)/(2x)=(x+2/x)/2$. Averaging changes the iteration while retaining the two fixed points.
    ]

    #solution([6.9])[
      Solve $r=1-r/2$ to get $r=2/3$. The outputs are $1,1/2,3/4,5/8$. Plot each output vertically to the line $y=1-x/2$, then horizontally to $y=x$. Since $g(x)-r=-(x-r)/2$, the error reverses sign and halves in magnitude.
    ]

    #solution([6.10])[
      We have $abs(p'(r))=3r^2>3(0.68)^2=1.3872$. By continuity the slope magnitude stays above 1 near the root. The Mean Value Theorem makes the next non-zero error larger in magnitude. The negative slope reverses its sign.
    ]

    #solution([6.11])[
      Require $3/2^(n+1)<=10^(-4)$. After 13 updates the bound is $3/16384 approx 0.0001831$. After 14 it is $3/32768 approx 0.0000916$. Thus 14 halvings suffice and 13 do not guarantee the target.
    ]

    #solution([6.12])[
      The first step gives $5 times 10^(-8)$. The distance to the fixed point 5 is still 4.99999995. The proposed test would stop immediately with a large error.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[
      Every ratio has form $infinity/infinity$. Simplifying gives $1/x$, $5+1/x$ and $x$, with limits 0, 5 and positive infinity. The ratio $(x(2+sin x))/x$ oscillates between 1 and 3 although the numerator is at least $x$ for positive $x$.
    ]

    #solution([7.2])[
      The chord slope is $(8-1)/(4-1)=7/3$. Solve $3t/2=7/3$ to obtain $t=14/9$. Separate applications give $3t^2=7$ for $f$ and $2t=3$ for $g$. The times $sqrt(7/3)$ and $3/2$ differ.
    ]

    #solution([7.3])[
      Here $Delta f=2$ and $Delta g=0$. The product identity becomes $0=2 dot 2c$, giving $c=0$. Both $Delta g$ and $g'(0)$ vanish, so neither quotient is defined.
    ]

    #solution([7.4])[
      Both functions tend to zero. The denominator derivative $5cos(5x)$ is positive when $abs(x)<pi/10$. Thus the derivative ratio $2e^(2x)/(5cos(5x))$ gives limit $2/5$.
    ]

    #solution([7.5])[
      The numerator tends to $-infinity$ and the denominator to $+infinity$. The derivative ratio is $(1/x)/(-1/x^2)=-x$, tending to zero. The original quotient is negative for $0<x<1$, so it approaches from below.
    ]

    #solution([7.6])[
      Direct substitution gives 1. For $x!=0$ the derivative ratio $2x/(4x)$ equals $1/2$. The original numerator and denominator both approach 1, so neither indeterminate quotient form occurs.
    ]

    #colbreak()
    #solution([7.7])[
      Put the exponential in the denominator as $e^(2x)$. The ratio $x/e^(2x)$ has two unbounded terms and the denominator derivative is positive. The new quotient $1/(2e^(2x))$ tends to zero.
    ]

    #solution([7.8])[
      The first power has form $0^0$. Its logarithm $x ln x$ tends to zero by Example 7.7. The second has form $infinity^0$. Its logarithm $(ln x)/x$ tends to zero since the derivative ratio is $1/x$. Both powers therefore tend to $e^0=1$.
    ]

    #solution([7.9])[
      Cube $(ln x)/x^(1/3) -> 0$ to obtain $(ln x)^3/x -> 0$. Dividing the proposed sum by $4x$ now gives $1+(ln x)^3/(4x) -> 1$. The equivalent is $4x$.
    ]

    #solution([7.10])[
      The derivative $x e^(-3x)(2-3x)$ changes from positive to negative at $2/3$. The maximum is $4/(9e^2)$. Applying the rule twice to $x^2/e^(3x)$ leaves $2/(9e^(3x)) -> 0$. The decay eventually outweighs the quadratic factor.
    ]

    #solution([7.11])[
      Rewrite the ratio as $1/2 ((sin(x/2))/(x/2))^2$, which tends to $1/2$. Alternatively the first derivative ratio is $(sin x)/(2x)$, giving $1/2$ by the standard sine limit.
    ]

    #solution([7.12])[
      For $x> -1$ near zero the form is $0/0$. The derivative ratio simplifies to
      $ (1/(1+x)-1)/(2x)=-1/(2(1+x)) -> -1/2. $
      Since $x^2>0$ off zero, the graph lies below its tangent nearby. This agrees with the negative second derivative $-1/(1+x)^2$.
    ]
  ]
]
