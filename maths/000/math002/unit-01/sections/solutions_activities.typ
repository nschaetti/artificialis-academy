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
  ]
]
