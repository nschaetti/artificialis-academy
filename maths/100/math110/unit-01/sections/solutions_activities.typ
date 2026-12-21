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
