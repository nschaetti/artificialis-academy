#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3
#import "../../../../../template/theme.typ"
#with-margin-notes(enabled: false)[
  #h1(new-page: false, numbered: false)[Solutions to Exercises]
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

    // Section 4
    #block(breakable: false)[
      #solution([4.1])[+ Divide both counts by $18$ to obtain $2:3$. Pear pastries form $3/5$ of the total.
      + Each of the five parts contains $125/5=25$. Bake $50$ apple and $75$ pear pastries.
      + The new ratio is $46:64=23:32$. Since $23 times 3=69$ and $32 times 2=64$, this differs from $2:3$.]
    ]

    #block(breakable: false)[
      #solution([4.2])[+ The total time is $80/60=4/3$ hours. The overall average is $24 div (4/3)=18$ km/h. The moving time is one hour, giving $24$ km/h.
      + Divide $18 000$ metres by $3600$ seconds to obtain $5$ m/s.
      + The prices are $2.25/0.45=5$ and $3.45/0.75=4.60$ CHF/L. The larger bottle saves CHF 0.40 per litre.]
    ]

    #block(breakable: false)[
      #solution([4.3])[+ The rate is $15/6=2.5$ jars per minute. Under the four times write $0$, $5$, $15$ and $25$ jars.
      + For $t$ minutes, $15/6=42/t$, hence $15t=252$. This gives $16.8$ minutes, or $16$ minutes $48$ seconds.
      + Fifteen jars take ten minutes including cleaning. Thirty take sixteen minutes, less than twice ten. The cleaning time stays fixed.]
    ]

    #block(breakable: false)[
      #solution([4.4])[+ The times are $180/6=30$, $180/9=20$ and $180/15=12$ minutes. Flow times time always gives $180$ litres.
      + Without the leak the rate is $180/24=7.5$ L/min.
      + At incoming rates of six and nine the net rates are five and eight. Times are $36$ and $22.5$ minutes. The products with incoming flow are $216$ and $202.5$, so they differ. Time is inversely proportional to the net flow when it is positive.]
    ]

    #block(breakable: false)[
      #solution([4.5])[+ One centimetre represents five metres. The field measures $30$ m by $20$ m, giving $600$ square metres.
      + Each drawn length doubles. The new area is $12 times 8=96$ square centimetres, four times the original $24$.
      + The total is $60 times 250=15 000$ mL, or $15$ L. Nine parts make the drink. Concentrate accounts for $15 times 2/9=10/3$ L and water for $15 times 7/9=35/3$ L. Together they give $45/3=15$ L.]
    ]

    // Section 5
    #block(breakable: false)[
      #solution([5.1])[+ Multiplying the decimal values by one hundred gives $35%$, $0.8%$ and $135%$.
      + $2.5/100=0.025=25/1000=1/40$.
      + The count is $1.4 times 250=350$. The extra $100$ items represent $40%$ of the target.]
    ]

    #block(breakable: false)[
      #solution([5.2])[+ Divide $48$ by $0.30$ to obtain $160$.
      + Scale the green count by $45/30$. This gives $48 times 3/2=72$ blue counters.
      + There are $160-48-72=40$ red counters among $112$ non-green counters. The fraction is $40/112=5/14$, giving $(250/7)%$, or $35 thin 5/7 %$.]
    ]

    #block(breakable: false)[
      #solution([5.3])[+ The gain is CHF 12. The relative increase is $12/80=15%$.
      + The price becomes CHF $92 times 0.85=78.20$. The overall factor is $1.15 times 0.85=0.9775$, giving a fall of $2.25%$.
      + Use $80/92=20/23$, the reciprocal of the original factor $23/20$.]
    ]

    #block(breakable: false)[
      #solution([5.4])[+ The spring share is $60/300=20%$ and the autumn share is $75/250=30%$.
      + The gap is ten percentage points. Relative to the spring share the increase is $10/20=50%$.
      + The count rose by $15/60=25%$. A precise headline is “Share of survey respondents using audiobooks rises from 20% to 30%”. The surveys alone do not establish the change among all library users.]
    ]

    #block(breakable: false)[
      #solution([5.5])[+ The discounted price is CHF $300 times 0.80=240$. Tax adds CHF 12, giving CHF 252.
      + The combined factor is $0.80 times 1.05=0.84$. The marked price is CHF $189 div 0.84=225$.
      + Simple interest adds CHF 50 twice, giving CHF 1100. Compounding gives CHF $1000 times 1.05 times 1.05=1102.50$. The extra CHF 2.50 is the second year’s interest on the first year’s CHF 50.]
    ]

    // Section 6
    #block(breakable: false)[
      #solution([6.1])[
      + The values are $81$, $64$ and $12$.
      + The first gives $16-8=8$. The second gives $-16+8=-8$.
      + There are $5^3=125$ unit cubes. Doubling the side gives $10^3=1000$, eight times as many.
      ]
    ]

    #block(breakable: false)[
      #solution([6.2])[
      + The exponent becomes $3 times 2+2-5=3$, giving $343$.
      + Combine bases to get $(8/4)^4=16$.
      + The full product contains two extra terms of $3 times 4$. The left side is $49$, the proposed right side $25$.
      ]
    ]

    #block(breakable: false)[
      #solution([6.3])[
      + The base is non-zero. The results are one and $(5/3)^2=25/9$.
      + Subtracting gives $-4-(-6)=2$, so the result is four.
      + Three factors of zero give zero. Taking the reciprocal would divide by zero.
      ]
    ]

    #block(breakable: false)[
      #solution([6.4])[
      + The first is $sqrt(49 times 3)=7 sqrt(3)$. The second is $-6$ because $(-6)^3=-216$.
      + The fourth root of $81$ is three, giving $3^(-3)=1/27$. A negative base has no real fourth root.
      + Since $6.7^2=44.89$ and $6.75^2=45.5625$, the root lies between $6.7$ and the midpoint. It rounds to $6.7$.
      ]
    ]

    #block(breakable: false)[
      #solution([6.5])[
      + The duration is $3.2 times 10^(-5)$ s.
      + Divide $1.6$ by $3.2 times 10^(-5)$ to get $0.5 times 10^5=5 times 10^4$ pulses.
      + Express the first duration as $32 times 10^(-6)$ s. It is four times the second.
      ]
    ]

    // Section 7
    #block(breakable: false)[
      #solution([7.1])[
      + The count is exactly $24$. The mass step is $0.01$ kg, or ten grams.
      + Divide $1200$ g by $24$ to get $50$ g per bottle. Individual masses can differ and the total was rounded.
      + The final reading converts to $17+273.15=290.15$ K. The difference between the two readings is six kelvins because the offset cancels.
      ]
    ]

    #block(breakable: false)[
      #solution([7.2])[
      + Convert to $72 000$ metres per $3600$ seconds, giving $20$ m/s.
      + The area is $0.045 times 100^2=450$ square centimetres. The volume is $0.045 times 1000=45$ litres.
      + Dividing yields metres per second squared. Multiply speed by time to recover metres.
      ]
    ]

    #block(breakable: false)[
      #solution([7.3])[
      + The first result is $0.00996$. The second is $0.010$.
      + Write $3.075 times 10^5$ and round the tie upwards to $3.08 times 10^5$.
      + Four buses carry $168$ people. The one remaining passenger requires a fifth bus.
      ]
    ]

    #block(breakable: false)[
      #solution([7.4])[
      + The signed error is $-1.4$ g. The absolute error is $1.4$ g, giving $1.4/50=0.028=2.8%$.
      + The reading $m$ in grams satisfies $48.55<=m<48.65$.
      + No. The reference lies outside the rounding interval. The discrepancy exceeds half a display step.
      ]
    ]

    #block(breakable: false)[
      #solution([7.5])[
      + The nominal product is $0.96$ square metres, about one square metre. The area lies from $1.15 times 0.75=0.8625$ up to but excluding $1.25 times 0.85=1.0625$ square metres.
      + No. For instance $1.24 times 0.84=1.0416$ exceeds one and both lengths round as stated.
      + Report about one square metre and give the bounds when deciding how much paint to buy. The extra zeros suggest unsupported precision.
      ]
    ]

    #block(breakable: false)[
      #solution([7.6])[
      + The panel reading is $792$ mm with half-step $0.5$ mm, so $791.5 <= P < 792.5$. The opening reading is $800$ mm with half-step $5$ mm, so $795 <= O < 805$.
      + The clearance $O-P$ is strictly greater than $795-792.5=2.5$ mm and strictly less than $805-791.5=13.5$ mm. The lower limit would require the excluded panel width, and the upper limit would require the excluded opening width.
      + The widths $O=795$ mm and $P=792.4$ mm are consistent with the readings and give $2.6$ mm of clearance. The required $3$ mm is therefore possible but cannot be guaranteed.
      ]
    ]

  ]
]
