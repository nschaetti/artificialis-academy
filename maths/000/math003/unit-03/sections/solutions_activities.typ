#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[The list is $(2,6),(3,5),(4,4),(5,3),(6,2)$. A red 1 would require a blue 7. Exchanging the two equal coordinates leaves $(4,4)$ unchanged. There are five outcomes.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The first pair appears twice. The three distinct pairs occupy every cell containing 10. Sorting each pair merges $(4,6)$ and $(6,4)$, leaving just $(4,6)$ and $(5,5)$.]
    ]

    #block(breakable: false)[
      #solution([1.3])[Totals 2, 3 and 4 contribute 1, 2 and 3 cells. Red values 1, 2 and 3 contribute 3, 2 and 1 cells respectively. Both counts give six. Each grouping puts every winner into exactly one part.]
    ]

    #block(breakable: false)[
      #solution([1.4])[Keep the six doubles. The second case consists of pairs totalling 8 with unequal entries. Excluding $(4,4)$ leaves four pairs. There are ten winners.]
    ]

    #block(breakable: false)[
      #solution([1.5])[There are three initial branches, each with two endings. The groups are A1 and B1, A2 and B2, A3 and B3. The count is $3 times 2=6$. Changing the order of the decisions leaves the printed badges unchanged.]
    ]

    #block(breakable: false)[
      #solution([1.6])[There are $3 times 5 times 2=30$ badges. With the square fixed and the digit chosen from 0, 2 and 4, there are $3 times 3 times 1=9$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[The first digit has three non-zero choices. The second can be zero but cannot repeat the first, leaving three. The third has two choices. There are $3 times 3 times 2=18$ numbers.]
    ]

    #block(breakable: false)[
      #solution([1.8])[The last digit is 1 or 3. Either leaves two non-zero first digits and then two middle digits. There are $2 times 2 times 2=8$ odd numbers. Adding the ten even numbers gives all 18 distinct-digit numbers.]
    ]

    #block(breakable: false)[
      #solution([1.9])[The first intersection contains only $(6,2)$. There are $6+5-1=10$ pairs. A red 6 cannot give a total of 5, so the second intersection is empty. The count is $6+4=10$ again.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The counts for exactly two are $5-2=3$, $4-2=2$ and $3-2=1$, giving six. Of the 14 chess players, three played only chess and cards, two only chess and puzzles, and two all three. Seven played chess alone.]
    ]

    #block(breakable: false)[
      #solution([1.11])[A first zero in position one leaves $4 times 4=16$ choices. In position two it gives $3 times 4=12$. In position three it gives $3 times 3=9$. The sum is 37. Without “first”, 000 would occur in all three groups.]
    ]

    #block(breakable: false)[
      #solution([1.12])[Of the six doubles, only $(4,4)$ lies on either diagonal. It already wins with a total of 8. Thus there are $11+6-1=16$ winners and $36-16=20$ losers.]
    ]
  ]
]
