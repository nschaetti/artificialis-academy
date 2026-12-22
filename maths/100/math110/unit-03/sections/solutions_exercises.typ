#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      The only critical number is 2 since $f'=2x-4$. The endpoint values are $f(-1)=6$ and $f(4)=1$, while $f(2)=-3$. Thus the global maximum is 6 and the global minimum is $-3$. Both endpoints are local maxima since $(x-2)^2-3$ decreases as we move a short way inward from either end.
    ]

    #solution([1.2])[
      The fourth power is non-negative and has a minimum at zero. Fermat applies and $f'(0)=0$. The fifth power changes sign there, so there is no extremum despite $g'(0)=0$. The last function has a maximum at zero but slopes 1 and $-1$ from opposite sides. It fails the differentiability condition.
    ]

    #solution([1.3])[
      Fermat gives $p'(-2)=-4+b=0$, so $b=4$. Then $p(-2)=4-8+d=3$ gives $d=7$. Completing the square yields $(x+2)^2+3$, confirming the minimum.
    ]

    #solution([1.4])[
      The polynomial is continuous and differentiable, with roots $-2,0,2$. Rolle applies on the whole interval and separately on each half. There must be at least two distinct points. Solving $3c^2-4=0$ gives exactly $-2/sqrt(3)$ and $2/sqrt(3)$, one in each gap.
    ]

    #solution([1.5])[
      The function is undefined at zero. It is neither continuous on $[-1,1]$ nor differentiable throughout $(-1,1)$. Its derivative $-2/x^3$ never vanishes where defined.
    ]

    #colbreak()
    #solution([1.6])[
      The logarithm is continuous and differentiable for positive inputs. The secant slope is $1/(e-1)$. Equating this to $1/c$ gives $c=e-1$. Since $e approx 2.718$, we have $1<c<e$.
    ]

    #solution([1.7])[
      If velocity existed throughout the open interval, the Mean Value Theorem would give some instant with velocity
      $ (42-12)/(8-2)=5 "m/s". $
      The strict inequality is therefore impossible. A constant velocity of 5 m/s would meet the readings if equality were allowed.
    ]

    #solution([1.8])[
      Let $g(x)=x^2+sin x$. Its derivative equals $f'$ throughout $RR$. Therefore $f-g$ is constant. At zero the difference is $4-0=4$, so $f(x)=x^2+sin x+4$ for every real input.
    ]

    #solution([1.9])[
      The logarithm satisfies the hypotheses on this positive interval. Its derivative lies between $10/11$ and 1, strictly so in the interior. Multiply by the step $1/10$ and use $ln 1=0$ to obtain
      $ 1/11 < ln(1.1) < 1/10. $
    ]

    #solution([1.10])[
      Set $f(x)=x^3+2x-5$. The values $f(1)=-2$ and $f(2)=7$ give a root by continuity. Since $f'=3x^2+2$ is positive on $RR$, Rolle rules out any second real root. Between 1 and 2 the stronger bound $f'>=5$ holds. At $p=1.33$ we get $f(p)=2.352637+2.66-5=0.012637$. Thus the absolute error is at most $0.012637/5=0.0025274$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[
      The derivative $3(x-2)^2$ is positive on either side of 2. This gives strict increase on $(-infinity,2]$ and $[2,infinity)$. For $u<2<v$ we have $f(u)<1<f(v)$, which settles the remaining pairs.
    ]

    #solution([2.2])[
      The derivative $3(x-1)(x-3)$ has signs $+,-,+$ on the intervals cut by 1 and 3. The graph rises on $(-infinity,1]$, falls on $[1,3]$ and rises on $[3,infinity)$. There is a strict local maximum at $(1,4)$ and a strict local minimum at $(3,0)$.
    ]

    #solution([2.3])[
      To the left of 2 the formula is $2-x/2$, with slope $-1/2$. To the right it is $3x/2-2$, with slope $3/2$. At 2 the pieces meet with different slopes. This sole critical number gives a strict minimum at $(2,1)$.
    ]

    #solution([2.4])[
      The polynomial is continuous and $f'=4x(x-1)(x+1)$. Include the endpoint 1 only once. At $-2,-1,0,1$ the values are $8,-1,0,-1$. Thus 8 is the absolute maximum at $-2$ and $-1$ is the absolute minimum at both $-1$ and 1.
    ]

    #solution([2.5])[
      The derivative $1/(1+x)^2$ is positive. The graph rises continuously from zero and $1-1/(1+x)$ approaches 1 from below. The range is $[0,1)$. Only the lower bound is attained, at zero.
    ]

    #colbreak()
    #solution([2.6])[
      Since $f''=6x-12$, the graph is concave down on $(-infinity,2)$ and concave up on $(2,infinity)$. The inflection is $(2,2)$. Its slope is $3(2-1)(2-3)=-3$, so the tangent is oblique.
    ]

    #solution([2.7])[
      For positive $x$, $f''(x)=-1/(4x^(3/2))<0$. The square root lies below its tangent at 4, whose slope is $1/4$. Hence $sqrt(4.2)<=2+0.2/4=2.05$.
    ]

    #solution([2.8])[
      Solve $5(x^4-1)=0$ to get $x=plus.minus 1$. The second derivative $20x^3$ is negative at $-1$ and positive at 1. The local maximum is $(-1,4)$ and the local minimum is $(1,-4)$. The sole change of concavity is at $(0,0)$.
    ]

    #solution([2.9])[
      Both second derivatives vanish at zero. For the sixth power, $6x^5$ changes from negative to positive and $30x^4$ stays positive off zero. The origin is a strict minimum without an inflection. For the seventh power, $7x^6$ stays positive off zero while $42x^5$ changes sign. The origin is a stationary inflection without an extremum.
    ]

    #solution([2.10])[
      We have $f'=(1-x)e^(-x)$ and $f''=(x-2)e^(-x)$. The graph rises to an absolute maximum of $1/e$ at 1 and then falls. Since $f(0)=0$ and $f(x)>0$ for positive inputs, zero is the minimum at 0. The inflection is $(2,2e^(-2))$. For $x>2$ the graph falls and is concave up.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[
      Factoring gives $x(x^2-1)/(x^2-1)=x$ for all real $x$ except $-1$ and 1. The domain is symmetric and the function odd. Both intercepts are at the origin. Remove $(-1,-1)$ and $(1,1)$ from $Y=x$.
    ]

    #solution([3.2])[
      The maxima 2 occur at $k pi$ and the minima 0 at $pi/2+k pi$ for integers $k$. The latter are the zeros. The least positive spacing of maxima is $pi$, a period by the cosine identity. On $[0,pi]$ the derivative $-2sin(2x)$ gives a fall from 2 to 0 then a rise to 2.
    ]

    #solution([3.3])[
      Division gives $x+1+2/(x-1)$. At 1 the left limit is $-infinity$ and the right limit $+infinity$. The line $Y=x+1$ is approached from below on the left and above on the right.
    ]

    #solution([3.4])[
      Put $A=3sqrt(3)/2$. The middle branch always gives one solution. For $abs(k)<A$ there are no others. At $abs(k)=A$ one outer branch touches the level, giving two solutions in total. For $abs(k)>A$ one outer branch crosses the level twice, giving three in total.
    ]

    #solution([3.5])[
      Factor $x^2(x-3)$. The graph touches the axis at 0 and crosses at 3. Since $f'=3x(x-2)$, it rises to $(0,0)$, falls to $(2,-4)$ and rises again. The first point is a local maximum and the second a local minimum. Since $f''=6(x-1)$, the bend changes from down to up at $(1,-2)$. The tails follow the sign of $x^3$.
    ]

    #colbreak()
    #solution([3.6])[
      The graph is even, with positive values approaching zero at both ends. The derivative $-2x/(1+x^2)^2$ gives a rise to $(0,1)$ then a fall. The range is $(0,1]$. Since $f''=(6x^2-2)/(1+x^2)^3$, the graph bends down between the inflections $(plus.minus 1/sqrt(3),3/4)$ and up outside.
    ]

    #solution([3.7])[
      For $x>0$ the limits are $-infinity$ at $0^+$ and 0 at infinity. The graph crosses at 1. The derivative $(1-ln x)/x^2$ changes from positive to negative at $e$, giving maximum $1/e$. The second derivative $(2ln x-3)/x^3$ changes from negative to positive at $e^(3/2)$, giving height $3/(2e^(3/2))$ there.
    ]

    #solution([3.8])[
      Comparing with $x^3/3-4x$ and using the initial value gives $g(x)=x^3/3-4x+1$. The signs $+,-,+$ of $g'$ give a local maximum $(-2,19/3)$ and local minimum $(2,-13/3)$. Neither is absolute on $RR$. The sign of $g''=2x$ changes at the inflection $(0,1)$.
    ]

    #solution([3.9])[
      This is the upper semicircle of radius 2. The slope $-x/sqrt(4-x^2)$ vanishes at the top $(0,2)$ and becomes unbounded at the ends. The tangents there are $X=plus.minus 2$. Both endpoints give the minimum zero and neither has a finite derivative.
    ]

    #solution([3.10])[
      The outputs are $-100$ and 100. The line crosses midway at $0.01$. This input is excluded. Also the numerator 1 never vanishes, so there is no zero anywhere in the domain.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[
      Extra fencing can increase depth, so use all 80 m. The length is $80-2x<=32$ and positive, giving $24<=x<40$. Since $A'=80-4x<0$ there, choose depth 24 m and length 32 m. The maximum is 768 m².
    ]

    #solution([4.2])[
      Let $x$ be the short side and $y$ the other. Then $3x+2y=90$ and $0<x<=18$ since $x<=y$. The area $45x-1.5x^2$ has derivative $45-3x$, changing from positive to negative at 15. The other side is 22.5 m and the area is 337.5 m².
    ]

    #solution([4.3])[
      Width $x$ gives height $800/x$ and perimeter $2x+1600/x$. Its derivative $2-1600/x^2$ is negative throughout $0<x<=25$. Choose 25 cm by 32 cm. The minimum perimeter is 114 cm.
    ]

    #solution([4.4])[
      For $0<x<12$, $V=x(24-2x)^2$. The derivative $(24-2x)(24-6x)$ changes from positive to negative at 4. The maximum is $4 dot 16^2=1024$ cm³. Volume tends to zero at both ends because the height or the base vanishes.
    ]

    #solution([4.5])[
      Measure cost in units of the side price per cm². With $h=128/r^2$,
      $ C=4pi r^2+256pi/r. $
      The derivative $8pi(r^3-32)/r^2$ changes from negative to positive at $r=root(3,32)$ cm. The optimal height is $128/r^2=4r$.
    ]

    #colbreak()
    #solution([4.6])[
      For $0<=x<=6$ the time is $(6-x)/12+sqrt(x^2+16)/6$. The derivative vanishes when $2x=sqrt(x^2+16)$, giving $x=4/sqrt(3)$. The slope increases strictly since the second derivative is $16/(6(x^2+16)^(3/2))>0$. Launch $4/sqrt(3)$ km before $B$. Total time is $1/2+1/sqrt(3)$ hours.
    ]

    #solution([4.7])[
      Profit is $75q-q^2-200$. Its slope changes from positive to negative at 37.5. Only 37 and 38 need comparison. Each gives $37 dot 38-200=1206$ francs. Both are optimal.
    ]

    #solution([4.8])[
      Since $C'=1-16/x^2$, cost decreases to $C(4)=8$ and increases afterwards. On $x>5$ there is no minimum. The lower bound $5+16/5=8.2$ is approached but never reached.
    ]

    #solution([4.9])[
      Require $450-2(x-15)^2>=441$. Thus $abs(x-15)<=3/sqrt(2)$. The allowed depths run from about 12.879 m to 17.121 m, including the exact endpoints $15 plus.minus 3/sqrt(2)$.
    ]

    #solution([4.10])[
      With length $y$ the area is $30y-y^2/2$, increasing to 30 m and decreasing afterwards. For $0<W<30$ take $y=W$, giving $M(W)=30W-W^2/2$. For $W>=30$ use $y=30$, giving $M(W)=450$. The values agree at the join. The left rate $30-W$ tends to zero and the right rate is zero, so $M'(30)=0$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[
      The velocity $2t-6$ changes from negative to positive at 3 s. The positions at 0, 3 and 5 s are 5, $-4$ and 0 m. The displacement is $-5$ m, while distance is $9+4=13$ m. Division by 5 s gives average velocity $-1$ m/s and average speed 2.6 m/s.
    ]

    #solution([5.2])[
      The velocity is negative on $(2,5)$. Acceleration $2t-7$ changes sign at $7/2$. The two signs agree on $(2,7/2)$ and $(5,6)$, where speed increases.
    ]

    #solution([5.3])[
      The velocity is $-6sin(2t)$ and acceleration is $-12cos(2t)$. At $pi/4$ seconds these give $-6$ m/s and 0 m/s². The first positive solution of $sin(2t)=0$ is $t=pi/2$ seconds.
    ]

    #solution([5.4])[
      From $V=4pi r^3/3$ and $A=4pi r^2$,
      $ dot(V)&=4pi r^2 dot(r)=-20pi, \
         dot(A)&=8pi r dot(r)=-8pi. $
      We used $dot(r)=-0.2$ cm/s. Volume decreases in cm³/s and area in cm²/s.
    ]

    #solution([5.5])[
      Let $x$ be the distance from the wall and $y$ the height. Then $x^2+y^2=100$ and $x dot(x)+y dot(y)=0$. At $x=6$ we have $y=8$. Thus $dot(y)=-6(0.5)/8=-0.375$ m/s. The top descends at 0.375 m/s.
    ]

    #colbreak()
    #solution([5.6])[
      Similar triangles give $r=h/3$, so $V=pi h^3/27$. At $h=3$ m and $dot(h)=-0.02$ m/min,
      $ dot(V)=(pi h^2)/9 dot(h)=-0.02pi $
      in m³/min. The signed net flow is $-20pi$ litres/min.
    ]

    #solution([5.7])[
      Take positive angles towards the moving trolley. At distance $x$ along the rail, $tan theta=x/20$. Differentiation gives $sec^2 theta dot(theta)=dot(x)/20$. Since $sec^2 theta=1+(15/20)^2=25/16$, the rate is $(4/20)(16/25)=0.128$ rad/s.
    ]

    #solution([5.8])[
      For $t>=0$, $D=sqrt((6t)^2+(8t)^2)=10t$. Thus the rate is 10 km/h at half an hour. At departure the formula obtained by dividing by $D$ fails. The direct expression gives a right-hand rate of 10 km/h. Only future times are in the model.
    ]

    #solution([5.9])[
      The derivative is $M'=-0.1M$, giving $-2$ g/h at 20 g. The equation $e^(-0.1t)=1/4$ gives $t=10 ln 4 approx 13.86$ h.
    ]

    #solution([5.10])[
      For fixed $d>0$ and $t>0$, $v'=-d/t^2$, so $(dif v)/v=-(dif t)/t$. The estimate is $-2%$. The measured speed divided by the true speed is $1/1.02=50/51$. Subtracting one gives a relative error of $-1/51$, about $-1.96%$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[
      The polynomial changes sign from $-2$ to 7 and has positive derivative $3x^2+2$ everywhere. The root exists and is unique. The midpoint signs at 1.5, 1.25 and 1.375 are $+,-,+$. The bracket $[1.25,1.375]$ gives midpoint 1.3125 and error at most 0.0625.
    ]

    #solution([6.2])[
      The function $1/x$ is undefined at zero. There is no continuity across the bracket and no root. In contrast $x^2$ is continuous, vanishes at zero and has positive values on both sides.
    ]

    #solution([6.3])[
      The rule is $N(x)=(x+3/x)/2$. From 2 we obtain $7/4$ then $97/56$. The last residual is $(9409-9408)/3136=1/3136$. Both the positive root and the estimate lie in $[1,2]$, where $2x>=2$. Thus the error is at most $1/6272$.
    ]

    #solution([6.4])[
      Use $N(x)=x+(cos x-x)/(1+sin x)$. From zero the first update is 1 and the second is $p approx 0.750363868$. The residual is approximately $-0.0189231$. Since $abs(f')>=1$ on $[0,1]$, the error is below 0.019.
    ]

    #solution([6.5])[
      For $x!=1$ the correction is $(x-1)/3$. Hence $N(x)-1=2(x-1)/3$. Each non-zero error retains two thirds of its magnitude. This is linear convergence, slower near the root than the quadratic behaviour of Example 6.5.
    ]

    #colbreak()
    #solution([6.6])[
      At 1 the derivative $3x^2-3$ vanishes but $f(1)=-2$, so there is no update. Otherwise, where defined, $N(x)=2x^3/(3x^2-3)$. For $x^2=3/5$ this equals $-x$. Each step swaps the two signs, and neither point is a root.
    ]

    #solution([6.7])[
      Solve $4r=r+3$ to obtain 1. Since $g(x)-1=(x-1)/4$, the signed error from zero is $-4^(-n)$. Now $4^8=65536$ and $4^9=262144$, so nine updates first bring the magnitude below $10^(-5)$.
    ]

    #solution([6.8])[
      The output lies in $[cos 1,1]$ and $abs(g')<=sin 1<1$. From zero, draw vertically to $(0,1)$, horizontally to $(1,1)$ and vertically to $(1,cos 1)$. Repeat the horizontal and vertical moves to obtain the next height. The first three outputs are approximately 1, 0.54030 and 0.85755.
    ]

    #solution([6.9])[
      Since $f(p)=-0.00003836$ and $f'(x)=2x>=2$ on the bracket, the error is at most 0.00001918. Scaling by 1000 multiplies both the residual magnitude and the lower slope bound by 1000. Their ratio is unchanged.
    ]

    #solution([6.10])[
      At $x=0.5$, $f(x)=0.124$ and $f'(x)=0.75$. The proposal is $0.5-0.124/0.75=251/750$, inside $[0.25,0.75]$. It is greater than 0.1, so its residual is positive. Retain $[0,251/750]$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[
      For $x>0$, $(-3x)/x=-3$ and $x/x^2=1/x -> +infinity$. For the third example take $(x cos(1/x))/x$. The numerator tends to zero by the bound $x$, but the ratio takes opposite values at $1/(2pi n)$ and $1/((2n+1)pi)$ as $n$ increases.
    ]

    #solution([7.2])[
      Both functions are continuous and differentiable for positive inputs, with $g'(t)=1/t>0$. The theorem gives
      $ (e^2-1)/(ln e-ln 1)=(2c)/(1/c)=2c^2. $
      Thus $c=sqrt((e^2-1)/2)$. Since $e^2>3$, we have $1<(e^2-1)/2<e^2$, proving $1<c<e$.
    ]

    #solution([7.3])[
      The logarithm requires $x> -1/2$ and the quotient excludes zero. Both parts tend to zero. The derivative $2/(1+2x)$ is positive there. The new quotient $3e^(3x)(1+2x)/2$ tends to $3/2$.
    ]

    #solution([7.4])[
      Both parts vanish and $3x^2!=0$ off zero. The derivative ratio is $(1-cos x)/(3x^2)$. By Activity 7.11 this tends to $(1/3)(1/2)=1/6$.
    ]

    #solution([7.5])[
      Multiply by the conjugate and divide by positive $x$ to obtain
      $ x/(sqrt(4x^2+x)+2x)=1/(sqrt(4+1/x)+2). $
      The limit is $1/4$, giving the asymptote $Y=2x+1/4$ at positive infinity.
    ]

    #colbreak()
    #solution([7.6])[
      Write $(ln x)/x^(-2)$. Both magnitudes diverge, and the derivative ratio $(1/x)/(-2x^(-3))=-x^2/2$ tends to zero. Since the base is positive, $x^(x^2)=e^(x^2 ln x) -> 1$.
    ]

    #solution([7.7])[
      For $x<1/2$ the base is positive. Off zero the logarithm is $3ln(1-2x)/x$. This has form $0/0$ and the derivative ratio $-6/(1-2x)$ tends to $-6$. Exponentiating gives $e^(-6)$.
    ]

    #solution([7.8])[
      From slowest to fastest the order is
      $ (ln x)^4, quad sqrt(x), quad x^2, quad e^(x/2). $
      The first ratio is the fourth power of $(ln x)/x^(1/8)$, tending to zero. The next ratio is $x^(-3/2)$. For the last ratio two differentiations leave $8/e^(x/2) -> 0$.
    ]

    #solution([7.9])[
      Divide through by $x$ to get $(2+(cos x)/x)/(1+1/x) -> 2$ since $abs(cos x)<=1$. The derivative ratio $2-sin x$ oscillates between 1 and 3. Its failure to converge gives no conclusion about the original ratio.
    ]

    #solution([7.10])[
      The numerator and denominator vanish at zero. Use the rule twice near zero, where $1+x>0$. The first ratio still has form $0/0$.
      $ (1/(2sqrt(1+x))-1/2)/(2x) $
      has the same limit as $-1/(8(1+x)^(3/2))$, namely $-1/8$. The first non-zero term is $-x^2/8$.
    ]
  ]
]
