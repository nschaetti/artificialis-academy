#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[The row uses $3(6)+1=19$, so it establishes existence alone. A two-by-three rectangle uses seventeen, answering both remaining questions in the negative.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The side lengths are positive integers with product 12. The shorter side is at most $sqrt(12)<4$. The possibilities 1, 2 and 3 give $1 times 12$, $2 times 6$ and $3 times 4$.]
    ]

    #block(breakable: false)[
      #solution([1.3])[A straight row with neighbouring cells sharing sides suffices. A three-by-three block has four horizontal runs of three and four vertical runs of three, giving 24.]
    ]

    #block(breakable: false)[
      #solution([1.4])[Assume the line meets the midpoint of the base. The two triangles have equal corresponding sides, so the adjacent angles there are equal and sum to $180°$. Both are right angles. Pythagoras gives $sqrt(25-9)=4$.]
    ]

    #block(breakable: false)[
      #solution([1.5])[Solving $3n+1=47$ gives $n=46/3$, between 15 and 16. The counts for these consecutive lengths are 46 and 49. The count increases by three at each step.]
    ]

    #block(breakable: false)[
      #solution([1.6])[The inference is valid because it applies the general premise to one of its cases. The premise is false and so is the conclusion, since $15=3 times 5$. The argument is unsound.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[The real number $-4$ has square 16. On the non-negative reals only the positive root is available, so the restricted inference holds.]
    ]

    #block(breakable: false)[
      #solution([1.8])[Take $2x+1$ and $2x+1+(x-1)(x-2)(x-3)$. The product vanishes on the given inputs. At 4 the predictions are 9 and 15. An exact result can exclude one or both rules, but cannot determine an unrestricted function.]
    ]

    #block(breakable: false)[
      #solution([1.9])[A three-by-eight rectangle also works. The proposed perimeters are $2(4+6)=20$ and $2(3+8)=22$. Measuring the perimeter distinguishes them.]
    ]

    #block(breakable: false)[
      #solution([1.10])[Pythagoras gives $sqrt(8)=2 sqrt(2)$ cm. Since $2.825^2<8<2.835^2$, it rounds to 2.83 cm. The square of 2.83 is 8.0089, so the rounded value differs from the exact length.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The checks establish the claim on the tested set. In $n(n+1)$ one of the consecutive factors is even, so the product is even for every integer, including zero and negative integers.]
    ]

    #block(breakable: false)[
      #solution([1.12])[At least $18+r+c$ matches are needed. If $r+c<=5$, the possible maximal grids are $1 times 4$, $2 times 3$ and their rotations. None holds nine cells. Thus $r+c>=6$. A three-by-three block uses 24, attaining the bound.]
    ]
  ]
]
