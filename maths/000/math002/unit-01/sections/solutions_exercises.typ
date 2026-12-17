#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([1.1])[The intervals in minutes are $0<t<=30$, $30<t<=60$, $60<t<=90$ and $90<t<=120$. They give CHF 6, 12, 18 and 24 in order. CHF 18 requires more than 60 and at most 90 minutes. Every price is a multiple of 6, ruling out 15. A CHF 12 ticket places the time in the second interval. Both 31 and 60 minutes fit.]
    ]

    #block(breakable: false)[
      #solution([1.2])[Both $-1$ and 1 point to both $-1$ and 1. Zero points only to zero. The first relation fails uniqueness. With $y>=0$, the outputs in input order are 1, 0, 1. This gives a function with range ${0,1}$. Reversing gives two arrows leaving 1, so the reverse fails uniqueness.]
    ]

    #block(breakable: false)[
      #solution([1.3])[Substitution gives $3(4)+4=16$ and $0$. Expanding gives $3(t+1)^2-2(t+1)=3t^2+4t+1$. The other expression is $3t^2-2t+1$. They differ by $6t$, so agree only at zero. Finally $4k+4=24$ gives $k=5$.]
    ]

    #block(breakable: false)[
      #solution([1.4])[For $a$ we need $5-2x>=0$, so $x<=5/2$. The endpoint gives zero. For $b$ the root must be positive, so $x<5/2$. For $c$ use $x<=5/2$ and remove $-1$ because of division by zero. For $d$ all real inputs except $-1$ work. Cancelling gives $x-1$ only on that domain.]
    ]

    #block(breakable: false)[
      #solution([1.5])[Since twice the sum of the sides is 20, the length is $10-w$ and the area is $w(10-w)$. Both lengths are positive for $0<w<10$. For widths 1 through 9 the areas in square centimetres are 9, 16, 21, 24, 25, 24, 21, 16, 9. The range is ${9,16,21,24,25}$. Area 16 allows widths 2 and 8, so it fails to determine width.]
    ]

    #block(breakable: false)[
      #solution([1.6])[One rule charges CHF 3 per extra bag on top of CHF 4. Another caps the total at CHF 10. Plot $(0,4)$, $(1,7)$ and $(2,10)$ for both. Add $(3,13)$ for the first and $(3,10)$ for the second. A fixed increment of CHF 3 through the third bag justifies 13. Both can use ${4,7,10,13}$ as codomain. The first reaches all four values and the second reaches only 4, 7 and 10.]
    ]

    #block(breakable: false)[
      #solution([2.1])[The route goes from II to I across $(0,2)$, then from I to IV across $(2,0)$. The fourth corner is $D=(-3,-1)$ in III. The sides measure 5 and 3 units. The perimeter is $2(5+3)=16$ units, or 800 metres.]
    ]

    #block(breakable: false)[
      #solution([2.2])[Plot $(0,80)$, $(4,68)$, $(8,60)$ and $(12,56)$ with time in minutes across and temperature in degrees Celsius up. You can start the labelled vertical scale at 52. Halfway between 68 and 60 is 64 degrees. A second path connects the readings via $(6,62)$, giving a steeper fall from 4 to 6 and a gentler fall from 6 to 8.]
    ]

    #block(breakable: false)[
      #solution([2.3])[The line $x=1$ misses the plot and $x=2$ meets two points. Move $(2,3)$ to $(1,3)$ to obtain $f(1)=3$, or move $(2,-1)$ to $(1,-1)$ to obtain $f(1)=-1$. In each case all four inputs have one height.]
    ]

    #block(breakable: false)[
      #solution([2.4])[Horizontal intercepts are $(-4,0)$, $(0,0)$ and $(4,0)$. The origin is also the vertical intercept. Positive values occur for $-4<x<0$ and $4<x<=5$. The graph rises from $-4$ to $-2$ and 3 to 5, falls from $-2$ to 2 and is level from 2 to 3. The maximum is 4 at $-2$, the minimum $-2$ throughout $2<=x<=3$. Height 2 occurs at $-3,-1,5$.]
    ]

    #block(breakable: false)[
      #solution([2.5])[Join $(0,1)$ to $(6,13)$ and $(0,10)$ to $(6,4)$. The crossing is $(3,7)$ since $2(3)+1=10-3=7$. The first graph is lower for $0<=x<3$, and at least as high for $3<=x<=6$. The smaller window shows only the first ordering and hides the crossing.]
    ]

    #block(breakable: false)[
      #solution([2.6])[The intersections are near $(-2.3,5.3)$ and $(1.3,1.7)$. Subtract the line height from the curve height to get $x^2+x-3$. At 1.3 and 1.4 this gives $-0.01$ and 0.36. At $-2.4$ and $-2.3$ it gives 0.36 and $-0.01$. The curve lies below the line between the roots, as a check at zero confirms. The exact interval is $(-1-sqrt(13))/2 < x < (-1+sqrt(13))/2$.]
    ]

    #block(breakable: false)[
      #solution([2.7])[The solid line reaches 400 m at minutes 6 and 10. It lies above the dashed line for $6<t<10$, a duration of 4 minutes. The boats could lie in opposite directions from the jetty. Equal distances leave their positions undetermined.]
    ]

    #block(breakable: false)[
      #solution([2.8])[The first distance is constant at 300 m from minute 3 to minute 5. The second is 400 m throughout. The second boat could follow an arc of a circle centred on the jetty. Recording its direction from the jetty throughout the trip as well as its distance would determine its position over time.]
    ]

    #block(breakable: false)[
      #solution([3.1])[The slope is $(32-17)/(8-3)=3$ francs per kilometre. The fixed fee is $17-3(3)=8$ francs. Join $(0,8)$ to $(10,38)$ and $(0,0)$ to $(10,30)$. The rules $3x+8$ and $3x$ differ by 8 everywhere, so their lines are parallel.]
    ]

    #block(breakable: false)[
      #solution([3.2])[Completing the square gives $-2(x-2)^2+18$. Solving $(x-2)^2=9$ gives roots $-1$ and 5, so $f(x)=-2(x+1)(x-5)$. Draw a downward parabola with maximum $(2,18)$ through $(0,10)$. Its range is $y<=18$. From $-2x(x-4)>=0$ we get $0<=x<=4$.]
    ]

    #block(breakable: false)[
      #solution([3.3])[The third side is $20-2x$, so $0<x<10$. Area is $20x-2x^2=50-2(x-5)^2$. The maximum is 50 square metres at width 5 m and length 10 m. For 48 we need $(x-5)^2=1$, giving widths 4 m and 6 m.]
    ]

    #block(breakable: false)[
      #solution([3.4])[Degree 4 and leading coefficient 1 give two rising ends. The graph touches at $-3$, crosses at 1 and 4, and passes through $(0,36)$. It is negative only for $1<x<4$. Negation reverses the signs and turns both ends down. The zeros and multiplicities stay the same.]
    ]

    #block(breakable: false)[
      #solution([3.5])[Factor to get $((x-3)(x+3))/((x-3)(x+2))$. Exclude 3 and $-2$. Elsewhere $r(x)=1+1/(x+2)$. The hole is $(3,6/5)$ and the asymptotes are $x=-2$ and $y=1$. The intercepts are $(-3,0)$ and $(0,3/2)$. At 3 the original denominator is zero.]
    ]

    #block(breakable: false)[
      #solution([3.6])[For $u$, allow $x!=0$ and obtain all positive values. Solving $x^2=1/4$ gives $plus.minus 1/2$. For $v$, all real inputs are allowed and the range is non-negative. The cube root must be $plus.minus 2$, giving $x=plus.minus 8$. For $w$, require $x>=5$. Its range is non-negative and $x-5=16$ gives 21.]
    ]

    #block(breakable: false)[
      #solution([3.7])[The distances are $abs(x+2)$ and $abs(x-6)$. Squaring preserves their order since both are non-negative. The difference of squares is $16x-32$. It vanishes at 2 and is negative for $x<2$. At $-4$ the distances are 2 and 10. At 5 they are 7 and 1.]
    ]

    #block(breakable: false)[
      #solution([3.8])[Use $A(t)=4t$. For B use 3 on $0<t<=1$, 6 on $1<t<=2$ and 9 on $2<t<=3$. Draw the line from an open origin to $(3,12)$ and the three steps with closed right ends. Solve $4t>3$, $4t>6$ and $4t>9$ within the matching bands. The answers are $0.75<t<=1$, $1.5<t<=2$ and $2.25<t<=3$. At 1, 2 and 3 hours B costs 3, 6 and 9 against 4, 8 and 12.]
    ]

    #block(breakable: false)[
      #solution([4.1])[It increases strictly from 0 to 2 and decreases strictly from $-4$ to $-2$ and 2 to 5. Including the flat part extends the first non-increasing stretch to $-4<=x<=0$ and gives non-decrease for $-2<=x<=2$. The other non-increasing stretch is $2<=x<=5$. It is constant from $-2$ to 0. All endpoints are included.]
    ]

    #block(breakable: false)[
      #solution([4.2])[The difference is $(v-u)(6-u-v)$. For $u<v<=3$ the first factor is positive and $u+v<6$, so the function increases strictly. For $3<=u<v$ the sum exceeds 6, so it decreases strictly. The form $9-(x-3)^2$ confirms the peak at 3.]
    ]

    #block(breakable: false)[
      #solution([4.3])[The quotient $p$ is even since both powers are even and its domain is all real numbers. The domain of $q$ excludes only 0 and $q(-x)=-x+1/x=-q(x)$, so it is odd. The domain $x>=-1$ of $r$ contains 2 but excludes $-2$, giving neither. Expanding $s$ gives $x^2$, which is even only.]
    ]

    #block(breakable: false)[
      #solution([4.4])[The rule is $g(x)=6-3sqrt(x+2)$. The old origin moves to $(-2,6)$. At zero the height is $6-3sqrt(2)$. The equation $sqrt(x+2)=2$ gives $(2,0)$. The domain is $x>=-2$ and the range is $y<=6$.]
    ]

    #block(breakable: false)[
      #solution([4.5])[Use $(u,v) arrow.r (3-u,1-2v)$. Join $(-1,-1)$, $(2,5)$ and $(4,-3)$. The domain is $-1<=x<=4$ and the range is $-3<=y<=5$. The lines have equations $2x+1$ and $13-4x$, giving zeros $-1/2$ and $13/4$. At $x=-1/2$ the argument is 3.5. The original rising segment gives $p(3.5)=0.5$, so the new height is zero.]
    ]

    #block(breakable: false)[
      #solution([4.6])[Shifting first gives $f(x+4)$ and reflecting gives $f(4-x)$. The point goes to $(-2,5)$ and then $(2,5)$. Reflecting first and moving left gives $f(-(x+4))$ and the point ends at $(-6,5)$. Reflecting first and moving right by 4 gives $f(-(x-4))=f(4-x)$.]
    ]

    #block(breakable: false)[
      #solution([4.7])[Substitution gives $10=4a-2$, hence $a=3$. The zeros satisfy $(x-3)^2=2/3$, giving $3 plus.minus sqrt(2/3)$. Since $f(sqrt(3)(x-3))=3(x-3)^2$, compress horizontally by a factor $1/sqrt(3)$, move right by 3 and down by 2.]
    ]

    #block(breakable: false)[
      #solution([4.8])[The old time 0 becomes 7, so $h=7$. Old time 4 becomes $-1$, giving $7+4/b=-1$, hence $b=-1/2$. The old height 0 becomes 2, so $k=2$. From $4a+2=-6$ we get $a=-2$. Thus $g(x)=-2f((7-x)/2)+2$. At 3 the input is 2 and the output is $-6$. At 7 the input is 0 and the output is 0.]
    ]

    #block(breakable: false)[
      #solution([5.1])[The rules are $sqrt(5-x)+x-2$, $sqrt(5-x)-x+2$, $(x-2)sqrt(5-x)$ and $sqrt(5-x)/(x-2)$. All require $x<=5$. The quotient also excludes 2. Since $f(1)=2$ and $g(1)=-1$, the values are 1, 3, $-2$ and $-2$.]
    ]

    #block(breakable: false)[
      #solution([5.2])[Let $D(p)=0.8p$ and $V(p)=p-6$. Then $V(D(p))=0.8p-6$ gives 34 francs. The other order gives $D(V(p))=0.8p-4.8$, or 35.20 francs. Discounting first saves an extra 1.20 francs at every allowed price.]
    ]

    #block(breakable: false)[
      #solution([5.3])[$f(g(x))=x/(1-2x)$ excludes 0 from the inner rule and $1/2$ from the outer rule. The simplified expression hides the exclusion of 0. Also $g(f(x))=x-2$ excludes 2 from the inner rule. The inner output never vanishes. The simplified expression hides the exclusion of 2.]
    ]

    #block(breakable: false)[
      #solution([5.4])[Both 0 and 2 give 4. Remove 2 and the inverse sends 4 to 0, 7 to 1 and 9 to 3. Removing 0 instead changes only the image of 4, which then goes to 2.]
    ]

    #block(breakable: false)[
      #solution([5.5])[Emptying takes $120/8=15$ minutes. Thus $T(l)=(120-l)/8$ for $0<=l<=120$, with range $0<=t<=15$. There are 36 litres left after $84/8=10.5$ minutes. We have $T(L(t))=(120-(120-8t))/8=t$ and $L(T(l))=120-(120-l)=l$.]
    ]

    #block(breakable: false)[
      #solution([5.6])[The function increases from 0 to 9. Solving $x^2=9-y$ on the negative branch gives $f^(-1)(y)=-sqrt(9-y)$ for $0<=y<=9$. Draw the rising arc through $(-3,0),(-2,5),(0,9)$ and reflect it across $y=x$ to obtain the arc through $(0,-3),(5,-2),(9,0)$.

        #import "section02/graph.typ": graph
        #graph((-3,9,3),(-3,9,3),[$x$],[$y$],width:47mm,height:47mm,(path,dot,label)=>{
          let pts=range(-60,1).map(i => (i/20,9-(i/20)*(i/20)))
          path(((-3,-3),(9,9)),dashed:true)
          path(pts)
          path(pts.map(p => (p.last(),p.first())))
          for (x,y) in ((-3,0),(-2,5),(0,9)) {
            dot(x,y)
            dot(y,x)
          }
        })
      ]
    ]

    #block(breakable: false)[
      #solution([5.7])[The last operation is cubing, so first take the real cube root. Then undo $f$. The inverse is $(root(3,y)+1)/2$ for all real $y$. At $-27$ this gives $-1$, and $(2(-1)-1)^3=-27$. Undoing $f$ first would give $root(3,-14)$ instead.]
    ]

    #block(breakable: false)[
      #solution([5.8])[$D(t)=abs(2t-4)$ joins $(0,4),(2,0),(4,4)$ by straight segments. Solving $2t-4=plus.minus 3$ gives $t=0.5$ or $3.5$. On $2<=t<=4$ the gap grows as $2t-4$. The inverse is $(d+4)/2$ for $0<=d<=4$, giving $3.5$ for the recorded gap.

        #import "section02/graph.typ": graph
        #graph((0,4,1),(0,4,1),[$t$],[$D(t)$],width:46mm,height:34mm,(path,dot,label)=>{
          path(((0,4),(2,0),(4,4)))
          path(((0,3),(4,3)),dashed:true)
          dot(0.5,3)
          dot(3.5,3)
        })
      ]
    ]

    #block(breakable: false)[
      #solution([6.1])[Plot $(0,6),(1,4),(2,2),(3,0),(4,-2)$. The third term is $a_2=2$. The equation gives $n=2.5$, which is not an index. No plotted point has height 1.

        #import "section02/graph.typ": graph
        #graph((0,4,1),(-2,6,2),[$n$],[$a_n$],width:44mm,height:32mm,(path,dot,label)=>{
          for n in range(5) { dot(n,6-2*n) }
        })
      ]
    ]

    #block(breakable: false)[
      #solution([6.2])[The terms are $1,3,7,15,31$. Adding 1 gives $2,4,8,16,32$. Indeed $v_(n+1)=2u_n+2=2v_n$ and $v_0=2$, so $v_n=2^(n+1)$ and $u_n=2^(n+1)-1$.]
    ]

    #block(breakable: false)[
      #solution([6.3])[The difference is $(1-19)/6=-3$, so $a_1=28$ and $a_n=31-3n$. Term 10 is 1 and term 11 is $-2$, the first negative term. Zero would require $n=31/3$, outside the integer domain.]
    ]

    #block(breakable: false)[
      #solution([6.4])[(a) Both, with $d=0$ or $r=1$. (b) Geometric with $r=0$, despite the undefined quotient $0/0$. Differences are $-4,0$. (c) Neither, since differences are 2 and 3 and ratios are 3 and 2. (d) Geometric with $r=-2$. Differences are 9 and $-18$.]
    ]

    #block(breakable: false)[
      #solution([6.5])[The last index solves $11+4k=47$, giving 9. Thus $sum_(k=0)^9 (11+4k)=10(11+47)/2=290$. Five pairs each total 58.]
    ]

    #block(breakable: false)[
      #solution([6.6])[The first $n$ rows seat $n(36+3(n-1))/2$ people. Eight rows give 228 and nine give 270. Each row adds seats, so nine is the minimum. There are $270-250=20$ free seats.]
    ]

    #block(breakable: false)[
      #solution([6.7])[The first kept length is 48 cm and $r=1/2$. The sixth is $48/2^5=1.5$ cm. The sum is $48(1-1/64)/(1-1/2)=94.5$ cm. The remaining length is $96/2^6=1.5$ cm, checking the total.]
    ]

    #block(breakable: false)[
      #solution([6.8])[The daily counts are $10,12,14,16,18,20$ and $2,4,8,16,32,64$. B first wins a day on day 5. Through day 4 B never wins a day. After day 5 the totals are 70 and 62. After day 6 they are 90 and 126, so B first leads overall on day 6.]
    ]

    #block(breakable: false)[
      #solution([6.9])[The new count is $n^2-(n-1)^2=2n-1$. These are the odd numbers starting at 1, with $d=2$. Their sum is $n(1+2n-1)/2=n^2$, as required.]
    ]

    #block(breakable: false)[
      #solution([7.1])[The rise is 200, or $200/800=25%$. The fall is $-200$, or $-200/1000=-20%$. The two bases differ. The combined factor is $1.25 times 0.80=1$, so the overall change is zero.]
    ]

    #block(breakable: false)[
      #solution([7.2])[Elapsed time is 20 min. Displacement is $900-300=600$ m and distance is 1200 m. The average velocity is $+30$ m/min and average speed is 60 m/min. Join $(0,0),(12,900),(15,900),(20,600)$ in order.

        #import "section02/graph.typ": graph
        #graph((0,20,5),(0,900,300),[Time (min)],[Position (m)],width:47mm,height:31mm,(path,dot,label)=>{
          let pts=((0,0),(12,900),(15,900),(20,600))
          path(pts)
          for p in pts { dot(..p) }
        })
      ]
    ]

    #block(breakable: false)[
      #solution([7.3])[The line satisfies $y-7=-3(x-2)$, giving $y=13-3x$. The intercepts are $(0,13)$ and $(13/3,0)$. The average rate is $(1-16)/(4-(-1))=-3$.]
    ]

    #block(breakable: false)[
      #solution([7.4])[The endpoints are $(1,-3)$ and $(3,-3)$, so the slope is zero and the line is $y=-3$. But $f(2)=-4$. The graph falls below the horizontal secant and returns to it.]
    ]

    #block(breakable: false)[
      #solution([7.5])[The rates are the sums of the endpoint times. They give 1.9 and 2.1, then 1.99 and 2.01 m/s for position in metres and time in seconds. The suggested slope is 2. Through $(1,1)$ the line is $y=2t-1$. At 1.05 it gives 1.1 instead of 1.1025, an underestimate of 0.0025 m.]
    ]

    #block(breakable: false)[
      #solution([7.6])[The gains are 20 and 30, so rates are 10 and 15 plants per week. Both two-week percentages are 50%. Continuing gives $90 times 1.5=135$ plants. Week 6 lies beyond the data, so this is extrapolation.]
    ]

    #block(breakable: false)[
      #solution([7.7])[Reflect in the horizontal axis, shift right 2 and up 9. The domain is $\{0,1,2,3,4\}$ and the range is $\{5,8,9\}$. Plot the five separate points below. Consecutive rates are $3,1,-1,-3$ units per second. The full rate is $(5-5)/4=0$. A reading of 8 occurs at 1 and 3 seconds. Restricting to the first three indices would make it unique.

        #import "section02/graph.typ": graph
        #graph((0,4,1),(0,10,2),[Time (s)],[Reading],width:45mm,height:32mm,(path,dot,label)=>{
          for i in range(5) { dot(i,9-(i - 2)*(i - 2)) }
        })
      ]
    ]

    #block(breakable: false)[
      #solution([7.8])[Subtract $D_(n-1)$ from $D_n$ to get $2n+1$ for $n=1,dots.c,5$. The distances are $3,5,7,9,11$ m, arithmetic with difference 2. Their sum is $5(3+11)/2=35=D_5$. Overall speed averages 7 m/min and the last minute averages 11 m/min. The discrete record gives no unique motion within that minute.]
    ]

    #block(breakable: false)[
      #solution([7.9])[The voltage rate is $(3.8-1.4)/3=0.8$ V/min. The positions are 60 and 180 m, giving 40 m/min. The inverse is $(p+10)/50$, so 90 m corresponds to 2 V. The shift cancels in differences and both rates stay fixed. The new inverse gives $(90+5)/50=1.9$ V at 90 m.]
    ]

    #block(breakable: false)[
      #solution([7.10])[The charge is CHF 11 for $0<t<=20$, CHF 17 for $20<t<=40$ and CHF 23 for $40<t<=60$. Each step is open on the left and closed on the right. The rates in CHF/min are $(17-11)/2=3$, $(17-17)/18=0$ and $(23-11)/40=0.30$. A one-minute extension costs either zero or CHF 6 within this tariff, depending on whether it starts a new block.

        #import "section02/graph.typ": graph
        #graph((0,60,20),(0,24,6),[Time (min)],[CHF],width:46mm,height:33mm,(path,dot,label)=>{
          for i in range(3) {
            let y=11+6*i
            path(((20*i,y),(20*i+20,y)))
            dot(20*i,y,open:true)
            dot(20*i+20,y)
          }
        })
      ]
    ]
  ]
]
