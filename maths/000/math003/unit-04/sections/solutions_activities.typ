#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[Write $m=10k$ with $k in ZZ$. Then $m=2(5k)$, where $5k$ is an integer. This proves evenness. The expression is $5k$. No step restricts the sign of $k$, so negative multiples are included.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The number 9 fails the hypothesis because it is not divisible by 6. Take $54=6 times 9$. Since $54=4 times 13+2$, it satisfies the hypothesis and fails the conclusion.]
    ]

    #block(breakable: false)[
      #solution([1.3])[The definition gives $a=2r$ and $b=2s$ for integers $r,s$. Then $a+b=2(r+s)$ by distributivity. Since $r+s$ is an integer, the sum is even. This last assertion is a consequence of the definition and arithmetic.]
    ]

    #block(breakable: false)[
      #solution([1.4])[The outer terms sum to $2m$, so the mean is $(2m+m)/3=m$. For example, the mean of $-8,-7,-6$ is $-7$.]
    ]

    #block(breakable: false)[
      #solution([1.5])[For all integers $a,b$, assume $a=5r$ and $b=5s$ for integers $r,s$. The goal is $a-b=5t$ for some integer $t$. Here $t=r-s$ works since $a-b=5(r-s)$.]
    ]

    #block(breakable: false)[
      #solution([1.6])[The first is $forall x in ZZ, exists y in ZZ, x+y=0$. Choose $y=-x$. The second is $exists y in ZZ, forall x in ZZ, x+y=0$. Taking $x=0$ forces $y=0$, which then fails for $x=1$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[For integers take $x=2$. The required value $1/2$ is not an integer. In $QQ$, every non-zero $x$ has a rational reciprocal $y=1/x$, and $x y=1$.]
    ]

    #block(breakable: false)[
      #solution([1.8])[For instance $4=3+1$ is even. We must know that the part before the 1 is even. Here $4k^2+4k=2(2k^2+2k)$ with an integer in parentheses, which supplies the missing fact.]
    ]

    #block(breakable: false)[
      #solution([1.9])[If $a^2=b^2$, then $(a-b)(a+b)=0$, giving $a=b$ or $a=-b$. Conversely, if $a=b$ their squares agree. If $a=-b$, then $a^2=(-b)^2=b^2$. Both alternatives give the required equality.]
    ]

    #block(breakable: false)[
      #solution([1.10])[Both full strips include the corner. Subtract one copy, giving $2(n+1)-1=2n+1$. Subtracting areas gives $(n+1)^2-n^2=n^2+2n+1-n^2=2n+1$.]
    ]

    #block(breakable: false)[
      #solution([1.11])[They prove the claim for every integer from 0 to 7 inclusive. They leave open whether every non-negative integer gives a prime. At $n=40$ the output is $41^2$, which refutes the stronger claim.]
    ]

    #block(breakable: false)[
      #solution([1.12])[The parity argument works for negative integers too. If $c=2s+1$, then $n(n+1)+c=2(r+s)+1$ is odd. Conversely, taking $n=0$ shows that the expression equals $c$, so the requirement forces $c$ to be odd.]
    ]
  ]
]
