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
