#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises]
  #set par(leading: 0.43em)
  #show enum: set enum(spacing: 0.18em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      + The sketches have two, three and four posts. Count one starting post and one new post per panel, giving $n+1$.
      + For $24$ panels we need $25$ posts.
      + Each separate line needs its own starting post. The total is $24+3=27$, two more than before.
    ]

    #solution([1.2])[
      + The capacity is $r s+6$. Here $s$ is the parameter and $r$ varies.
      + The unknown is $r$. Removing the six box seats leaves $96$ seats, or $96 div 12=8$ rows. Check that $8 times 12+6=102$.
      + Sixteen rows give $16 times 12+6=198$ seats. Twice $102$ is $204$. Doubling the rows leaves the six box seats unchanged.
    ]

    #solution([1.3])[
      + The terms are $8$, $-3x^2 y$ and $y$. The coefficients are $-3$ and $1$.
      + The middle term is $(-3) times x times x times y$.
      + Substitution gives $8-3(-2)^2(-1)+(-1)=8+12-1=19$. Changing the sign of $x$ leaves its square unchanged.
    ]

    #solution([1.4])[
      + The group pays $12n-8$ francs. Each share is $(12n-8)/4$ francs.
      + The suggested expression deducts CHF 8 from every share. The total discount becomes CHF 32 instead of CHF 8, leaving the payment CHF 24 short.
      + The equation is $(12n-8)/4=16$. For six tickets we get $(72-8)/4=64/4=16$, so the equation holds.
    ]

    #solution([1.5])[
      + We need $x+4>=0$ and $x-1 != 0$. Allow every real number from $-4$ upwards, including $-4$ but excluding $1$.
      + At $-5$ the square root has a negative input. At $-4$ we get $0/(-5)=0$. At zero we get $2/(-1)=-2$. At one the denominator vanishes. At five we get $3/4$.
      + The value $-2$ at zero disproves the claim. A positive numerator divided by a negative denominator gives a negative result.
    ]

    #block(breakable: false)[
    #solution([2.1])[
      + $5 times 12-8=60-8=52$.
      + The first link claims $60=52$. Symmetry gives $52=5 times 12-8$.
      + Since $52=4 times 13$, we have $5 times 12-8=52=4 times 13$. The two classes have equally many notebooks.
    ]
  ]

    #block(breakable: false)[
    #solution([2.2])[
      + At one lamp all three give three. At three lamps the values are five, five and eleven.
      + The first two count the lamps and the two end hooks. By commutativity and associativity, $1+n+1=n+(1+1)=n+2$.
      + No. One lamp gives agreement. Three lamps give a counterexample to the third rule.
    ]
  ]

    #block(breakable: false)[
    #solution([2.3])[
      + They are $6$, $-2p(q+1)$, $p q$ and $-3p$. The second term has factors $-2$, $p$ and $q+1$.
      + The second also contains the factor $q+1$. The terms have different variable parts as written.
      + We get $6-2p q-2p+p q-3p=6-p q-5p$. The original gives $6-0-2-6=-2$ and the result gives $6+2-10=-2$.
    ]
  ]

    #block(breakable: false)[
    #solution([2.4])[
      + Collect the two records by adding. The result is $(3-3)x^2+(-4+1)x+7-2=-3x+5$.
      + The square terms cancel for every batch count. Increasing the count by one reduces the combined change by three.
      + The changes are $27-12+7=22$ and $-27+3-2=-26$. Their sum is $-4$, agreeing with $-3(3)+5$. Stock falls by four items.
    ]
  ]

    #block(breakable: false)[
    #solution([2.5])[
      + Both require $x != 0$. The first becomes $(12x)/(4x)=3$ on this set.
      + At one both give three. At two the first gives three and the second gives $20/8=5/2$. This disproves equivalence.
      + The term $4$ lacks the factor $x$. Divide each term by $4x$ to get $(8x)/(4x)+4/(4x)=2+1/x$, still with $x != 0$.
    ]
  ]

    #block(breakable: false)[
    #solution([3.1])[
      + Count $22$ visitors per row, or subtract two staff seats per row from the total. This gives $r(24-2)=24r-2r=22r$.
      + Twenty rows would hold $440$ visitors. Subtract one row to get $440-22=418$.
      + It reserves just two seats in the whole theatre. For positive whole $r$ this agrees with reserving two per row only when $r=1$.
    ]
  ]

    #block(breakable: false)[
    #solution([3.2])[
      + The products are $-6x$, $8$ and $-2y$. Adding twelve gives $20-6x-2y$.
      + The product $(-2)(-4)$ gives $8$, and $(-2)y$ gives $-2y$. Both signs were reversed.
      + At $y=4$, both give $12-6x$. The difference $16-4y$ is independent of $x$.
    ]
  ]

    #block(breakable: false)[
    #solution([3.3])[
      + The row for $2x$ is $2x^3,4x^2,-8x$. The row for $-3$ is $-3x^2,-6x,12$.
      + We obtain $2x^3+x^2-14x+12$. There are two contributions each to the square and first power.
      + The first factor vanishes. The sum gives $27/4+9/4-21+12=9-9=0$.
    ]
  ]

    #block(breakable: false)[
    #solution([3.4])[
      + The areas in square centimetres are $a^2+6a+9$ and $a^2-6a+9$. Subtraction gives $12a$.
      + The product is $a^2-9$. The rectangle has nine square centimetres less area than the original square.
      + The difference is $23^2-17^2=529-289=240$. The rectangle has area $23 times 17=391$, compared with $400$ square centimetres.
    ]
  ]

    #block(breakable: false)[
    #solution([3.5])[
      + At two the quotes are $16+12=28$ and $25+3=28$. At ten both give CHF 172.
      + Both simplify to $n^2+6n+12$ since the square contributes $9$ to the constant term and $9+3=12$. Neither charges less.
      + Expansion gives $n^2+6n+8+5=n^2+6n+13$. The third supplier always charges one franc more.
    ]
  ]

    #colbreak()

    #block(breakable: false)[
      #solution([4.1])[
        + The revenue is $18n+7(2n)=n(18+14)=32n$. Each group of one adult and two children brings in CHF 32.
        + The revenue is CHF $32 times 25=800$.
        + This charges both prices for every ticket. At one adult and two children it gives CHF 75 instead of CHF 32.
      ]
    ]

    #block(breakable: false)[
      #solution([4.2])[
        + The numerical GCF is $12$. The minimum exponents of $a$ and $b$ are two and one, so the common monomial is $12a^2 b$.
        + The product is $-12a^2 b(2a-3b+1)$. The original final term equals the outside factor, leaving one.
        + The products are $-24a^3 b$, $36a^2 b^2$ and $-12a^2 b$. At zero the outside factor vanishes whatever the bracket contains.
      ]
    ]

    #block(breakable: false)[
      #solution([4.3])[
        + Write $6x y+12x-4y-8=6x(y+2)-4(y+2)$. This gives $(6x-4)(y+2)$.
        + We get $2(3x-2)(y+2)$. Expanding gives $6x y+12x-4y-8$.
        + At $y=-2$ the factor $y+2$ is zero independently of $x$.
      ]
    ]

    #block(breakable: false)[
      #solution([4.4])[
        + The product is negative and the sum positive. The pair $7,-5$ gives $(x+7)(x-5)$.
        + For product $-24$ and sum $-2$ use $-6,4$. We get $2x(4x-3)+(4x-3)=(2x+1)(4x-3)$. The end products are $8x^2$ and $-3$.
        + The positive product and sum require positive pairs. The only pairs are $1,8$ and $2,4$, with sums nine and six. Neither gives three.
      ]
    ]

    #block(breakable: false)[
      #solution([4.5])[
        + The area in square centimetres is $(2x+5)^2-(2x-1)^2=6(4x+4)=24(x+1)$.
        + The difference is $(4x^2+20x+25)-(4x^2-4x+1)$. The equal leading terms cancel, leaving $24x+24$.
        + The total is $48(x+1)$ square centimetres. At three this is $192$, agreeing with $2(11^2-5^2)=192$.
      ]
    ]
  ]
  #pagebreak(weak: true)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([5.1])[
        + The expression is $t^2-1-t^2+6=5$. Its degree is zero. The apparent square terms cancel.
        + The coefficients are $1/5,-sqrt(3),0$. This is a quadratic binomial.
        + The first term is $2t^(-1)$. We get $t C(t)=2+t^2$ only for $t != 0$, since $C(0)$ is undefined.
      ]
    ]

    #block(breakable: false)[
      #solution([5.2])[
        + We have $P(x)=2x^4-3x^2+1$. The leading coefficient is two and the constant is one.
        + Both give $32-12+1=21$. Only even powers occur, so replacing $x$ by $-x$ leaves each term unchanged.
        + The shorter list gives $2x^2-3x+1$. At zero both give one. At one both give zero.
      ]
    ]

    #block(breakable: false)[
      #solution([5.3])[
        + The sum is $2x^2-2$ and the difference is $4x$. The square terms reinforce in the sum and cancel in the difference.
        + The product is $((x^2-1)+2x)((x^2-1)-2x)=(x^2-1)^2-4x^2=x^4-6x^2+1$.
        + Multiply the sum by the difference to get $8x^3-8x$. At two this gives $48$, agreeing with $7^2-(-1)^2$.
      ]
    ]

    #block(breakable: false)[
      #solution([5.4])[
        + Subtract $x^2(2x-1)$ to leave $2x^2-7x+5$. Subtract $x(2x-1)$ to leave $-6x+5$. Subtract $-3(2x-1)$ to leave two.
        + We have $P(x)=(2x-1)(x^2+x-3)+2$. The constant remainder has degree zero, below one.
        + At $x=1/2$ the divisor vanishes. We find $1/4+1/4-7/2+5=2$.
      ]
    ]

    #block(breakable: false)[
      #solution([5.5])[
        + We need $F(-1)=-1-5-k+9=3-k=0$, giving $k=3$.
        + Division gives $x^2-6x+9=(x-3)^2$. Hence $F(x)=(x+1)(x-3)^2$.
        + The zeros are $-1$ once and $3$ twice. Removing $(x-3)^2$ leaves $x+1$, whose value at three is four. There is no third factor $x-3$.
      ]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([6.1])[
        + The bill is $180+6n$ francs, shared by $n-2$ people. The quotient $(180+6n)/(n-2)$ excludes two. The group must have a whole number $n>=3$.
        + Since $180+6n=6(n-2)+192$, each pays $6+192/(n-2)$. The CHF 192 covers transport and the two guests’ lunches.
        + Each of eight paying walkers contributes CHF 30. The total CHF 240 equals $180+6(10)$.
      ]
    ]

    #block(breakable: false)[
      #solution([6.2])[
        + We have $((x-4)(x+2))/((x-4)(x+4))=(x+2)/(x+4)$ with $x != -4,4$.
        + Only $-2$ gives zero. At four the original denominator vanishes.
        + The short formula gives $6/8=3/4$ at four. The cancellation required $x-4 != 0$, so $F(4)$ is undefined.
      ]
    ]

    #block(breakable: false)[
      #solution([6.3])[
        + The denominators exclude zero and $-2$. The divisor vanishes at $-1$, so that input is also excluded.
        + The sum is $(2(t+1))/(t(t+2))$. Multiplying by $(t+2)/(t+1)$ gives $2/t$ for $t != 0,-2,-1$.
        + The original gives $(1/2+1/4) div (3/4)=1$. The shorter form also gives one but would allow $-2$ and $-1$.
      ]
    ]

    #block(breakable: false)[
      #solution([6.4])[
        + The side is $sqrt(8(s-2)^2)=2sqrt(2)abs(s-2)$ metres. A length cannot be negative.
        + Both distances from two are three, giving $6sqrt(2)$ metres. At two the side is zero, so there is no square of positive area.
        + For every $s != 2$ the area is positive. The expression is the reciprocal of the side length, in inverse metres.
      ]
    ]

    #block(breakable: false)[
      #solution([6.5])[
        + The root requires $x>=-1$ and the denominator excludes zero. At zero both parts vanish, giving the undefined form $0/0$.
        + The conjugate $sqrt(x+1)+1$ is at least one. The new numerator is $x+1-1=x$. Cancelling gives $1/(sqrt(x+1)+1)$ on the original domain.
        + At three both give $1/3$. At $-1$ both give one. The shorter rule gives $1/2$ at zero, which stays excluded from $G$.
      ]
    ]
  ]
]
