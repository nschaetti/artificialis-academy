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
