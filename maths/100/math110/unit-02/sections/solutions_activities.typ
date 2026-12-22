#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      At $h=-0.5$ the second point is $(0.5,0.25)$. The slope is $(-0.75)/(-0.5)=1.5$. At $h=-0.1$ the point is $(0.9,0.81)$ and the slope is $(-0.19)/(-0.1)=1.9$. Both changes are negative, so their ratio is positive.
    ]

    #solution([1.2])[
      The slope is $(h^3-h^2)/h=h^2-h$ for $h != 0$. Its limit is zero, so the tangent is $y=0$. Factoring $x^3-x^2=x^2(x-1)$ shows that the tangent meets the curve again at $(1,0)$.
    ]

    #solution([1.3])[
      The initial value is $g(-1)=3$. Expanding gives
      $ g(-1+h)=5-2(-1+h)^2
        =3+4h-2h^2. $
      The quotient is $(4h-2h^2)/h=4-2h$ for non-zero $h$. At $h=0.5$ it gives 3. Directly, $g(-0.5)=4.5$, so the slope is $(4.5-3)/0.5=3$.
    ]

    #solution([1.4])[
      The new input must satisfy $4+h>=0$, and we exclude zero increments. Thus $h in [-4,0) union (0,+infinity)$. Multiplication by the conjugate gives
      $ (sqrt(4+h)-2)/h
        =h/(h(sqrt(4+h)+2))
        =1/(sqrt(4+h)+2). $
      The limit is $1/4$.
    ]

    #colbreak()
    #solution([1.5])[
      Expanding gives
      $ (2+h)^3=8+12h+6h^2+h^3. $
      Subtract 8 and divide by $h != 0$. The quotient is $12+6h+h^2$, which approaches 12. This agrees with the moving-input calculation.
    ]

    #solution([1.6])[
      Since $s(t)=(t-3)^2$, we have $s(3)=0$ m and $s(3+h)=h^2$. The quotient is $h$, with limit 0 m/s. Both $s(2.9)$ and $s(3.1)$ equal 0.01 m. The trolley reaches the origin and reverses direction. It does not stay there for any positive interval.
    ]

    #solution([1.7])[
      The point is $(2,1/2)$ and the slope is $-1/4$. The equations are
      $ y-1/2 &= -1/4 (x-2), \
        y-1/2 &= 4(x-2). $
      Substituting 2 for $x$ gives $y=1/2$ in both lines. The slopes multiply to $-1$.
    ]

    #solution([1.8])[
      The first formula becomes $y=(x-2)^3+1$. At $(2,1)$ the derivative is zero, the tangent is $y=1$ and the normal is $x=2$.

      The second becomes $y=root(3,x-2)+1$. Its tangent is $x=2$ and its normal is $y=1$. There is no finite derivative. Translation changes the position of each graph while preserving the secant directions.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[
      The heights are $3,0,-1,0,3$. The slopes are $-4,-2,0,2,4$. The first graph is a parabola with vertex $(0,-1)$. The second is a straight line through the origin. The slope of the parabola vanishes at $x=0$.
    ]

    #solution([2.2])[
      One possible graph is the falling line $y=4-2x$. It is positive before 2, zero at 2 and negative afterwards. Raising both endpoints of any secant by 5 leaves its slope unchanged, so the derivative graph stays fixed.
    ]

    #solution([2.3])[
      The volume change is $-3h$. Dividing by $h != 0$ gives $-3$ litres per minute, also the limit. The tank loses three litres each minute. Changing the initial volume leaves this rate unchanged.
    ]

    #solution([2.4])[
      The change is $6x h+3h^2-12h$. Divide by $h$ and take the limit to obtain $6x-12$. This vanishes at 2. Since $q(2)=-4$, the tangent is $y=-4$.
    ]

    #solution([2.5])[
      The quotient becomes
      $ (x+h)^3+(x+h)^2 x+(x+h)x^2+x^3. $
      Each term tends to $x^3$, so $f'(x)=4x^3$. At $-2$ the slope is $-32$. The curve falls as the input moves towards zero from the left.
    ]

    #solution([2.6])[
      The slopes are 1 and $1/4$ respectively. At zero, $sqrt(h)/h=1/sqrt(h)$ for $h>0$. This grows without bound as $h -> 0^+$, giving a vertical direction.
    ]

    #colbreak()
    #solution([2.7])[
      We have $s'(t)=(dif s)/(dif t)=dot(s)(t)=2t-6$. At two seconds the position is $s(2)=1$ m. The velocity is $dot(s)(2)=-2$ m/s, directed towards decreasing position.
    ]

    #solution([2.8])[
      For $x != 2$ the rule is $x+2$. Continuity requires $k=4$. With this choice the quotient at 2 is $(4+h-4)/h=1$ for $h != 0$, so the derivative exists and equals 1.
    ]

    #solution([2.9])[
      Reflection across the horizontal axis changes the quotient to $-1/root(3,h)$. The left limit is $+infinity$ and the right limit is $-infinity$. The two branches form a cusp with a maximum at zero.
    ]

    #solution([2.10])[
      The quotient is $3+h cos(1/h)$. Its distance from 3 is at most $abs(h)$, so $H'(0)=3$. The tangent through the origin is $y=3x$.
    ]

    #solution([2.11])[
      At 0 the quotient becomes $-1/(sqrt(4-h)+2)$ after rationalisation, giving $-1/4$. At 4, $sqrt(-h)/h=-1/sqrt(-h)$ for $h<0$. The limit is $-infinity$, so no finite left derivative exists.
    ]

    #solution([2.12])[
      The value is $-2$, so $2a+b=-2$. On the right the quotient is $(h+h^2)/h=1+h$. On the left it is $(2a+b+2+a h)/h=a$. The common limit requires $a=1$, hence $b=-4$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[
      The midpoint velocity is $(2t+3)/2$, giving 3.5 m/s at two seconds. Equal velocities require $2t=3$, so $t=1.5$ s. The positions are 2.25 m and 8.5 m, still 6.25 m apart.
    ]

    #solution([3.2])[
      We obtain $R'(x)=-2+10x-4x^3$. Since $R(-1)=9$ and $R'(-1)=-8$, the tangent is $y-9=-8(x+1)$. Increasing the constant by 27 moves the tangent upwards by 27 without changing its slope.
    ]

    #solution([3.3])[
      The strips now have areas $3(0.1)=0.3$ and $5(0.05)=0.25$ square centimetres. The corner contributes $0.1(0.05)=0.005$. The total increase is 0.555 square centimetres. Each strip halves and the corner falls to one quarter.
    ]

    #solution([3.4])[
      Write $0=0.3(4)+6v'$. Hence $v'=-0.2$ cm/s. The height must decrease. This only fixes the rate at one instant. For example, maintaining these side rates for one second gives area $6.3(3.8)=23.94$ square centimetres, below 24.
    ]

    #solution([3.5])[
      Each term differentiates just one factor. At least one copy of $x-1$ remains in every term. Thus $G'(1)=0$. Since $G(1)=0$, the tangent is $y=0$.
    ]

    #colbreak()
    #solution([3.6])[
      For $x != 0$ the derivative is $-4x^3/x^8=-4x^(-5)$. For the other function the derivative is $-4x^3/(x^4+1)^2$. This formula is valid for all real inputs since $x^4+1>=1$.
    ]

    #solution([3.7])[
      The derivative is
      $ (3(x+2)-(3x-1))/(x+2)^2
        =7/(x+2)^2. $
      It is positive for every $x != -2$. Differentiating $3-7/(x+2)$ gives the same result by the reciprocal rule.
    ]

    #solution([3.8])[
      The simplified rule is $x^2-4$, with derivative $2x$ for $x != 0$. Setting the value at zero to $-4$ gives a polynomial extension whose derivative at zero is 0.
    ]

    #solution([3.9])[
      The expression is $x^2-2x^(-1)+x^(-3)$, so its derivative is $2x+2x^(-2)-3x^(-4)$. The quotient rule gives
      $ ((5x^4-4x)x^3-3x^2(x^5-2x^2+1))/x^6
        \ = (2x^7+2x^3-3x^2)/x^6, $
      which gives the same result for $x != 0$.
    ]

    #solution([3.10])[
      For $x>0$ the derivatives are $5/3 x^(2/3)$, $-1/2 x^(-3/2)$ and $5/2 x^(3/2)$ respectively. Only the first extends to negative inputs, with the same rule, and has two-sided derivative 0 at zero. The second is undefined at zero. The third has right derivative 0 there.
    ]
  ]
]
