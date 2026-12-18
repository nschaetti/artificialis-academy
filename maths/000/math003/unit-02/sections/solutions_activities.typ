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

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[Addition gives $6,9,12,15$. Multiplication gives $6,9,27/2,81/4$. They first differ at the third term. The first change alone fits both rules.]
    ]

    #block(breakable: false)[
      #solution([2.2])[The digits are 2, 4, 8, 6, 2, 4. Repeated doubling determines the next digit. Exponent 0 gives 1, outside this cycle. Since $37=4 times 9+1$, the two powers end in 2 and 3. Their sum ends in 5, so it is odd and divisible by 5.]
    ]

    #block(breakable: false)[
      #solution([2.3])[Three horizontal lines give $3 times 3=9$ matches. Four vertical lines give $4 times 2=8$. A quarter turn exchanges the unequal dimensions. Reflection in either the horizontal or the vertical centre line preserves the grid.]
    ]

    #block(breakable: false)[
      #solution([2.4])[The smaller board has five dark cells and four light cells. Dominoes cover equal numbers of each. On the larger board pair columns 1 and 2, then 3 and 4, in every row. For any even width the columns can be paired successively in this way.]
    ]

    #block(breakable: false)[
      #solution([2.5])[The horizontal count is $w(h+1)$ and the vertical count is $h(w+1)$. Thus $H(w,h)=2w h+w+h$. It gives $H(3,2)=17$ and $H(w,1)=3w+1$, the row count from Section 1.]
    ]

    #block(breakable: false)[
      #solution([2.6])[We have $C_n=n^2$ and $C_1=1$, $C_n=C_(n-1)+2n-1$ for $n>=2$. Stage 5 gives $5^2=25$, or $16+9=25$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.7])[A two-by-one row uses seven matches. For rows with $w=4k+1$, where $k$ is a non-negative integer, the count is $3(4k+1)+1=4(3k+1)$. This gives a family including widths 1, 5 and 9.]
    ]

    #block(breakable: false)[
      #solution([2.8])[For integers $1<=k<=n$ there are $n-k+1$ possible starting columns and as many starting rows. This gives $(n-k+1)^2$. At $k=1$ it gives $n^2$ cells and at $k=n$ it gives one frame.]
    ]

    #block(breakable: false)[
      #solution([2.9])[For $n>=2$ the top and bottom rows are distinct and contribute $2n$ cells. Each remaining side adds $n-2$ cells. Hence $B_n=2n+2(n-2)=4n-4$ for $n>=2$, with $B_1=1$ separately.]
    ]

    #block(breakable: false)[
      #solution([2.10])[Take $n=11k$ for any positive integer $k$. Then $F(n)=11(k(11k+1)+1)$, with both factors greater than 1. For every non-negative $n$, $n(n+1)$ is even. Adding 11 always gives an odd number.]
    ]

    #block(breakable: false)[
      #solution([2.11])[Use $(n-1)(n-2)(n-3)(n-4)$ as the extra term. It vanishes at indices 1 to 4. At 5 it contributes $4 times 3 times 2 times 1=24$, so the fifth term becomes $60+24=84$.]
    ]

    #block(breakable: false)[
      #solution([2.12])[The bottom and right edges contribute $2n$ and the two extensions add 2. Each new strip has $n-1$ internal dividers. The total is $(2n+2)+2(n-1)=4n$, the perimeter count. The numbers agree even though the collections differ.]
    ]
  ]
]
