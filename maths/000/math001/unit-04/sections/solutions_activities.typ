#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities]
  #set par(leading: 0.39em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([1.1])[A charges $4+2(4)=12$ francs and B charges $1+3(4)=13$ francs. A is now cheaper by one franc.]
    ]

    #block(breakable: false)[
      #solution([1.2])[For three, four and five tokens the price pairs are $(9,8)$, $(10,10)$ and $(11,12)$. Four tokens give the common price CHF 10.]
    ]

    #block(breakable: false)[
      #solution([1.3])[The left side is $21$. The right side gives $21$ at three and $27$ at four. Only three works among these candidates. Equal values agree in either order.]
    ]

    #block(breakable: false)[
      #solution([1.4])[The values are $2,0,0,2,6$. The first and fourth inputs work, so $S={-2,1}$.]
    ]

    #block(breakable: false)[
      #solution([1.5])[The centre is $-1$. Moving three units gives $-4$ and $2$, so $S={-4,2}$. The temperature restriction leaves ${-4}$.]
    ]

    #block(breakable: false)[
      #solution([1.6])[A distance of zero from the origin gives ${0}$. A negative distance is impossible, so the second set is $emptyset$.]
    ]

    #block(breakable: false)[
      #solution([1.7])[The left simplifies to $2t$ for every input. The solution sets are ${1,2,3}$ and $ZZ$. Only the domain changes.]
    ]

    #block(breakable: false)[
      #solution([1.8])[Remove two grams from each pan. Three identical bags balance twelve grams. Each weighs four grams, and $3(4)+2=14$.]
    ]

    #block(breakable: false)[
      #solution([1.9])[From $b-12=-5$ add twelve to obtain $b=7$. Subtracting twelve reverses the step, so this is the only solution.]
    ]

    #block(breakable: false)[
      #solution([1.10])[Subtract $2k$ to get $9=5+k$. Subtract five to obtain $k=4$. Both sides of the original equal seventeen.]
    ]

    #block(breakable: false)[
      #solution([1.11])[Multiply by $-5$ to get $v=-15$. Multiply by $-3/2$ to get $w=-12$. Then $(-15)/(-5)=3$ and $(-2/3)(-12)=8$.]
    ]

    #block(breakable: false)[
      #solution([1.12])[Divide by four in one direction and multiply by four in the other. Both equations have solution set ${2}$.]
    ]

    #block(breakable: false)[
      #solution([1.13])[We obtain $x(x+1)=2(x+1)$. At $-1$ the multiplier vanishes, giving $0=0$ even though $-1 != 2$.]
    ]

    #block(breakable: false)[
      #solution([1.14])[The candidates are $3$ and $-5$. Their left sides in the original are four and $-4$. Only three works. Requiring $x+1>=0$ makes squaring reversible here.]
    ]

    #block(breakable: false)[
      #solution([1.15])[At two both sides are zero. Otherwise division gives $u+1=4$, so $u=3$. At three both sides equal four. Thus $S={2,3}$.]
    ]

    #block(breakable: false)[
      #solution([1.16])[For $t != 3$ the fraction equals $t+3$. The first candidate is three, so the first set is empty. The second gives $t=-1$, with $(1-9)/(-1-3)=2$. Its set is ${-1}$.]
    ]

    #block(breakable: false)[
      #solution([1.17])[The left side is $3t-1$. The respective sets are $RR$ (identity), $emptyset$ (contradiction) and ${5}$ (conditional). At five both sides of the last equation give fourteen.]
    ]

    #block(breakable: false)[
      #solution([1.18])[Both exclude $-2$. The fraction equals $a-2$ throughout that domain. The first equality is an identity there. The second would require $-2=-1$, so it is a contradiction.]
    ]

    #block(breakable: false)[
      #solution([1.19])[For example, take ${-2,2}$, ${0,1}$ and $RR$. Both members of the first set work, neither member of the second works, and only $-2$ and $2$ work in the third.]
    ]
  ]
]
