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

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[Write $n=2k+1$ with $k in ZZ$. There is an integer $r$ with $k(k+1)=2r$. Hence $n^2+7=4k(k+1)+8=8(r+1)$. The multiplier is an integer.]
    ]

    #block(breakable: false)[
      #solution([2.2])[Write the middle odd integer as $2k+1$. The neighbours are $2k-1$ and $2k+3$. Their sum with the middle term is $6k+3=3(2k+1)$, three times the middle integer.]
    ]

    #block(breakable: false)[
      #solution([2.3])[There exist integers $r,s$ with $b=a r$ and $c=b s$. Substitution gives $c=a(r s)$. Since $r s$ is an integer, $a$ divides $c$. The divisor is $a$.]
    ]

    #block(breakable: false)[
      #solution([2.4])[Take three times the first expression minus the second. This gives $3(2a+b)-(a-3b)=5a+6b$. Since 7 divides both expressions, it divides this integer linear combination.]
    ]

    #block(breakable: false)[
      #solution([2.5])[Expanding gives $a^2+2a b+b^2-(a^2-2a b+b^2)=4a b$. Alternatively factor the difference as $((a+b)-(a-b))((a+b)+(a-b))=(2b)(2a)=4a b$.]
    ]

    #block(breakable: false)[
      #solution([2.6])[The difference $16-x(8-x)=x^2-8x+16=(x-4)^2$ is non-negative. Thus $x(8-x)<=16$. Equality occurs exactly when $x-4=0$, so only $x=4$ works.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.7])[Take $x in C without B$. Then $x in C$ and $x in.not B$. Since every element of $A$ belongs to $B$, we have $x in.not A$. Hence $x in C without A$. Removing the larger set leaves fewer or the same elements.]
    ]

    #block(breakable: false)[
      #solution([2.8])[From the left, $x in A$ and $x in B inter C$, so $x in A inter B$ and $x in C$, giving the right side. From the right, $x in A inter B$ and $x in C$, so $x in A$ and $x in B inter C$, giving the left side.]
    ]

    #block(breakable: false)[
      #solution([2.9])[If $3u-5=3v-5$, then $3u=3v$, hence $u=v$. For $y in RR$ take $g(y)=(y+5)/3 in RR$. Then $f(g(y))=y+5-5=y$, proving surjectivity, and $g(f(x))=(3x-5+5)/3=x$. Thus $g$ is the inverse.]
    ]

    #block(breakable: false)[
      #solution([2.10])[Equal outputs still imply equal inputs by cancellation. The candidate $(y+5)/3$ need not lie in $ZZ$. For $y=0$ it is $5/3$, so zero has no integer preimage. Thus $g$ is injective but fails to be surjective.]
    ]

    #block(breakable: false)[
      #solution([2.11])[Let $-1<=u<v$. Then $p(v)-p(u)=(v-u)(v+u+2)$. The first factor is positive. The second equals $(v+1)+(u+1)$, with $v+1>0$ and $u+1>=0$. Hence $p(v)>p(u)$.]
    ]

    #block(breakable: false)[
      #solution([2.12])[Take $u,v in A$ with $h(u)=h(v)$. Then $g(f(u))=g(f(v))$. Since $f(u),f(v) in B$, injectivity of $g$ gives $f(u)=f(v)$. Injectivity of $f$ now gives $u=v$, proving the claim.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 3]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([3.1])[They are disjoint but omit 5. Replace the last case by $x>=5$ for a disjoint cover. Also changing the middle case to $2<=x<=5$ gives an exhaustive cover with overlap at 5.]
    ]

    #block(breakable: false)[
      #solution([3.2])[Let $x in A union B$. If $x in A$, the first inclusion gives $x in C$. If $x in B$, the second gives $x in C$. Membership in the union guarantees at least one case. Both arguments work on the intersection.]
    ]

    #block(breakable: false)[
      #solution([3.3])[Every integer has the form $2k$ or $2k+1$. For the first, $n^2+n=2(2k^2+k)$. For the second, $n^2+n=2(2k^2+3k+1)$. Each multiplier is an integer.]
    ]

    #block(breakable: false)[
      #solution([3.4])[Squaring preserves parity by Example 3.3. In the even–even and odd–odd cases the squares have even sum. In the even–odd and odd–even cases their sum is odd. The table of possibilities proves both directions.]
    ]

    #block(breakable: false)[
      #solution([3.5])[If $x>=2$, the expression inside is non-negative, so equality holds. If $x<2$, then $|x-2|=2-x>0>x-2$. Hence equality holds exactly for $x>=2$.]
    ]

    #block(breakable: false)[
      #solution([3.6])[For $x>=3/2$, $2x-3=x$ gives 3. For $x<3/2$, $3-2x=x$ gives 1. Both meet their case restrictions and give $|6-3|=3$ and $|2-3|=1$ respectively.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([3.7])[For $x< -1$ the sum is $1-2x>3$. For $-1<=x<=2$ it is $x+1+2-x=3$. For $x>2$ it is $2x-1>3$. The equality set is $[-1,2]$.]
    ]

    #block(breakable: false)[
      #solution([3.8])[In increasing order the triples are 123, 124, 125, 134, 135, 145, 234, 235, 245, 345, with digits denoting entries. Their sums are 6, 7, 8, 8, 9, 10, 9, 10, 11, 12. The products in order are 6, 8, 10, 12, 15, 20, 24, 30, 40, 60. Only the first triple gives equality. The ten distinct triples exhaust $binom(5,3)=10$ choices.]
    ]

    #block(breakable: false)[
      #solution([3.9])[Write $n=3q+r$ with $r=0,1,2$. Since $n^2=3(3q^2+2q r)+r^2$, only the remainder of $r^2$ matters. The remainders are 0, 1, 1. Since $302=3 times 100+2$, it cannot be a square.]
    ]

    #block(breakable: false)[
      #solution([3.10])[The example shows at least one multiple in every triple. Two distinct multiples of 3 differ by a non-zero multiple of 3, with magnitude at least 3. Two members of the triple differ by at most 2 in magnitude. Thus at most one qualifies.]
    ]

    #block(breakable: false)[
      #solution([3.11])[Both sides are unchanged on exchanging $a,b$, so assume $a>=b$. Then $|a-b|=a-b$, giving $(a+b-a+b)/2=b=min(a,b)$. This includes equality.]
    ]

    #block(breakable: false)[
      #solution([3.12])[Interchanging the inputs preserves both sides since $|y-x|=|x-y|$. Assume $|x|>=|y|$. If $x>=0$, then $-x<=y<=x$, so both $x+y$ and $x-y$ are non-negative and the sum is $2x$. If $x<0$, then $x<=y<=-x$, so both are non-positive and the sum is $-2x$. Each answer equals $2|x|$.]
    ]
  ]
]
