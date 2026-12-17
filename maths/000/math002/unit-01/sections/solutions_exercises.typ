#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([1.1])[The intervals in minutes are $0<t<=30$, $30<t<=60$, $60<t<=90$ and $90<t<=120$. They give CHF 6, 12, 18 and 24 in order. CHF 18 requires more than 60 and at most 90 minutes. Every price is a multiple of 6, ruling out 15. A CHF 12 ticket places the time in the second interval. Both 31 and 60 minutes fit.]
    ]

    #block(breakable: false)[
      #solution([1.2])[Both $-1$ and 1 point to both $-1$ and 1. Zero points only to zero. The first relation fails uniqueness. With $y>=0$, the outputs in input order are 1, 0, 1. This gives a function with range ${0,1}$. Reversing gives two arrows leaving 1, so the reverse fails uniqueness.]
    ]

    #block(breakable: false)[
      #solution([1.3])[Substitution gives $3(4)+4=16$ and $0$. Expanding gives $3(t+1)^2-2(t+1)=3t^2+4t+1$. The other expression is $3t^2-2t+1$. They differ by $6t$, so agree only at zero. Finally $4k+4=24$ gives $k=5$.]
    ]

    #block(breakable: false)[
      #solution([1.4])[For $a$ we need $5-2x>=0$, so $x<=5/2$. The endpoint gives zero. For $b$ the root must be positive, so $x<5/2$. For $c$ use $x<=5/2$ and remove $-1$ because of division by zero. For $d$ all real inputs except $-1$ work. Cancelling gives $x-1$ only on that domain.]
    ]

    #block(breakable: false)[
      #solution([1.5])[Since twice the sum of the sides is 20, the length is $10-w$ and the area is $w(10-w)$. Both lengths are positive for $0<w<10$. For widths 1 through 9 the areas in square centimetres are 9, 16, 21, 24, 25, 24, 21, 16, 9. The range is ${9,16,21,24,25}$. Area 16 allows widths 2 and 8, so it fails to determine width.]
    ]

    #block(breakable: false)[
      #solution([1.6])[One rule charges CHF 3 per extra bag on top of CHF 4. Another caps the total at CHF 10. Plot $(0,4)$, $(1,7)$ and $(2,10)$ for both. Add $(3,13)$ for the first and $(3,10)$ for the second. A fixed increment of CHF 3 through the third bag justifies 13. Both can use ${4,7,10,13}$ as codomain. The first reaches all four values and the second reaches only 4, 7 and 10.]
    ]

    #block(breakable: false)[
      #solution([2.1])[The route goes from II to I across $(0,2)$, then from I to IV across $(2,0)$. The fourth corner is $D=(-3,-1)$ in III. The sides measure 5 and 3 units. The perimeter is $2(5+3)=16$ units, or 800 metres.]
    ]

    #block(breakable: false)[
      #solution([2.2])[Plot $(0,80)$, $(4,68)$, $(8,60)$ and $(12,56)$ with time in minutes across and temperature in degrees Celsius up. You can start the labelled vertical scale at 52. Halfway between 68 and 60 is 64 degrees. A second path connects the readings via $(6,62)$, giving a steeper fall from 4 to 6 and a gentler fall from 6 to 8.]
    ]

    #block(breakable: false)[
      #solution([2.3])[The line $x=1$ misses the plot and $x=2$ meets two points. Move $(2,3)$ to $(1,3)$ to obtain $f(1)=3$, or move $(2,-1)$ to $(1,-1)$ to obtain $f(1)=-1$. In each case all four inputs have one height.]
    ]

    #block(breakable: false)[
      #solution([2.4])[Horizontal intercepts are $(-4,0)$, $(0,0)$ and $(4,0)$. The origin is also the vertical intercept. Positive values occur for $-4<x<0$ and $4<x<=5$. The graph rises from $-4$ to $-2$ and 3 to 5, falls from $-2$ to 2 and is level from 2 to 3. The maximum is 4 at $-2$, the minimum $-2$ throughout $2<=x<=3$. Height 2 occurs at $-3,-1,5$.]
    ]

    #block(breakable: false)[
      #solution([2.5])[Join $(0,1)$ to $(6,13)$ and $(0,10)$ to $(6,4)$. The crossing is $(3,7)$ since $2(3)+1=10-3=7$. The first graph is lower for $0<=x<3$, and at least as high for $3<=x<=6$. The smaller window shows only the first ordering and hides the crossing.]
    ]

    #block(breakable: false)[
      #solution([2.6])[The intersections are near $(-2.3,5.3)$ and $(1.3,1.7)$. Subtract the line height from the curve height to get $x^2+x-3$. At 1.3 and 1.4 this gives $-0.01$ and 0.36. At $-2.4$ and $-2.3$ it gives 0.36 and $-0.01$. The curve lies below the line between the roots, as a check at zero confirms. The exact interval is $(-1-sqrt(13))/2 < x < (-1+sqrt(13))/2$.]
    ]

    #block(breakable: false)[
      #solution([2.7])[The solid line reaches 400 m at minutes 6 and 10. It lies above the dashed line for $6<t<10$, a duration of 4 minutes. The boats could lie in opposite directions from the jetty. Equal distances leave their positions undetermined.]
    ]

    #block(breakable: false)[
      #solution([2.8])[The first distance is constant at 300 m from minute 3 to minute 5. The second is 400 m throughout. The second boat could follow an arc of a circle centred on the jetty. Recording its direction from the jetty throughout the trip as well as its distance would determine its position over time.]
    ]
  ]
]
