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
  ]
]
