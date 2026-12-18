#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[For instance, how many matches are used? There are $5+5+6=16$. Why are there six uprights? Five gaps need four internal dividers and two ends. Can five squares use fewer than sixteen matches? The row alone cannot decide this.]
    ]

    #block(breakable: false)[
      #solution([1.2])[Each uses $12-2=10$ matches because two sides are shared. Equal counts can give different shapes. One possible question is whether all connected shapes with $n$ cells use the same number of matches. The four-cell drawings already show that the answer can be no.]
    ]

    #block(breakable: false)[
      #solution([1.3])[The count needs the row length in cells and the usual sharing rule. It is $8+8+9=25$. The perimeter also needs the match length. The outside rectangle measures 32 cm by 4 cm, giving 72 cm. Colour is irrelevant to both.]
    ]

    #block(breakable: false)[
      #solution([1.4])[Pythagoras gives $A B^2=A D^2+B D^2$ and $A C^2=A D^2+D C^2$. Equal left sides and the common term $A D^2$ give $B D^2=D C^2$. Lengths are non-negative, so $B D=D C$.]
    ]

    #block(breakable: false)[
      #solution([1.5])[The boundary gives $2n+2=30$, hence $n=14$. The total is $3(14)+1=43$. There are 13 internal dividers, and $30+13=43$ confirms the count.]
    ]

    #block(breakable: false)[
      #solution([1.6])[All three statements are true, since $12=4(3)$. But 6 is even without being a multiple of 4. The pattern infers the hypothesis from the conclusion. The calculation $12=4(3)$ supplies a separate justification for the true conclusion.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[Start with a bend of three cells and complete the two-by-two block. The fourth cell shares two sides and needs only two more. The first two increases came from sharing one side on each addition.]
    ]

    #block(breakable: false)[
      #solution([1.8])[Both give 4 and 9 at 2 and 3. At 0 the predictions are 0 and $-6$. A measurement can distinguish these candidates. Other rules can still agree on all three inputs and differ elsewhere, for example by adding $x(x-2)(x-3)$ to the matching rule.]
    ]

    #block(breakable: false)[
      #solution([1.9])[The diagonal is $sqrt(18)$. Since $4.2^2=17.64$ and $4.3^2=18.49$, it lies between them. The midpoint gives $4.25^2=18.0625>18$, so the diagonal is below 4.25 and nearer 4.2.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The differences $n^2-(2n-1)$ are $0,1,4,9,16$. These cover every member of $D$. For any real $n$ the difference equals $(n-1)^2$, which is non-negative.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The possible pair counts are $0,4,6,6,4,0$, so there are at most six shared sides. This gives at least $20-6=14$ matches. The argument only limits the number of pairs. It does not show that all six pairs can share sides at once.]
    ]

    #block(breakable: false)[
      #solution([1.12])[At least $6+r$ vertical and $6+c$ horizontal matches are needed. As before, $r+c<=4$ leaves room for at most four cells. Hence the total is at least 17. A rectangle with two rows of three cells uses $2 times 4=8$ vertical matches and $3 times 3=9$ horizontal ones.]
    ]
  ]
]
