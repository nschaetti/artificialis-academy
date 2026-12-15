#import "../../../../../template/exercise-book.typ": ex-h1, ex-h2, solution

#ex-h1[Solutions for Unit 3]

#block(breakable: false)[
  #ex-h2[Section 1 — From Arithmetic to Algebra]

  #solution("1.1")[
    The counts are $4,7,10$. Each new square contributes three sticks. For $n>=1$ the count is $4+3(n-1)=3n+1$. Twenty squares need $61$ sticks.
  ]
]

#block(breakable: false)[
  #solution("1.2")[
    The fixed fee is CHF 8 and the rate is CHF 3 per hour. The input $h$ varies and determines $C$. Given $C=29$, the unknown is $h$. After the fee, CHF 21 pays for seven hours.
  ]
]

#block(breakable: false)[
  #solution("1.3")[
    The expressions are $2(x+5)$ and $2x+5$. At three they give $16$ and $11$. Only the first doubles the five as well as the input.
  ]
]

#block(breakable: false)[
  #solution("1.4")[
    Each dimension loses $t$ at both ends. The opening has area $(w-2t)(h-2t)$. We need $t>0$, $2t<w$ and $2t<h$ for positive lengths.
  ]
]

#block(breakable: false)[
  #solution("1.5")[
    Substitution gives $2(-2)^2-3(-2)(3)+3^2=8+18+9=35$. Swapping gives $18+18+4=40$. The two squared terms have unequal coefficients.
  ]
]

#block(breakable: false)[
  #ex-h2[Section 2 — Equality and Algebraic Structure]

  #solution("2.1")[
    The left begins eight below $25$, so it needs $8+9=17$. In the pupil’s chain the first equality claims $25=34$. A correct chain is $17+17=25+9=34$.
  ]
]

#block(breakable: false)[
  #solution("2.2")[
    At two both give twelve. At zero the expressions give six and two. This counterexample rules out agreement for every input.
  ]
]

#block(breakable: false)[
  #solution("2.3")[
    The terms are $7x^2$, $-4x y$, $y$ and $-9$. The variable terms have coefficients $7,-4,1$. The constant term is $-9$. The first two contain $x$, but neither $y$ nor the non-zero constant contains it as a factor.
  ]
]

#block(breakable: false)[
  #solution("2.4")[
    Commutativity gives $a b=b a$. The coefficients combine to give $-2a+2b+2a b$. At the given inputs this is $-4-2-4=-10$. The original gives $10+2-6-14-4+2=-10$.
  ]
]

#block(breakable: false)[
  #solution("2.5")[
    Take the common factor $x+4$ to obtain $(3-2)(x+4)=x+4$. Distributivity works also when this factor is zero because no division is involved.
  ]
]

#block(breakable: false)[
  #ex-h2[Section 3 — Expanding Algebraic Expressions]

  #solution("3.1")[
    The combined length is $a+b$, so $w(a+b)=w a+w b$. With $w=17$, $a=100$ and $b=3$, the area calculation gives $1700+51=1751$.
  ]
]

#block(breakable: false)[
  #solution("3.2")[
    The product of $-3$ and $-7$ is positive. Thus $5-6x+21=26-6x$. At zero the original gives $5-3(-7)=26$, ruling out the proposed result.
  ]
]

#block(breakable: false)[
  #solution("3.3")[
    The four areas are $x^2$, $5x$, $3x$ and $15$. Their sum is $x^2+8x+15$. At four this is $16+32+15=63$ square centimetres, matching $7 times 9$.
  ]
]

#block(breakable: false)[
  #solution("3.4")[
    The square gives $a^2-2a b+b^2$. In the second product the middle terms cancel, leaving $a^2-b^2$. Thus $1000^2-2^2=999 996$.
  ]
]

#block(breakable: false)[
  #solution("3.5")[
    Both products have leading term $2x^2$, so subtraction cancels it. The difference is $(2x^2+7x-4)-(2x^2+4x+2)=3x-6$.
  ]
]

