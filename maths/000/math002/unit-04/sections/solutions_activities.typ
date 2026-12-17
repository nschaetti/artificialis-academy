#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[The rules are $u_0=85$, $u_(n+1)=u_n-6$ and $u_n=85-6n$ while full withdrawals are possible. At minute 12 there are 13 litres. The fourteenth withdrawal leaves 1 litre. A fifteenth full withdrawal is impossible.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The slope is $(290-410)/(7-3)=-30$ litres per hour. Initially there were $410+90=500$ litres. The model gives 200 litres at hour 10. Once the reservoir is empty, a constant outflow cannot continue without a new supply.]
    ]

    #block(breakable: false)[
      #solution([1.3])[With $v_0=12$, the rules are $v_(n+1)=3v_n$ and $v_n=12 times 3^n$. Stage 4 has 972 squares. The sequence jumps from 12 to 36 and keeps increasing, so 30 is never a term.]
    ]

    #block(breakable: false)[
      #solution([1.4])[Reducing to 72% gives $250 times 0.72^2=129.6$ MB. Reducing by 72% leaves 28%, giving $250 times 0.28^2=19.6$ MB. The difference is 110 MB.]
    ]

    #block(breakable: false)[
      #solution([1.5])[The additive forecast goes from 200 to 220 GB, a gain of 20 GB or 10%. The multiplicative gain is $0.20 times 248.832=49.7664$ GB or 20%. Neither 200 nor 248.832 equals 230. Both models would need investigation.]
    ]

    #block(breakable: false)[
      #solution([1.6])[Three sheets transmit $0.8^3=0.512$, or 51.2%. Four transmit $0.8^4=0.4096$, or 40.96%. Since every sheet reduces transmission, the fourth is the first to bring it below half.]
    ]

    #block(breakable: false)[
      #solution([1.7])[For steps 1 to 5 the additive values are 12, 22, 32, 42, 52. Doubling gives 4, 8, 16, 32, 64. From step 5 each gain under doubling is at least 64, greater than 10, so the lead grows.]
    ]

    #block(breakable: false)[
      #solution([1.8])[The results are $12 times 4=48$, $12 times 1=12$ and $12/8=1.5$ units. Moving backwards undoes a halving by doubling. A negative exponent takes the reciprocal of a power, so the result is still positive.]
    ]

    #block(breakable: false)[
      #solution([1.9])[The fourth root of 16 is 2, so cubing gives 8. Also $(2^4)^(3/4)=2^3=8$. Dividing subtracts the exponents, giving $16^(1/4)=2$. This is the multiplier for one quarter of a step.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The curve gives $50 times 2^(3/2)=100 sqrt(2) approx 141.42$. The segment gives 150. Both agree at every whole hour. A measurement at 90 minutes with uncertainty small compared with the gap of 8.58 units could distinguish them.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The continuous model gives $30 times 2^(6/4) approx 84.85$. Only one copying event has occurred. There are exactly 60 files for $4<=t<8$, then 120 at hour 8. Rounding 84.85 would still give the wrong count.]
    ]

    #block(breakable: false)[
      #solution([1.12])[Taking reciprocals of positive numbers reverses their order. Thus $1/2^1.415 < (1/2)^sqrt(2) < 1/2^1.414$. The later time gives the smaller value because the model decays. The bounds are approximately 0.37501 and 0.37527.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[The exponential $(1/3)^x$ has range $(0,infinity)$. The power function $root(3,x)$ takes all real values, including negative ones. Both have domain $RR$. The rule $(-3)^x$ fails at $1/2$. The constant $1^x$ has domain $RR$ and range $\{1\}$.]
    ]

    #block(breakable: false)[
      #solution([2.2])[Positivity and growth give $0<f(-0.3)<1<f(0.2)$. The input step is $0.5$, so the factor is $sqrt(5)$. With base $1/5$ the order becomes $0<f(0.2)<1<f(-0.3)$.]
    ]

    #block(breakable: false)[
      #solution([2.3])[At zero the claim gives $1=2$. In fact $f(2x)=f(x)^2$. Dividing $f(x)^2=2f(x)$ by the positive value $f(x)$ gives $f(x)=2$. Since $2^1=2$ and the function is strictly increasing, only $x=1$ works.]
    ]

    #block(breakable: false)[
      #solution([2.4])[Every two time units the factor is $60/40=1.5$. Thus $P(4)=90$ and $P(6)=135$. Multiplying 60 by 60 would count the initial value twice.]
    ]

    #block(breakable: false)[
      #solution([2.5])[Reflection gives $(-2,9)$. Both approach $y=0$, the growth curve to the left and the decay curve to the right.]
    ]

    #block(breakable: false)[
      #solution([2.6])[Both go through $(0,1)$. At 3 the heights are 0.512 and 0.125, so the first is higher. At $-3$ they are $1/0.512$ and 8, so the second is higher. The ratio $1.6^x$ increases through 1 at zero.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.7])[In table order the images are $(2,12)$, $(2/3,4)$, $(2,-4)$ and $(-2,4)$. For the combined rule solve $-x/2=2$ to get $x=-4$, then negate the height to obtain $(-4,-4)$. Only $-f(x)$ and $-2^(-x/2)$ have negative outputs.]
    ]

    #block(breakable: false)[
      #solution([2.8])[The rule is $y=2^(x+2)+3$. The asymptote is $y=3$ and $(0,1)$ moves to $(-2,4)$. The curve meets the vertical axis at $(0,7)$ and stays above the horizontal axis.]
    ]

    #block(breakable: false)[
      #solution([2.9])[At $t=2$ the initial gap is $44-20=24$ degrees. Thus $T(t)=20+24 times 2^(-(t-2)/2)$ for $t>=2$. At 6 pm two halvings have reduced the gap to 6 degrees, giving 26 degrees.]
    ]

    #block(breakable: false)[
      #solution([2.10])[The cubes are 512, 729 and 1000. The powers of 2 are 256, 512 and 1024. The lead changes between 9 and 10. The factor $(1+1/x)^3$ decreases towards 1, so it stays below 2 from 10 onwards.]
    ]

    #block(breakable: false)[
      #solution([2.11])[The ratios start at 4 and $90/40=2.25$, so no fixed multiplier fits. The readings equal $10x^2$ at the five inputs. This rule predicts 360 at 6. Other rules could fit a finite table.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 3]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([3.1])[The factors are approximately 4.925, 4.993 and 5.028. The required time lies between 2.32 and 2.33 hours. At 2.5 hours the factor is $2^2.5=4 sqrt(2) approx 5.657$, already too large.]
    ]

    #block(breakable: false)[
      #solution([3.2])[We get $log_5 (1/25)=-2$ and $(1/3)^(-2)=9$. No power of 1 gives 9. No real power of 3 gives zero. Although $(-2)^2=4$, the base $-2$ fails to define a real exponential for every real exponent.]
    ]

    #block(breakable: false)[
      #solution([3.3])[We need $x^2>0$, which excludes only zero. Remove $(0,0)$. In the other order the argument $2^(x^2)$ is positive for every real $x$, so the complete parabola is correct.]
    ]

    #block(breakable: false)[
      #solution([3.4])[The answers are 0, 1, 3, $1/2$ and $-3/2$. Indeed, $9^0=1$, $9^1=9$, $9^3=729$, $sqrt(9)=3$ and $9^(-3/2)=1/3^3=1/27$.]
    ]

    #block(breakable: false)[
      #solution([3.5])[As the exponent goes from $-3$ to $-2$, the output falls from 8 to 4. Thus $-3<log_(1/2) 6<-2$. It falls from $1/4$ to $1/8$ between 2 and 3, so $2<log_(1/2) (1/6)<3$. The arguments lie on opposite sides of 1.]
    ]

    #block(breakable: false)[
      #solution([3.6])[Plot $(1/9,-2)$, $(1,0)$ and $(3,1)$. Draw an increasing curve approaching $x=0$ on the right. At height $-4$ the input is $3^(-4)=1/81$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([3.7])[Plot $(1/4,-1)$, $(1,0)$ and $(4,1)$. If $x=2^t$, then $4^(t/2)=(2^2)^(t/2)=2^t=x$. Thus the exponent of 4 is half the exponent of 2.]
    ]

    #block(breakable: false)[
      #solution([3.8])[Shift left one and up two. The domain is $x> -1$ and the asymptote is $x=-1$. At zero the height is 2. For height zero, $x+1=2^(-2)=1/4$, so the intercept is $(-3/4,0)$. Negative inputs are allowed for $-1<x<0$.]
    ]

    #block(breakable: false)[
      #solution([3.9])[The new inputs are three times the old ones and heights multiply by $-2$. The points become $(12,-4)$ and $(3,0)$. The domain is $x>0$. The negative outside multiplier makes the graph decrease.]
    ]

    #block(breakable: false)[
      #solution([3.10])[We need $s>4$. The boundary 4 is excluded. Arguments 1 and 2 give $s=7$ and $s=10$. The difference $s-4$ must double. Indeed, if the old argument is $2^t$, twice that argument is $2^(t+1)$, so the display rises by 2.]
    ]
  ]
]
