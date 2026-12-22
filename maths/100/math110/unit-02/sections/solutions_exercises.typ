#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      The initial value is 5. The second value is $5+4h+h^2$, giving a slope of $4+h$ for $h != 0$. The four slopes are 3, 3.9, 4.1 and 5. The limiting slope is 4 since the error is $abs(h)$.
    ]

    #solution([1.2])[
      The quotient $(h^3-2h)/h=h^2-2$ tends to $-2$. The tangent is $y=-2x$. Subtracting its height from the height of the curve gives $x^3$. This is negative on the left and positive on the right, so the curve crosses its tangent.
    ]

    #solution([1.3])[
      We have $f(-1)=14$ and
      $ f(-1+h)=14-10h+3h^2. $
      The quotient is $-10+3h$, so $f'(-1)=-10$. The line through $(-1,14)$ is $y-14=-10(x+1)$, or $y=-10x+4$.
    ]

    #solution([1.4])[
      The starting value is $1/2$. Exclude $h=-2$ because the second input would be $-1$, and $h=0$ because the increment must be non-zero. Then
      $ (1/(2+h)-1/2)/h
         =(-h)/(2(2+h)h)
         =-1/(2(2+h)). $
      The derivative is $-1/4$.
    ]

    #colbreak()
    #solution([1.5])[
      For $x>=0$ with $x != 9$, rationalise to get
      $ (sqrt(x)-3)/(x-9)=1/(sqrt(x)+3). $
      As $x -> 9$ this tends to $1/6$. Setting $x=9+h$ gives
      $ (sqrt(9+h)-3)/h=1/(sqrt(9+h)+3) $
      for $h>=-9$, $h != 0$. The limit at zero is again $1/6$.
    ]

    #solution([1.6])[
      Both heights are 17 m. The net displacement is zero, so the average velocity is 0 m/s. Since $z(1+h)=17-2h+h^2$, the quotient is $-2+h$ and $z'(1)=-2$ m/s. The lift descends to 16 m at two seconds and then rises to its earlier height.
    ]

    #solution([1.7])[
      Example 1.5 gives slope 12. The lines are
      $ y-8 &=12(x-2), \
        y-8 &=-1/12 (x-2). $
      For intersections with the tangent, set $x^3=12x-16$. Factoring gives $(x-2)^2(x+4)=0$. The other intersection is $(-4,-64)$.
    ]

    #solution([1.8])[
      The first quotient is $abs(h)/h$, with left and right limits $-1$ and 1. There is no unique tangent or normal. The second quotient is $h^2/h=h$, with limit zero. The tangent is $y=2$ and the normal is $x=1$. A minimum alone does not ensure a horizontal tangent.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[
      Draw horizontal segments at heights $4/2=2$ on $(-2,0)$, 0 on $(0,1)$ and $-4/2=-2$ on $(1,3)$. Leave the points at 0 and 1 open since adjacent slopes disagree. The inward slopes at the endpoints are 2 and $-2$.
    ]

    #solution([2.2])[
      For $h != 0$, subtracting $f(x)+c$ from $f(x+h)+c$ cancels both constants. The resulting quotient is identical to that of $f$. Thus both limits agree wherever the derivative exists.
    ]

    #solution([2.3])[
      Expansion gives
      $ p(x+h)-p(x)=4x h+2h^2-3h. $
      Divide by $h$ to get $4x+2h-3$. The limit is $4x-3$. The slope vanishes at $x=3/4$. Substitution into the original function gives the point $(3/4,23/8)$.
    ]

    #solution([2.4])[
      Set $u=x+h$. After cancelling $u-x=h$ the quotient is
      $ u^4+u^3 x+u^2 x^2+u x^3+x^4. $
      Each term tends to $x^4$. Thus $f'(x)=5x^4$ and $f'(-1)=5$.
    ]

    #solution([2.5])[
      Fix $x != 3$. Require $h != 0$ and $h != 3-x$. Combining the fractions gives a quotient of
      $ (-h)/(h(x+h-3)(x-3)). $
      The limit is $-1/(x-3)^2$ on $RR without \{3\}$.
    ]

    #colbreak()
    #solution([2.6])[
      For $x> -1/2$, rationalising gives
      $ (2h)/(h(sqrt(2x+2h+1)+sqrt(2x+1))). $
      The limit is $1/sqrt(2x+1)$. The original domain includes $-1/2$, where the right quotient is $sqrt(2h)/h=sqrt(2)/sqrt(h)$. It grows without bound. The derivative domain is $(-1/2,+infinity)$.
    ]

    #solution([2.7])[
      The quotient is $(8t h+4h^2-8h)/h$. Its limit gives
      $ s'(t)=(dif s)/(dif t)=dot(s)(t)=8t-8. $
      At two seconds the velocity is 8 m/s.
    ]

    #solution([2.8])[
      Since $abs(f(x))<=abs(x)$, the limit is $0=f(0)$. The quotient is $cos(1/h)$. For positive integers $n$, choose $h=1/(2n pi)$ and $h=1/((2n+1)pi)$. The slopes are respectively 1 and $-1$ for arbitrarily small increments. No derivative exists at zero.
    ]

    #solution([2.9])[
      The left branch is $2-x$ and the right branch is $x-2$. At 0 the inward slope is $-1$ and at 5 it is 1. At 2 the left derivative is $-1$ and the right derivative is 1, so there is a corner.
    ]

    #solution([2.10])[
      The value at $-1$ is 2, requiring $-a+b=2$. The left quotient is $(-2h+h^2)/h=-2+h$. With continuity imposed, the right quotient is $a h/h=a$. Thus $a=-2$ and $b=0$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[
      For all real $x$, $P'(x)=20x^4-6x+2$. The point is $(1,-4)$ and the slope is 16. The tangent is $y+4=16(x-1)$.
    ]

    #solution([3.2])[
      The product rule gives $2x(3x-1)+3(x^2+2)=9x^2-2x+6$. Expanding first gives $3x^3-x^2+6x-2$, with the same derivative for all real inputs.
    ]

    #solution([3.3])[
      The rates contribute $0.4(5)=2$ and $8(-0.3)=-2.4$ square metres per second. The area is decreasing at 0.4 square metres per second. The calculation applies at the specified instant.
    ]

    #solution([3.4])[
      The polynomial is differentiable everywhere. At 2, both terms that retain $x-2$ vanish. The remaining term gives $1(2+1)(2^2+4)=24$.
    ]

    #solution([3.5])[
      Exclude 0 and 3. The reciprocal rule gives
      $ -(2x-3)/(x^2-3x)^2. $
      The numerator vanishes at $3/2$, where the denominator is non-zero. This is the only horizontal tangent.
    ]

    #colbreak()
    #solution([3.6])[
      For $x != 1$ the quotient rule yields
      $ (4x(x-1)-(2x^2+3))/(x-1)^2
        = (2x^2-4x-3)/(x-1)^2. $
      Division gives $2x+2+5/(x-1)$, whose derivative is $2-5/(x-1)^2$. Putting it over the common denominator confirms the result.
    ]

    #solution([3.7])[
      The quotient equals $x+3$ for $x != 3$, so $H'(x)=1$ on that domain. Since $H(3)$ is undefined, $H'(3)$ does not exist. Assigning the value 6 gives an extension with derivative 1 everywhere, including at 3.
    ]

    #solution([3.8])[
      The reciprocal terms exclude zero and the square root requires $x>=0$. For $x>0$ the derivative is
      $ -6/x^4+5/x^2+1/(2sqrt(x)). $
      At 1 the value is $-6+5+1/2=-1/2$.
    ]

    #solution([3.9])[
      At $-8$, the value is $(-2)^5=-32$ and the slope is $5/3 (-8)^(2/3)=20/3$. The tangent is $y+32=20/3 (x+8)$. At zero the quotient $h^(5/3)/h=h^(2/3)$ tends to zero. The derivative exists throughout the real line.
    ]

    #solution([3.10])[
      For $x != 0$ the product equals $x$, so its derivative is 1. Multiplying the derivatives gives $2x(-1/x^2)=-2/x$. This equals 1 at $-2$ but gives $-2$ at 1. A rule must hold at every allowed input.
    ]
  ]
]
