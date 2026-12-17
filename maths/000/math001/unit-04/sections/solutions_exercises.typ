#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises]
  #set par(leading: 0.43em)
  #show enum: set enum(spacing: 0.18em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([1.1])[
        + The equation is $6+2g=12+g$, with $g$ a non-negative whole number.
        + The price pairs in francs are $(16,17)$, $(18,18)$ and $(20,19)$. Six games cost CHF 18 on either pass.
        + Each further game increases the first price by one franc more than the second. The difference increases by one each time, so it reaches zero only once.
      ]
    ]

    #block(breakable: false)[
      #solution([1.2])[
        + In order the products are $8,3,0,-1,0,3$. The set is ${-1,3}$.
        + Subtracting three gives $(x-3)(x+1)=0$. Only $3$ and $-1$ can make a factor zero. There are no further solutions.
        + A count excludes $-1$, leaving ${3}$. With at most two objects the set is $emptyset$.
      ]
    ]

    #block(breakable: false)[
      #solution([1.3])[
        + The equal loads give $4m+6=2m+20$.
        + Remove two bags from each pan to get $2m+6=20$. Remove six grams from each to get $2m=14$. Halve each load to obtain $m=7$.
        + Double both sides, add six, then add $2m$ to both sides. Each original pan holds $34$ grams.
      ]
    ]

    #block(breakable: false)[
      #solution([1.4])[
        + The candidates are five and $-1$. At $-1$ the original left side is $-3$. Only five works.
        + Division excludes $-2$. Both $-2$ and four make the original product zero, giving ${-2,4}$.
        + Lea can reject $-1$ by testing it. Sam’s only remaining candidate passes. The discarded case must be examined separately.
      ]
    ]

    #block(breakable: false)[
      #solution([1.5])[
        + Exclude $-3$. The numerator is $(x+3)(x-3)$, so all remaining reals work. This is an identity.
        + Exclude $-3$. The reduced equation $x-3=-6$ gives only $-3$. Thus $S=emptyset$, a contradiction.
        + Exclude $-3$. Only three solves $x-3=0$, giving $S={3}$. This is a conditional equation.
      ]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.1])[
        + Add seven to obtain $x=-5$. The check is $-5-7=-12$.
        + Divide by $-6$ to obtain $y=-5/2$. The check is $(-6)(-5/2)=15$.
        + Multiply by $-3$ to obtain $z=24$. The check is $24/(-3)=-8$.
      ]
    ]

    #block(breakable: false)[
      #solution([2.2])[
        + For $n$ parts, $18+6n=30+4n$ gives $2n=12$, so $n=6$.
        + Both cost CHF 54. At seven parts the prices are CHF 60 and CHF 58. The first price rises two francs faster per part.
        + With equal rates the CHF 12 gap remains. If both fixed fees are CHF 18 as well, every allowed order gives equal bills.
      ]
    ]

    #block(breakable: false)[
      #solution([2.3])[
        + Four copies give $4(2x-1)=3x+11$. Thus $8x-4=3x+11$, giving $5x=15$ and $x=3$.
        + Expansion gives $12x-6-4x+2=3x+11$. The second product contributes $+2$. Collecting gives the same $8x-4=3x+11$ and $x=3$.
        + At three both sides equal twenty. At $1/2$ the left side vanishes but the right side is $25/2$.
      ]
    ]

    #block(breakable: false)[
      #solution([2.4])[
        + Since $0.8=4/5$, use the least common multiple of four, six and five, which is sixty.
        + We obtain $15(x+2)-10(x-1)=48$. Thus $5x+40=48$ and $x=8/5$.
        + The fractions give $9/10$ and $1/10$, leaving $8/10=0.8$. The decimal $1.6$ equals $8/5$ exactly.
      ]
    ]

    #block(breakable: false)[
      #solution([2.5])[
        + Exclude two. Then $4t-3=5t-10$, so $t=7$. Check $25/5=5$.
        + Now $4t-8=5t-10$ gives $t=2$. It is excluded, so there is no solution.
        + Use four. For every $t != 2$ the numerator is $4(t-2)$, so the quotient is four.
      ]
    ]
  ]
  #pagebreak(weak: true)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([3.1])[
        + The fee $f$ is in francs per delivery and $r$ in francs per kilogram. The bill is $4.50+1.80(2.5)=9$ francs.
        + For $r != 0$, $m=(C-f)/r$. We get $7.20/1.80=4$ kg.
        + Each costs CHF 8.10, giving CHF 16.20 in total. The extra CHF 4.50 is a second delivery fee.
      ]
    ]

    #block(breakable: false)[
      #solution([3.2])[
        + The dimensions are $w+2b$ and $h+2b$. Thus $A=(w+2b)(h+2b)$ and $h=A/(w+2b)-2b$ for $w+2b != 0$.
        + We get $h=1200/30-4=36$ cm. The outside measures $30$ cm by $40$ cm.
        + Since $A=(s+2b)^2$, take the positive outer length. Then $s=sqrt(A)-2b$. We need $sqrt(A)>2b$, or $A>4b^2$.
      ]
    ]

    #block(breakable: false)[
      #solution([3.3])[
        + A takes $0.1$ minute per label throughout. B has ratios $0.15$, $0.125$ and $0.1125$, so direct proportion fails.
        + The rules $T_A=N/10$ and $T_B=2+N/10$ fit. They predict $20$ and $22$ minutes respectively.
        + Printing alone takes $200/r$ minutes. With the delay, $r T=200+2r$ varies, so total time is no longer inversely proportional to rate.
      ]
    ]

    #block(breakable: false)[
      #solution([3.4])[
        + Let $n$ count participants. Two notebooks cost CHF 9.60, so $12+9.60n=150$.
        + We get $n=138/9.60=14.375$. Fourteen cost CHF 146.40. Fifteen cost CHF 156, exceeding the budget.
        + CHF 138 buys five packs, since six cost CHF 144 before delivery. The $25$ notebooks supply twelve people with one notebook left.
      ]
    ]

    #block(breakable: false)[
      #solution([3.5])[
        + Assume constant flows and no other losses. The net gain is five litres per minute, so $V=36+5t$ litres.
        + From $36+5t=100$ we get $t=64/5=12.8$ minutes, or twelve minutes and $48$ seconds.
        + The full tank holds $100$ litres. Inflow adds $120$ litres and the outlet removes $45$. The excess is $36+120-45-100=11$ litres, which overflows.
      ]
    ]
  ]
  #pagebreak(weak: true)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([4.1])[
        + We have $x+y=12$. Each integer $x$ from zero to twelve fixes $y=12-x$, giving thirteen pairs.
        + We have $2x+5y=39$. Subtract twice the count to get $3y=15$, so $(x,y)=(7,5)$.
        + This would require $3y=16$. There is no whole number of five-franc coins that works.
      ]
    ]

    #block(breakable: false)[
      #solution([4.2])[
        + We get $12-8y-3y=23$, so $y=-1$ and $x=5$. Check $5=3+2$ and $20+3=23$.
        + Subtract four times $x+2y=3$ from $4x-3y=23$. Again $-11y=11$, giving $(5,-1)$.
        + The factor four must multiply both terms. Thus $4x=4(3-2y)=12-8y$.
      ]
    ]

    #block(breakable: false)[
      #solution([4.3])[
        + Multiply by three and two respectively. Adding gives $19x=38$, so $x=2$. Then $6+4y=2$ gives $y=-1$.
        + Five times the first less three times the second gives $38y=10-48=-38$. With $(2,-1)$ the left sides are $6-4=2$ and $10+6=16$.
        + The equation leaves $y$ free. For example $(2,0)$ satisfies it but gives $6$ in the first equation.
      ]
    ]

    #block(breakable: false)[
      #solution([4.4])[
        + The second doubles the first. The lines coincide, with all pairs $(t,2t-4)$ for real $t$.
        + Subtract twice the first to get $0=1$. The lines are parallel and distinct, with no common pair.
        + Add twice the first to get $8x=16$, so $x=2$. The lines intersect only at $(2,0)$.
      ]
    ]

    #block(breakable: false)[
      #solution([4.5])[
        + Let $b$ be the boat speed in still water and $c$ the current speed in km/h. Then $b+c=18$ and $b-c=18/1.5=12$.
        + Adding gives $2b=30$, so $b=15$ and $c=3$ km/h. The distances are $18(1)$ and $12(1.5)$ km, both $18$ km.
        + The boat moved for $1.25$ hours upstream. Now $b-c=14.4$ and $b+c=18$, giving $b=16.2$ and $c=1.8$ km/h.
      ]
    ]
  ]
  #pagebreak(weak: true)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([5.1])[
        + Expanding gives $x^2-3x-4=2x+2$. Thus $x^2-5x-6=0$ with coefficients $1,-5,-6$.
        + Division gives $x-4=2$, hence $x=6$, but requires $x!=-1$.
        + We get $(x+1)(x-6)=0$. At $-1$ both sides vanish. At six both sides equal fourteen.
      ]
    ]

    #block(breakable: false)[
      #solution([5.2])[
        + The middle terms $9x-2x$ combine to give $7x$. The other terms are $6x^2$ and $-3$.
        + Setting the factors equal to zero gives $1/3$ and $-3/2$.
        + Now $6x^2+7x=0$, so $x(6x+7)=0$. We obtain zero and $-7/6$. We are finding where the polynomial takes a different value.
      ]
    ]

    #block(breakable: false)[
      #solution([5.3])[
        + We need $(t-5)^2=2$. Both $5 plus.minus sqrt(2)$ lie in the permitted range.
        + The subtracted square term is non-negative and vanishes at $t=5$, giving a maximum of twelve.
        + The distance from five must be positive and at most five. Thus $-63<=k<12$. At $-63$ the times are zero and ten. At twelve only five works.
      ]
    ]

    #block(breakable: false)[
      #solution([5.4])[
        + We have $x^2-5x=-1/2$. Adding $25/4$ gives $(x-5/2)^2=23/4$.
        + The roots are $(5 plus.minus sqrt(23))/2$. Their midpoint is $5/2$.
        + $Delta=100-8=92$. The formula gives $(10 plus.minus 2sqrt(23))/4$, the same pair.
      ]
    ]

    #block(breakable: false)[
      #solution([5.5])[
        + $Delta=6^2-4(3)c=36-12c$.
        + Setting $Delta=0$ gives $c=3$. The equation is $3(x+1)^2=0$, with repeated root $-1$.
        + At $-1$ the roots are $(-6 plus.minus sqrt(48))/6=-1 plus.minus (2sqrt(3))/3$. At four the discriminant is $-12$, so there are no real roots.
      ]
    ]

    #block(breakable: false)[
      #solution([5.6])[
        + We get $h=25-5(t-2)^2$, with maximum height $25$ metres at two seconds.
        + $(t-2)^2=1$ gives one second on ascent and three seconds on descent.
        + Setting $h=0$ gives $t=2 plus.minus sqrt(5)$. Landing occurs at about $4.24$ seconds. The negative root lies before launch, outside the model.
      ]
    ]
  ]
  #pagebreak(weak: true)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([6.1])[
        + Acceptance requires $0<m<=12$. The fee threshold is $m>8$.
        + The interval is $(8,12]$. Shade from an open circle at eight to a filled circle at twelve.
        + No. Both $7.9$ and $8.1$ display eight. Only the latter incurs the fee.
      ]
    ]

    #block(breakable: false)[
      #solution([6.2])[
        + Shade left from a filled point at two for $A$. For $B$ join open points at $-1$ and five. Its integers are $0,1,2,3,4$.
        + The overlap is $(-1,2]$. Together they cover $(-infinity,5)$.
        + The set is $(-infinity,-1]$. Minus one belongs to $A$ and is excluded from $B$.
      ]
    ]

    #block(breakable: false)[
      #solution([6.3])[
        + The last step divides by a negative number. Reflection reverses the order.
        + We get $x>=-2$. The tests give $14<=9$ (false), $11<=11$ (true) and $5<=15$ (true).
        + Add $3x$ and subtract fifteen to obtain $-10<=5x$. Thus $-2<=x$.
      ]
    ]

    #block(breakable: false)[
      #solution([6.4])[
        + From $56+7.50n<=200$ we get $n<=19.2$. Nineteen cost CHF 198.50 and twenty cost CHF 206.
        + Intersect with $n>=16$ and keep integers. The counts are $16,17,18,19$.
        + CHF 144 buys four packs, enough for sixteen. A fifth pack costs more than the remaining CHF 24. Only sixteen is feasible.
      ]
    ]

    #block(breakable: false)[
      #solution([6.5])[
        + Multiply by two and subtract five to get $-9< -3x<=9$. Divide by $-3$ to get $3>x>=-3$, or $[-3,3)$.
        + The rejected set is $(-infinity,-3) union [3,infinity)$.
        + The distance condition gives $[-1,3]$. Intersecting gives $[-1,3)$.
      ]
    ]

    #block(breakable: false)[
      #solution([6.6])[
        + We need $x^2-14x+40<=0$, or $(x-4)(x-10)<=0$. The signs are positive, negative, positive across the three regions. Both zeros qualify, giving $[4,10]$.
        + The area is $49-(x-7)^2$. Thus $(x-7)^2<=9$, or $abs(x-7)<=3$.
        + The set is $(0,4) union (10,14)$. Zero and fourteen give zero area. Four and ten give exactly forty.
      ]
    ]
  ]
  #pagebreak(weak: true)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([7.1])[
        + Each centimetre represents two metres. The bed is six metres by four metres, with area $24$ m². Both lengths scale by $200$, so an area in square centimetres scales by $200^2$.
        + The nominal requirement is $24/1.5=16$ bags. Allowing an extra tenth gives $17.6$ bags. Order eighteen.
        + Pooling requires $5(17.6)=88$ bags. Separate rounding gives $90$. If contents can be shared, the saving is two bags, or CHF 17.
      ]
    ]

    #block(breakable: false)[
      #solution([7.2])[
        + Let $s+r=120$ and $15s+9r=1530$. Subtract nine times the count equation to get $6s=450$. There are $75$ standard and $45$ reduced tickets. They total $120$ and bring in $1125+405=1530$ francs.
        + After the percentage charge the organiser keeps $0.88(1530)=1346.40$ francs. Subtract rent to leave CHF 696.40.
        + With $s$ standard tickets the balance is $0.88(1080+6s)-650$. Require $5.28s>=399.60$, so $s>=75.68$ approximately. At $75$ the balance is CHF 696.40. At $76$ it is CHF 701.68. Thus $76$ is the minimum.
      ]
    ]

    #block(breakable: false)[
      #solution([7.3])[
        + Seven days contain $7(24)(60)(60)=604800$ seconds. The readings occur from zero through $604785$ seconds. There are $40320$ readings using $40320(2400)=9.6768 times 10^7$ bytes.
        + Usable space is $1.08 times 10^8$ bytes, enough for $45000$ readings. A day uses $5760$ readings. Seven days fit but eight require $46080$. The maximum is seven.
        + At thirty seconds there are $2880$ readings per day. Fifteen days need $43200$ readings and sixteen need $46080$. The new maximum is fifteen, exceeding twice seven because partial days were discarded.
      ]
    ]

    #block(breakable: false)[
      #solution([7.4])[
        + The outside length is $14-x$. Inside, both dimensions lose two metres. Thus $A=(x-2)(12-x)=-x^2+14x-24$, with $2<x<12$.
        + We need $x^2-14x+45<=0$, or $(x-5)(x-9)<=0$. Thus $5<=x<=9$. At either end the inside dimensions are three and seven metres.
        + Completing the square gives $A=25-(x-7)^2$. Its maximum is $25$ m² at $x=7$. No rectangle under these conditions can give $26$ m².
      ]
    ]

    #block(breakable: false)[
      #solution([7.5])[
        + The rates are two and $1.5$ boxes per minute. Even together from the start they would need $240/3.5=480/7$ minutes, about $68.6$ minutes.
        + A completes thirty boxes alone. The remaining $210$ need $210/3.5=60$ minutes together. They finish at 10:15. A completes $2(75)=150$ and B completes $1.5(60)=90$.
        + By 10:15 A still completes $150$, but B works only fifty minutes and finishes $75$. Fifteen boxes remain, so the deadline is missed.
      ]
    ]

    #block(breakable: false)[
      #solution([7.6])[
        + The exact lower bound is $sqrt(18)=3sqrt(2)$ m, about $4.243$ m. Four metres gives only $16$ m². The first permitted side is $4.25$ m, giving $18.0625$ m².
        + At $4.25$ m the perimeter is $17$ m, so nine strips cost CHF 81. Soil costs $6(18.0625)=108.375$ francs. Rounding the total to the nearest cent gives about CHF 189.38. Proceed at $4.25$ m. At $4.5$ m nine strips and soil cost CHF 202.50, over budget.
        + Each side requires three strips, so twelve cost CHF 108. Even the smallest acceptable bed now costs about CHF 216.38. Increasing the side cannot reduce either cost. No permitted bed fits the budget.
      ]
    ]
  ]
]
