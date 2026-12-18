#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[The pairs are $(3,6),(4,5),(5,4),(6,3)$. The first value must lie between 3 and 6 and fixes the second. Sorting leaves $(3,6)$ and $(4,5)$.]
    ]

    #block(breakable: false)[
      #solution([1.2])[With red larger we have $(3,1),(4,2),(5,3),(6,4)$. Exchanging coordinates gives four more with blue larger. The groups cannot overlap. There are eight outcomes.]
    ]

    #block(breakable: false)[
      #solution([1.3])[The low totals contribute $1+2+3=6$. Totals 10, 11 and 12 contribute $3+2+1=6$. No total satisfies both conditions, so the count is 12.]
    ]

    #block(breakable: false)[
      #solution([1.4])[There are $3+2=5$ first branches since exactly one food item is chosen. Each has four drink branches. The total is $5 times 4=20$.]
    ]

    #block(breakable: false)[
      #solution([1.5])[There are six captains to choose from. Removing the chosen person always leaves five possible deputies. Each appointment fixes both roles, giving $6 times 5=30$.]
    ]

    #block(breakable: false)[
      #solution([1.6])[There are $3 times 2^3=24$. With A at both ends, the middle two symbols must both differ from A and from each other. Only ABCA and ACBA work.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[Ending in 0 gives $4 times 3=12$. Ending in 2 or 4 gives $2 times 3 times 3=18$, since the first digit cannot be zero or the chosen ending. There are 30 numbers.]
    ]

    #block(breakable: false)[
      #solution([1.8])[The two formats have different lengths. The first gives $4^2=16$ and the second $4 times 10^2=400$. The disjoint total is 416.]
    ]

    #block(breakable: false)[
      #solution([1.9])[There are $40-7=33$ who attended at least one. Thus $23+19-33=9$ attended both.]
    ]

    #block(breakable: false)[
      #solution([1.10])[There are 15, 10 and 6 multiples respectively. Multiples of 6, 10 and 15 contribute 5, 3 and 2 overlaps. Only 30 belongs to all three. The total is $31-10+1=22$.]
    ]

    #block(breakable: false)[
      #solution([1.11])[Of $6^3=216$ outcomes, $5^3=125$ have no 6. This leaves 91. For exactly one, choose its position in three ways and the other two values in five ways each, giving 75.]
    ]

    #block(breakable: false)[
      #solution([1.12])[Start with $10^4$. Subtract $9^4$ twice. Strings using neither 0 nor 1 were removed twice, so restore $8^4$. This gives $10000-13122+4096=974$.]
    ]
  ]
]