#pagebreak(weak: true)

#block(breakable: false)[
  #ex-h2[Section 4 — Factorisation]

  #solution("4.1")[
    Writing $6x+18=6(x+3)$ gives length $x+3$. Another pair is three and $2x+6$. Distributing either product recovers the given area.
  ]
]

#block(breakable: false)[
  #solution("4.2")[
    The coefficient gcd is six. Every term contains $x y$, giving $6x y(3x^2 y-4x y^2+1)$. The final one restores $6x y$ and must be retained.
  ]
]

#block(breakable: false)[
  #solution("4.3")[
    The first pair gives $3x(x-2)$ and the second gives $5(x-2)$. Their shared factor yields $(3x+5)(x-2)$.
  ]
]

#block(breakable: false)[
  #solution("4.4")[
    The constants multiply to $-20$, so they have opposite signs. They must add to $-1$. The pair $-5,4$ works, giving $(x-5)(x+4)$.
  ]
]

#block(breakable: false)[
  #solution("4.5")[
    The first is $(3x-4)^2$ and is always non-negative. The second is $(3x-4)(3x+4)$. At zero its value is $-16$.
  ]
]

#block(breakable: false)[
  #ex-h2[Section 5 — Polynomials]

  #solution("5.1")[
    The first has degree four. The non-zero constant has degree zero. The reciprocal and square root involve powers of $x$ that are not non-negative integers.
  ]
]

#block(breakable: false)[
  #solution("5.2")[
    Write $-7x^3+0x^2+2x+4$. The list is $(-7,0,2,4)$. Substitution gives $7-2+4=9$.
  ]
]

#block(breakable: false)[
  #solution("5.3")[
    Subtracting gives $x^2-4x+6$. Multiply by $x$ and subtract twice $P$ to obtain $x^3-5x^2+10x-8$. At two this is $8-20+20-8=0$, as $Q(2)=0$.
  ]
]

#block(breakable: false)[
  #solution("5.4")[
    Subtract $2x^2(x-2)$ to leave $x^2+5$. Subtract $x(x-2)$ to leave $2x+5$, then $2(x-2)$ to leave nine. Hence $(x-2)(2x^2+x+2)+9$ reconstructs the dividend.
  ]
]

#block(breakable: false)[
  #solution("5.5")[
    Since $8-16+2+6=0$, $x-2$ is a factor. Division gives $x^2-2x-3=(x-3)(x+1)$. The zeros are $2,3,-1$.
  ]
]

#block(breakable: false)[
  #ex-h2[Section 6 — Algebraic Fractions and Radicals]

  #solution("6.1")[
    The denominator is $(x-3)(x+3)$, excluding $3$ and $-3$. At $-1$ the denominator is $-8$, so the fraction equals zero. Only a zero denominator prevents division.
  ]
]

#block(breakable: false)[
  #solution("6.2")[
    Factor the numerator as $(x-2)(x-3)$. Cancel to get $x-2$ for $x != 3$. The formula alone gives one at three, but the original fraction would divide zero by zero.
  ]
]

#block(breakable: false)[
  #solution("6.3")[
    Use denominator $(x-1)(x+1)$, excluding $1$ and $-1$. The numerator is $2(x+1)-3(x-1)=5-x$. At zero the result is $-5$, agreeing with $-2-3$.
  ]
]

#block(breakable: false)[
  #solution("6.4")[
    The principal root is non-negative, so the result is $6 abs(x)$. At $-2$ it is twelve, whereas $6x$ gives $-12$. Since $y^2$ is non-negative, the last root is $6 abs(x)y^2$.
  ]
]

#block(breakable: false)[
  #solution("6.5")[
    Multiply top and bottom by $sqrt(5)+1$. The denominator becomes $5-1=4$, leaving $sqrt(5)+1$. Multiplying by $sqrt(5)-1$ gives four as required.
  ]
]
