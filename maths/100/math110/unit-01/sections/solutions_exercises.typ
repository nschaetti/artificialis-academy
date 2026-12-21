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
