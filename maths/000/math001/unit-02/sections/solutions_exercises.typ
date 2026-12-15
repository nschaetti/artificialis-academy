#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3
#import "../../../../../template/theme.typ"
#with-margin-notes(enabled: false)[
  #h1(numbered: false)[Solutions to Exercises]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[The quarter weighs $800 div 4=200$ g. The half weighs $120 div 2=60$ g. The larger fraction refers to a smaller whole. The quarter of the loaf weighs $140$ g more.]

    #solution([1.2])[Divide each unit into six. Count seven steps left, five right and nine right from zero. Five steps is the shortest distance. The largest is $9/6=1+3/6=1 thin 1/2$.]

    #solution([1.3])[Cut every flatbread into fifths to give thirteen fifths each. Alternatively give two whole ones each and divide the last three into fifths. Each gets $2 thin 3/5$. Five shares contain ten whole flatbreads and fifteen fifths, making thirteen.]

    #solution([1.4])[The difference is $42$, which divides both numbers. Every common divisor divides the difference, so the greatest is $42$. This gives $2/3$. Dividing $18$ and $27$ by nine also gives $2/3$, confirming the claim.]

    #solution([1.5])[In sixtieths the numerators are $45$, $50$ and $42$. Thus $7/10<3/4<5/6$. One intermediate point is $43/60$. For any proposed next fraction, halve the steps of a common scale to find a closer one. There is no smallest successor.]

    // Section 2
    #solution([2.1])[+ The least common multiple is $36$. The sum is $15/36+14/36=29/36$.
      + The difference is $25/20-14/20=11/20$. Adding $14/20$ restores $25/20=5/4$.
      + All five pieces are sevenths. The sum is $5/7$. Also $5/14$ is smaller than the first addend, $6/14$.]

    #solution([2.2])[+ Draw five rows and seven columns. Keep three rows of four columns, giving $12$ cells out of $35$.
      + Divide $21$ and $35$ by seven, then $16$ and $32$ by sixteen. This leaves $3/(2 times 5)=3/10$.
      + The factors are reciprocals. Their product is one, restoring the original width.]

    #solution([2.3])[+ The divisor is positive and below one. The quotient increases to $7/9 times 6/5=14/15$. Multiplying by $5/6$ gives $7/9$.
      + There are $14/3$ portions. Four full portions use $12/10$ litres, leaving $14/10-12/10=1/5$ litre.
      + The reciprocal is $-3/2$. Multiplying by a negative factor reverses the sign.]

    #solution([2.4])[+ Multiply both groups by twelve to obtain $(9-2)/(4+6)=7/10$.
      + The first gives $2/3 div 2=1/3$. The second gives $1/2 div 3/8=4/3$. Halving the divisor doubles the quotient.
      + Both groups are zero, so the division is undefined. A zero numerator gives zero only when the denominator is non-zero.]

    #solution([2.5])[+ The mixture totals $6/4+3/4=9/4$ litres. The tomato fraction is $3/4 div 9/4=1/3$.
      + Two thirds remain, including $2/3 times 3/4=1/2$ litre of tomato juice.
      + The available volume is $2/3 times 9/4=3/2$ litres. It fills $3/2 div 2/5=15/4$ bowls, so three are full. The excess is $3/2-6/5=3/10$ litre. The check is $3/4+6/5+3/10=9/4$ litres.]

    // Section 3
    #block(breakable: false)[
      #solution([3.1])[+ The expansion is $5+0/10+7/100+3/1000$.
      + Counting thousandths gives $5037<5070<5073<5700$, hence $5.037<5.070<5.073<5.7$.
      + Divide the interval into ten equal steps. The third mark after $5.07$ is $5.073$ and the fifth is $5.075$.]
    ]

    #block(breakable: false)[
      #solution([3.2])[+ The count is $4080+735-1600=3215$, giving $3.215$.
      + The product is $(45 times 6)/(1000 times 10)=270/10000=0.027$.
      + In millilitres the quotient is $1200 div 75=16$. Indeed $16 times 0.075=1.2$.]
    ]

    #block(breakable: false)[
      #solution([3.3])[+ The first reduces to $1/4$. The last denominator is $5^3$. Both terminate. The middle denominator retains a factor three.
      + Starting with two, the successive remainders are $6,4,5,1,3,2$. The quotient digits give $0.overline(285714)$.
      + For $x=0.2 overline(45)$, subtract $10x$ from $1000x$. This gives $990x=245-2=243$, so $x=243/990=27/110$.]
    ]

    #block(breakable: false)[
      #solution([3.4])[+ The squares are $1.999396$ and $2.002225$, on opposite sides of two.
      + Any finite list of digits after the point can be followed by zeros to give a rational number with those same initial digits.
      + An even numerator alone is possible, as in $2/3$. From $a^2=2b^2$ write $a=2k$. Then $b^2=2k^2$, so $b$ is also even. This contradicts lowest terms.]
    ]

    #block(breakable: false)[
      #solution([3.5])[+ The square root is $4$ in $NN$. The integer $-7$ first occurs in $ZZ$. The recurring decimal is $12/99$ in $QQ$. The irrational number $pi$ first occurs in $RR$.
      + Reflecting $1.4<sqrt(2)<1.5$ gives $-3/2 < -sqrt(2)<-1.4$.
      + The rational $1.41$ and the irrational $sqrt(2)$ both work. In particular $1.4^2=1.96<2<2.0164=1.42^2$.]
    ]

  ]
]
