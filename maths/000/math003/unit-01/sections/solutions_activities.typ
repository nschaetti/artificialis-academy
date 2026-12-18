#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[The size and colour of the symbol have changed. The mathematical point is unchanged. Swapping the coordinates moves the point two units right and two units down, so it changes the object represented.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The expressions differ in form. Expansion proves that the two functions agree for every real input, and their domains and target sets agree. After the restriction they are different functions. For instance, $g(-1)=4$ but the restricted $h$ has no value at $-1$.]
    ]

    #block(breakable: false)[
      #solution([1.3])[The set is $W=\{"L","E","V"\}$. The letters L and V belong. A does not occur. Although E and L are both members, the two-letter string EL is not a letter and is not a member.]
    ]

    #block(breakable: false)[
      #solution([1.4])[One rule selects books rated at least four out of five by Ada by a specified date, excluding unrated books. Another selects books acquired in 2025. A reproducible selection needs the same library catalogue at an agreed time, plus Ada's rating records or the acquisition dates. Other precise criteria are possible.]
    ]

    #block(breakable: false)[
      #solution([1.5])[The members are all integers whose square is less than 10. Mark exactly $-3,-2,-1,0,1,2,3$. Their squares are at most 9. Any integer with absolute value at least 4 has square at least 16. No integer squares to 10, so the non-strict inequality gives the same set.]
    ]

    #block(breakable: false)[
      #solution([1.6])[Enclose $d$ and $f$. Outside are $\{a,b,c,e\}$, the labels of cards with positive values in this collection. Moving the diagram preserves membership. A card worth zero would lie outside the negative oval too, so the positive description depends on which cards are present.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[The integer inputs give squares $9,4,1,0,1,4,9$. Thus $B=\{0,1,4,9\}$. Zero belongs to $B$ alone. One repair is to use $1<=n<=3$. Another is to exclude zero from the original inputs.]
    ]

    #block(breakable: false)[
      #solution([1.8])[The points $(2,5)$ and $(5,2)$ lie on opposite sides of the line $y=x$, at reflected positions. The pair $(2,2)$ has two coordinates, but the set of its entries is $\{2\}$, of cardinality 1.]
    ]

    #block(breakable: false)[
      #solution([1.9])[The elements are the number 1, the singleton $\{1\}$ and the set $\{1,2\}$. Hence $1 in F$ and $\{1\} in F$. Neither 2 nor $\{2\}$ is an element of $F$. The number 2 occurs inside one of its members.]
    ]

    #block(breakable: false)[
      #solution([1.10])[Zero belongs to all four. The values $-1/2$ and $0.125=1/8$ belong to $QQ$ and $RR$ only. Of the four, only $RR$ contains $pi$. A nonempty finite list of negative integers has a smallest member. Subtracting 1 gives a smaller negative integer missing from the list, so the set is infinite.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The interval $[2,5)$ is $\{x in RR "|" 2<=x<5\}$. Its integer members are 2, 3 and 4. With no upper bound use $[2,infinity)$. Infinity describes the absence of a bound and is never an endpoint we include.]
    ]
  ]
]
