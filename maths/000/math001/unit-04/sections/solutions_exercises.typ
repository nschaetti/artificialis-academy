#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises]
  #set par(leading: 0.43em)
  #show enum: set enum(spacing: 0.18em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([1.1])[
        + The equation is $6+2g=12+g$, with $g$ a non-negative whole number.
        + The price pairs in francs are $(16,17)$, $(18,18)$ and $(20,19)$. Six games cost CHF 18 on either pass.
        + Each further game increases the first price by one franc more than the second. The difference increases by one each time, so it reaches zero only once.
      ]
    ]

    #block(breakable: false)[
      #solution([1.2])[
        + In order the products are $8,3,0,-1,0,3$. The set is ${-1,3}$.
        + Subtracting three gives $(x-3)(x+1)=0$. Only $3$ and $-1$ can make a factor zero. There are no further solutions.
        + A count excludes $-1$, leaving ${3}$. With at most two objects the set is $emptyset$.
      ]
    ]

    #block(breakable: false)[
      #solution([1.3])[
        + The equal loads give $4m+6=2m+20$.
        + Remove two bags from each pan to get $2m+6=20$. Remove six grams from each to get $2m=14$. Halve each load to obtain $m=7$.
        + Double both sides, add six, then add $2m$ to both sides. Each original pan holds $34$ grams.
      ]
    ]

    #block(breakable: false)[
      #solution([1.4])[
        + The candidates are five and $-1$. At $-1$ the original left side is $-3$. Only five works.
        + Division excludes $-2$. Both $-2$ and four make the original product zero, giving ${-2,4}$.
        + Lea can reject $-1$ by testing it. Sam’s only remaining candidate passes. The discarded case must be examined separately.
      ]
    ]

    #block(breakable: false)[
      #solution([1.5])[
        + Exclude $-3$. The numerator is $(x+3)(x-3)$, so all remaining reals work. This is an identity.
        + Exclude $-3$. The reduced equation $x-3=-6$ gives only $-3$. Thus $S=emptyset$, a contradiction.
        + Exclude $-3$. Only three solves $x-3=0$, giving $S={3}$. This is a conditional equation.
      ]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.1])[
        + Add seven to obtain $x=-5$. The check is $-5-7=-12$.
        + Divide by $-6$ to obtain $y=-5/2$. The check is $(-6)(-5/2)=15$.
        + Multiply by $-3$ to obtain $z=24$. The check is $24/(-3)=-8$.
      ]
    ]

    #block(breakable: false)[
      #solution([2.2])[
        + For $n$ parts, $18+6n=30+4n$ gives $2n=12$, so $n=6$.
        + Both cost CHF 54. At seven parts the prices are CHF 60 and CHF 58. The first price rises two francs faster per part.
        + With equal rates the CHF 12 gap remains. If both fixed fees are CHF 18 as well, every allowed order gives equal bills.
      ]
    ]

    #block(breakable: false)[
      #solution([2.3])[
        + Four copies give $4(2x-1)=3x+11$. Thus $8x-4=3x+11$, giving $5x=15$ and $x=3$.
        + Expansion gives $12x-6-4x+2=3x+11$. The second product contributes $+2$. Collecting gives the same $8x-4=3x+11$ and $x=3$.
        + At three both sides equal twenty. At $1/2$ the left side vanishes but the right side is $25/2$.
      ]
    ]

    #block(breakable: false)[
      #solution([2.4])[
        + Since $0.8=4/5$, use the least common multiple of four, six and five, which is sixty.
        + We obtain $15(x+2)-10(x-1)=48$. Thus $5x+40=48$ and $x=8/5$.
        + The fractions give $9/10$ and $1/10$, leaving $8/10=0.8$. The decimal $1.6$ equals $8/5$ exactly.
      ]
    ]

    #block(breakable: false)[
      #solution([2.5])[
        + Exclude two. Then $4t-3=5t-10$, so $t=7$. Check $25/5=5$.
        + Now $4t-8=5t-10$ gives $t=2$. It is excluded, so there is no solution.
        + Use four. For every $t != 2$ the numerator is $4(t-2)$, so the quotient is four.
      ]
    ]
  ]
]
