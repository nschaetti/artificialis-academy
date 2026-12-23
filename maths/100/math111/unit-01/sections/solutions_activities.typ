#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[Subtract successive readings. Each delivery is 4 L. At minutes 1, 2 and 3 the new totals exceed the old ones by $4-1=3$, $8-4=4$ and $12-9=3$ litres. The greatest difference occurs after two minutes. Both totals reach 16 L at the end.]

    #solution([1.2])[The interval lasts 3.5 minutes, giving $12 times 3.5=42$ L. In seconds, the width is 210 and the height is $12/60=0.2$ L/s. The product is still 42 L.]

    #solution([1.3])[The volume is $2 dot 2+5 dot 1+8 dot 1=17$ L. Divide by four minutes to get 4.25 L/min. The ordinary mean of 5 L/min gives each setting equal weight, although the slowest setting occupies half the time.]

    #solution([1.4])[The readings are 16, 15, 12, 7 and 0 L/min. Right endpoints now give the smaller heights. The lower estimate is $15+12+7+0=34$ L and the upper is $16+15+12+7=50$ L.]

    #solution([1.5])[At width $1/4$ minute the gap is $16/4=4$ L. The eight-interval bounds allow values between 17.5 and 18 L, so these bounds alone cannot certify 18 L.]

    #solution([1.6])[The terms are $5+7+9+11$. Put $j=k-3$, so $k=j+3$. The new sum is $sum_(j=0)^3 (2j+5)$. Changing only the bounds gives $-1+1+3+5$ instead.]

    #solution([1.7])[Linearity gives $4 dot 21-6 dot 3=66$. The lists $(1,2,3,4,5,6)$ and $(0,0,0,0,0,21)$ have the same sum but their sums of squares are 91 and 441. Squaring does not distribute over addition.]

    #solution([1.8])[Subtract $30 dot 31/2$ from $70 dot 71/2$ to get $2485-465=2020$. Alternatively, there are 40 terms, hence 20 pairs. Each pair adds to $31+70=101$, giving $20 dot 101=2020$.]

    #solution([1.9])[We obtain $S_2(10)-S_2(4)=385-30=355$. The differences of cubes sum to $10^3-4^3=936$. The first term is $5^3-4^3$, and there is no preceding term to cancel the negative cube.]

    #solution([1.10])[The width is $1/n$ and the heights are $(k/n)^3$. The right estimate in grams is $1/n^4 sum_(k=1)^n k^3=(n+1)^2/(4n^2)$. This equals $(1+1/n)^2/4$, which tends to $1/4$.]

    #solution([1.11])[We require $64/n<0.1$, so $n>640$. The smallest integer is 641. The midpoint is at most half the gap from any enclosed value. Its error is at most $32/641$ L, less than 0.05 L.]
  ]
]
