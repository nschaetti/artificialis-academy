#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[The increments are $2-0$, $7-2$, $7-7$ and $10-7$, giving 2, 5, 0 and 3 mm. The two hours from 13:00 to 15:00 contribute $7-2=5$ mm. The unchanged reading in the third hour indicates no rainfall.]

    #solution([1.2])[The elapsed time is 140 s. The mass is $450 dot 140=63000$ g, or 63 kg. On the requested axes the horizontal line is at $0.45 dot 60=27$ kg/min from time zero to $140/60=7/3$ min. The rectangle has area $27 dot 7/3=63$ kg.]

    #solution([1.3])[Take east as positive. Draw horizontal segments at 3, 0 and $-2$ m/s over the time intervals 0–40, 40–50 and 50–80 seconds. The signed displacement is $120+0-60=60$ m east. For distance reflect only the final rectangle above the axis, giving $120+60=180$ m.]

    #solution([1.4])[The widths are 1, 2 and 3 minutes. The left sum is $2 dot 1+4 dot 2+5 dot 3=25$ L. The right sum is $4 dot 1+5 dot 2+9 dot 3=41$ L. A common width of 2 gives 22 L for the left sum. It gives too much weight to the lowest rate and too little to the highest starting rate.]

    #solution([1.5])[The two sums are $sum_(j=0)^4 (2j+3)^2$ and $sum_(k=1)^5 (2k+1)^2$. Expanding the second gives $4S_2(5)+4S_1(5)+5$. Substitution yields $4 dot 55+4 dot 15+5=285$.]

    #solution([1.6])[At $n=2$ the left side is $4+9=13$ and the proposed right side is $1+4+1=6$. The shifted sum contains the squares from 2 to $n+1$. Subtracting the original sum cancels the squares from 2 to $n$, leaving $(n+1)^2-1=n^2+2n$.]

    #solution([1.7])[The sampling times are 0.5, 1.5, 2.5 and 3.5 minutes. Each width is 1 minute, so the estimate is $0.25+2.25+6.25+12.25=21$ L. This is $1/3$ L low. The mean of the endpoint estimates is $(14+30)/2=22$ L. Sampling the middle time differs from averaging the two heights on this curved graph.]

    #solution([1.8])[The width is $3/n$ and the right heights are $6k/n+1$. Hence $U_n=18/n^2 S_1(n)+3=12+9/n$ metres. The gap is $(3/n)(7-1)=18/n$ metres. Thus $L_n=12-9/n$. Both tend to 12, so the distance is 12 m.]

    #solution([1.9])[Both pumps start at 0 and finish at 16 L/min. The first graph forms a triangle of area $4 dot 16/2=32$ L. The second supplies $64/3$ L. Even before calculation, $4t-t^2=t(4-t)>0$ for $0<t<4$, so the first pump delivers more throughout the interior of the interval.]
  ]
]
