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
  ]
]
