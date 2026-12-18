#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[It establishes the first since 18 is even and divisible by 3. The second fails at 3. For the third, any multiple $6k$ equals $3(2k)$ with $2k$ an integer. The calculation with 18 alone does not prove this general claim.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The number 15 is odd, so it fails a hypothesis. The number 6 is even and divisible by 3 but is not divisible by 12.]
    ]

    #block(breakable: false)[
      #solution([1.3])[The definition is $4k$ with $k$ an integer. The lemma is that such numbers are even. The main result concerns their sum, using closure of even numbers under addition. The numerical conclusion about $28+44$ is a corollary.]
    ]

    #block(breakable: false)[
      #solution([1.4])[The claim is $forall q in QQ, exists m in ZZ, m>q$. The reversal is $exists m in ZZ, forall q in QQ, m>q$. Any proposed $m$ is itself rational, so $q=m$ defeats the strict inequality.]
    ]

    #block(breakable: false)[
      #solution([1.5])[For integers either $x<=0$, giving two non-positive factors, or $x>=1$, giving two non-negative factors. The product is non-negative in both cases. This covers $ZZ$ and $NN$. In $RR$, take $x=1/2$, whose square is $1/4$.]
    ]

    #block(breakable: false)[
      #solution([1.6])[The shared $k$ forces $a=b$. Use $a=2r+1$ and $b=2s+1$ with integer $r,s$. Then $a+b=2(r+s+1)$, twice an integer.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[Take $n in ZZ$. Divisibility gives an integer $k$. Associativity gives the regrouping, and $2k$ is an integer, so the definition applies again. The converse fails at 4.]
    ]

    #block(breakable: false)[
      #solution([1.8])[It proves $x=3 ==> x^2=9$. The other root is $-3$. The corrected statement is $x^2=9$ if and only if $x=3$ or $x=-3$. Factoring $(x-3)(x+3)=0$ gives the alternatives. Squaring either value gives 9.]
    ]

    #block(breakable: false)[
      #solution([1.9])[The remainders for 2, 3, 5 and 7 are 1, 1, 2 and 6 respectively. Divisibility by 4, 6 or 8 would imply divisibility by 2, and by 9 would imply divisibility by 3. Since $sqrt(97)<10$, the bound rules out any factorisation into two larger-than-one integers.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The outputs are 11, 13, 17, 23 and 31. At $n=10$, $g(10)=10 times 11+11=11^2$. Any one counterexample suffices, so there is no need to show it is the first.]
    ]

    #block(breakable: false)[
      #solution([1.11])[Orient the old rectangle with width $n+1$ and height $n$. Add a row of width $n+1$, then a column of the new height $n+1$. Only the column includes the new corner. The increase is $2(n+1)$, also $(n+1)(n+2)-n(n+1)$.]
    ]

    #block(breakable: false)[
      #solution([1.12])[Choose $n=c-1$, which is non-negative since $c>=2$. Then $(c-1)c+c=c^2$, a product of two integers greater than 1. This includes $c=2$, for which $n=1$ gives 4.]
    ]
  ]
]
