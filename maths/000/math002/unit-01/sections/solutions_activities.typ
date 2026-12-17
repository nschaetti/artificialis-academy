#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([1.1])[The input is elapsed time $t$ in minutes. The output is volume $V$ in litres. The tap adds $3t$ litres to the original 4, so $V=4+3t$. The four volumes are 4, 7, 10 and 19 litres.]
    ]

    #block(breakable: false)[
      #solution([1.2])[In order the charges in francs are 6, 12, 18, 18, 24 and 24. Consider a hire lasting 2 minutes. Both 1 minute and 2 minutes cost CHF 6, so the claim fails.]
    ]

    #block(breakable: false)[
      #solution([1.3])[B has two outputs and C has none. Move the start of the arrow ending at 5 from B to C. Now A and B both give 2 and C gives 5. Each input has exactly one arrow.]
    ]

    #block(breakable: false)[
      #solution([1.4])[The first rule gives lake $arrow.r$ l, boat $arrow.r$ b and oar $arrow.r$ o. Each word has one first letter. The second rule permits, for instance, both l and a for lake, so it fails uniqueness.]
    ]

    #block(breakable: false)[
      #solution([1.5])[We have $g(-3)=2(9)+1=19$ and $g(2+1)=g(3)=19$. But $g(2)+1=9+1=10$. In the first instruction we add one to the input. In the second we add one to the output.]
    ]

    #block(breakable: false)[
      #solution([1.6])[The value $h(3)$ is 10. Solving $x^2=9$ gives $x=3$ or $x=-3$. Each of these inputs gives just one output, 10.]
    ]

    #block(breakable: false)[
      #solution([1.7])[The rule is $V_a(t)=a+3t$. After two minutes the tank has gained 6 litres. The two volumes are 10 and 13 litres. Solving $a+6=20$ gives $a=14$ litres.]
    ]

    #block(breakable: false)[
      #solution([1.8])[In order the outputs are 4, 1, 0, 1 and 4. The range is ${0,1,4}$ and the unused targets are 2, 3 and 5. The proposed codomain omits 4, which both $-2$ and 2 require.]
    ]

    #block(breakable: false)[
      #solution([1.9])[Solving $2t+1=0$ gives $t=-1/2$. This would give $5/0$. Every other real input is allowed, including 0 since $p(0)=5$.]
    ]

    #block(breakable: false)[
      #solution([1.10])[We need $x>=-2$ and $x!=1$. The values are $w(-2)=0$ and $w(0)=-sqrt(2)$. At 1 the denominator vanishes. Draw a ray to the right from a filled point at $-2$, with an open circle at 1.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The domain is ${1,2,3,4,5}$ and the range is ${1,4,9,16,25}$. The length $sqrt(12)$ lies between 3 and 4, so the original rule allows it. The whole-centimetre rule excludes it.]
    ]

    #block(breakable: false)[
      #solution([1.12])[The new rule is $Q(n)=5+3n$ for $n=0,1,2,3,4$. The prices are 5, 8, 11, 14 and 17 francs. Extend the price scale to 17. Each point moves up by CHF 3 at the same input because $Q(n)-P(n)=3$.]
    ]

    #block(breakable: false)[
      #solution([1.13])[One graph rises steadily through 20 degrees at 1 pm. A second rises to 21 by 1 pm and then more slowly to 22. Join each set of readings with straight segments. A constant rate of warming over the two hours gives a rise of 2 degrees per hour.]
    ]

    #block(breakable: false)[
      #solution([2.1])[We read $C=(-3,-2)$ and $D=(2,-1)$. From $(3,2)$ to $(2,3)$ the horizontal coordinate falls by one and the vertical coordinate rises by one. Move 100 m west and 100 m north.]
    ]

    #block(breakable: false)[
      #solution([2.2])[P lies in IV and Q in II. R lies on the vertical axis and shares P’s height $-3$. S lies on the horizontal axis and shares P’s first coordinate 1.]
    ]

    #block(breakable: false)[
      #solution([2.3])[Pair each horizontal coordinate with the other height to get $(-4,3)$ and $(2,-2)$. The width is $2-(-4)=6$ and the height is $3-(-2)=5$. The area is 30 square units.]
    ]

    #block(breakable: false)[
      #solution([2.4])[Plot $(1,20)$ and $(7,45)$. The second point lies halfway between the 40 and 50 lines. A rise of 15 litres spans $15/10=1.5$ divisions. The volume falls from 50 to 40 litres, a decrease of 10 litres in two minutes.]
    ]

    #block(breakable: false)[
      #solution([2.5])[One path stays at 50 litres. Another falls to 45 litres at minute 5 and returns to 50 by minute 6. With a sealed tank and no flow, choose the horizontal segment at 50 litres.]
    ]

    #block(breakable: false)[
      #solution([2.6])[The filled point gives CHF 12 at 60 minutes. At 60.1 the charge is CHF 18. The third step covers $60<t<=90$. Bicycle counts admit only whole numbers, so the intermediate inputs are absent.]
    ]

    #block(breakable: false)[
      #solution([2.7])[The lowest point gives $f(0)=1$. Height 2 occurs at $-1$ and 1. Height 0 is below the curve. Although $4^2+1=17$, the domain ends at 3, so $(4,17)$ is excluded.]
    ]

    #block(breakable: false)[
      #solution([2.8])[Only the filled point counts. Two filled points would give two prices. Two hollow points would leave the allowed time without a price. Both changes would violate the definition.]
    ]

    #block(breakable: false)[
      #solution([2.9])[Each listed input has the unique output 2. On the interval, the line $x=0$ misses the graph, as do all vertical lines strictly between the two dots. The assignment is incomplete.]
    ]

    #block(breakable: false)[
      #solution([2.10])[The graph lies above the axis for $1<t<4$ and $6<t<10$. It lies below for $0<=t<1$ and $4<t<6$. The second period is after 4 pm and before 6 pm. At both endpoints the water is level with the mark.]
    ]

    #block(breakable: false)[
      #solution([2.11])[It increases from 0 to 2 and 5 to 8, decreases from 3 to 5 and 8 to 10, and stays constant from 2 to 3. At hour 9 it is positive and falling. Adjacent stretches can share an endpoint.]
    ]

    #block(breakable: false)[
      #solution([2.12])[The maximum on this shorter domain is 2 cm throughout $2<=t<=3$. The minimum is $-2$ cm at hour 5 alone. The window omits both the higher peak at hour 8 and the equal low reading at noon.]
    ]

    #block(breakable: false)[
      #solution([2.13])[At 1 hour A costs CHF 8 and B costs CHF 6. At 3 hours A costs CHF 12 and B costs CHF 14. B is cheaper before hour 2 and A afterwards. Zero lies outside the booking domain, so $(0,6)$ is excluded.]
    ]

    #block(breakable: false)[
      #solution([2.14])[At height 12 the solid line gives 3 hours and the dashed line gives 2.5 hours. Both prices fit the budget when $0.5<=t<=2.5$. The shorter upper limit is decisive.]
    ]

    #block(breakable: false)[
      #solution([2.15])[The crossings are near $-2.2$ and 2.2. The heights at 2.2 and 2.3 are 5.84 and 6.29, bracketing 6. The curve lies below 6 between the crossings. Solving $x^2=5$ gives the exact interval $-sqrt(5)<x<sqrt(5)$.]
    ]
  ]
]
