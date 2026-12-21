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
