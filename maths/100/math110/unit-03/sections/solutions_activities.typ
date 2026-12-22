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
