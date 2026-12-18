#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[(a) The difference is $-6$, giving 0 next. (b) The factor is $3/4$, giving $10.125 times 0.75=7.59375$. (c) Both rules work, since $d=0$ and $q=1$. The next term is 7.]
    ]

    #block(breakable: false)[
      #solution([1.2])[Five steps give a change of $-15$, so $d=-3$. Then $u_0=17+9=26$ and $u_n=26-3n$. Since $u_8=2$ and $u_9=-1$, the first negative term occurs at index 9.]
    ]

    #block(breakable: false)[
      #solution([1.3])[Two steps multiply by $81/36=9/4$, so $q=3/2$. Thus $v_3=54$ and $v_0=36/(9/4)=16$.]
    ]

    #block(breakable: false)[
      #solution([1.4])[The drop is $30/150=20%$. The return requires $30/120=25%$. The factors satisfy $0.8 times 1.25=1$.]
    ]

    #block(breakable: false)[
      #solution([1.5])[Plot 200, 170, 140, 110, 80 and 200, 170, 144.5, 122.825, 104.40125 at the same five times. After hour 1 the second loses less than 30 units per hour because its value is below 200. The first keeps losing 30.]
    ]

    #block(breakable: false)[
      #solution([1.6])[The retained fractions after three and four washes are $0.9^3=0.729$ and $0.9^4=0.6561$. The fractions decrease, so wash 4 is the first below 70%.]
    ]

    #block(breakable: false)[
      #solution([1.7])[The fourth root of 81 is 3, so $81^(-3/4)=3^(-3)=1/27$. The cube root of 8 is 2, so $8^(2/3)=4$. The last product is $5^0=1$.]
    ]

    #block(breakable: false)[
      #solution([1.8])[The intervals differ. The hourly factors are $4^(1/2)=2$ and $8^(1/3)=2$. Both fit $10 times 2^t$, giving 640 at hour 6. These observations are consistent with the model but cannot establish what happened between readings.]
    ]

    #block(breakable: false)[
      #solution([1.9])[The model is $M(t)=5 times 9^(t/8)$. The required factor is $135/5=27=9^(3/2)$. Thus $t=8 times 3/2=12$ hours. Growth is strictly increasing, so this is the only such time.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The additive forecast gives 160 GB, while the other gives 172.8 GB. After $k$ more months the size is $160 times 1.1^k$. For $k=6$ this gives about 283.45 GB and for $k=7$ about 311.79 GB. The first excess is at month $3+7=10$. Monthly checks alone cannot identify the precise instant the drive fills.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[The bases 7 and $sqrt(2)$ are positive and different from 1. The rule $x^7$ has a fixed exponent. Zero fails at $-1$, the base 1 gives a constant, and the negative base fails at $1/2$.]
    ]

    #block(breakable: false)[
      #solution([2.2])[The outputs are $9/4$, 1, $2/3$ and $8/27$. The domain is $RR$ and the range is $(0,infinity)$. The base lies between 0 and 1, so the function decreases strictly.]
    ]

    #block(breakable: false)[
      #solution([2.3])[Apply the power laws to get $12/3=4$, $1/3$, $sqrt(12 times 3)=6$ and $3^2/12=3/4$, respectively.]
    ]

    #block(breakable: false)[
      #solution([2.4])[Since $1/a^2=16$ and $a>0$, the base is $1/4$. Sketch the decreasing curve through $(-2,16)$ and $(0,1)$, then reflect to obtain $4^x$ through $(2,16)$. Both have asymptote $y=0$ and meet only at $(0,1)$.]
    ]

    #block(breakable: false)[
      #solution([2.5])[The ratio $(7/9)^x$ decreases through 1 at zero. It exceeds 1 exactly for $x<0$. Both original values equal 1 at zero, which is excluded.]
    ]

    #block(breakable: false)[
      #solution([2.6])[Shift left one unit, stretch vertically by 2, reflect in the horizontal axis and shift up 5. The curve decreases, stays below $y=5$ and takes all values in $(-infinity,5)$. At zero the height is $5-6=-1$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.7])[Subtract the reference level 4. The gaps are 18 and 2, so $A=18$ and $q^2=2/18=1/9$. Thus $q=1/3$ and $G(3)=4+18/27=14/3$.]
    ]

    #block(breakable: false)[
      #solution([2.8])[The gap from 7 must fall from 32 to 4. Three halvings take $3 times 4=12$ minutes. Strict decrease ensures uniqueness. The gap remains positive at every finite time.]
    ]

    #block(breakable: false)[
      #solution([2.9])[The first values equal $3x^2$. The second double from 3, giving $3 times 2^(x-1)$. At 8 the predictions are 192 and 384. The ordering at 4 has reversed.]
    ]

    #block(breakable: false)[
      #solution([2.10])[The curves start at 1 and 0. At 1 the polynomial leads, 5 to 2. At 8 the values are 256 and 320, and at 9 they are 512 and 405. At 10 they are 1024 and 500. From $n=9$ the polynomial factor is at most $(10/9)^2<2$, so it cannot catch up.]
    ]

    #block(breakable: false)[
      #solution([2.11])[The two-month factor is $180/80=9/4$, so each month multiplies by $3/2$. This gives 120 GB and 270 GB. The affine model adds 50 GB per month, giving 130 GB and 230 GB. An intermediate observation could help choose between them.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 3]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([3.1])[The statements are $log_7 (1/49)=-2$, $log_16 8=3/4$, $(1/5)^(-2)=25$ and $3^(1/2)=sqrt(3)$.]
    ]

    #block(breakable: false)[
      #solution([3.2])[Only $log_(1/2) 1=0$ exists. The first and last arguments are nonpositive. The base $-2$ is negative and the base 1 gives no unique exponent.]
    ]

    #block(breakable: false)[
      #solution([3.3])[The values are 4, $1/3$, $-5/2$ and $-3$. Check with $3^4=81$, $8^(1/3)=2$, $4^(-5/2)=2^(-5)$ and $(1/3)^(-3)=27$.]
    ]

    #block(breakable: false)[
      #solution([3.4])[Since $9<20<27$, the first lies between 2 and 3. The second lies between $-3$ and $-2$, since $(1/3)^(-t)=3^t$. They are opposites.]
    ]

    #block(breakable: false)[
      #solution([3.5])[Both simplify to $4-x$. The first is defined on $RR$ and gives 0 at 4. The second requires $x<4$ and has no value at 4.]
    ]

    #block(breakable: false)[
      #solution([3.6])[The first heights are $-1,0,1$ and the second are $1,0,-1$. Draw the increasing and decreasing curves through $(1,0)$ with vertical asymptote $x=0$. They reflect in the horizontal axis.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([3.7])[The domain is $x> -2$ and the asymptote is $x=-2$. The vertical intercept is $(0,2-log_3 2)$. For height zero, $x+2=9$, giving $(7,0)$. The outside minus sign makes the graph decrease.]
    ]

    #block(breakable: false)[
      #solution([3.8])[The domain is $x<2$. Set $6-3x$ equal to 1, 2 and 4 to obtain $5/3$, $4/3$ and $2/3$. Draw a decreasing curve through the points, falling without bound as $x$ approaches 2 from the left.]
    ]

    #block(breakable: false)[
      #solution([3.9])[Solving $x=5+2^t$ gives $g(x)=log_2 (x-5)$ for $x>5$, with range $RR$. Then $g(f(t))=log_2 (2^t)=t$ and $f(g(x))=5+(x-5)=x$ on the stated domains.]
    ]

    #block(breakable: false)[
      #solution([3.10])[Solve $80(1/2)^t=12$ to obtain $t=log_(1/2) (3/20)$ hours. The readings at 2 and 3 hours are 20 and 10, so $2<t<3$.]
    ]

    #block(breakable: false)[
      #solution([3.11])[The required factor is 5, giving $log_(1.2) 5$ months. At months 8 and 9 the sizes are about 429.98 GB and 515.98 GB. The first excess appears at month 9.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 4]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([4.1])[The exponent is $3/2-2+1/2=0$, giving 1. The cube root of $27/8$ is $3/2$, so the second result is $(2/3)^2=4/9$.]
    ]

    #block(breakable: false)[
      #solution([4.2])[At $x=-5$ the left side is 5. The correct identity is $sqrt(x^2)=abs(x)$ because the principal square root is nonnegative.]
    ]

    #block(breakable: false)[
      #solution([4.3])[Add to obtain $2-3=-1$. Subtract to obtain $2-(-3)=5$. The last value is $2 times 2+3 times (-3)=-5$.]
    ]

    #block(breakable: false)[
      #solution([4.4])[The quotient $48/3=16$ gives 4. The product $6 times 9/2=27$ gives 3.]
    ]

    #block(breakable: false)[
      #solution([4.5])[Since $72=2^3 times 3^2$, the estimate is $3(0.30103)+2(0.47712)=1.85733$. For $0.12=2^2 times 3/100$ we get $2(0.30103)+0.47712-2=-0.92082$.]
    ]

    #block(breakable: false)[
      #solution([4.6])[The result is $4+3 log_2 x-1/2 log_2 y-2 log_2 z$. Both denominator terms are subtracted.]
    ]

    #block(breakable: false)[
      #solution([4.7])[Since $2=log_3 9$, the result is $log_3 ((x^2 sqrt(y))/9)$ with $x>0$ and $y>0$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([4.8])[Exclude only $x=1/2$. The expansion is $2 log_5 abs(2x-1)$ on both sides of that point.]
    ]

    #block(breakable: false)[
      #solution([4.9])[We get $1/(log_10 3) approx 2.096$. Since $3^2=9<10<27=3^3$, the value lies between 2 and 3.]
    ]

    #block(breakable: false)[
      #solution([4.10])[Change all three factors to base 2. The intermediate logarithms cancel, leaving $log_2 8=3$.]
    ]

    #block(breakable: false)[
      #solution([4.11])[At 1 the two values are $log_2 5$ and 2. The right side equals $log_2 (4x)$. Equal outputs require $x+4=4x$, so only $x=4/3$ works.]
    ]

    #block(breakable: false)[
      #solution([4.12])[The original requires $x>2$. The formula $log_2 (x^2-4)$ also accepts $x<-2$, so retain the original condition $x>2$.]
    ]

    #block(breakable: false)[
      #solution([4.13])[The difference is $log_(1.2) 5-log_(1.2) 3=log_(1.2) (5/3)$. Change of base gives $8.827469-6.025685 approx 2.80$ months to two decimal places.]
    ]

    #block(breakable: false)[
      #solution([4.14])[Halfway between positions 3 and 5 is 4, giving $2^4=16$. In general the midpoint is $(log_2 p+log_2 q)/2=log_2 sqrt(p q)$. The corresponding value is the geometric mean $sqrt(p q)$.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 5]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([5.1])[The amount is $500(1.02)^6 approx 563.08$, a gain of about 12.62%. Six additions of 10 give 560, a gain of 12%.]
    ]

    #block(breakable: false)[
      #solution([5.2])[The monthly rate is $0.06/12=0.005$, or 0.5%. The effective rate is $1.005^12-1 approx 0.061678$, about 6.168%. After 24 periods the balance is $1000(1.005)^24 approx 1127.16$ francs.]
    ]

    #block(breakable: false)[
      #solution([5.3])[If the quarterly rate is $i$, then $(1+i)^4=1.05$. Thus $i=1.05^(1/4)-1 approx 0.012272$, giving a nominal annual rate of $4i approx 4.909%$ when expressed as a percentage.]
    ]

    #block(breakable: false)[
      #solution([5.4])[The three values are approximately 2.691588, 2.704814 and 2.718282. The second is closer to $e$. A finite table leaves infinitely many larger indices unchecked.]
    ]

    #block(breakable: false)[
      #solution([5.5])[Adding exponents gives $e^2$. Subtracting them gives $e^(-1)$. The positive square root is $e^(3x)$ because its square is $e^(6x)$.]
    ]

    #block(breakable: false)[
      #solution([5.6])[Plot $(-1,1/e)$, $(0,1)$ and $(1,e)$, then $(1/e,-1)$, $(1,0)$ and $(e,1)$. The exponential approaches $y=0$ to the left. The logarithm approaches $x=0$ from the right as its height decreases without bound.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([5.7])[The first equals $3-x$ for every real $x$. The second equals $3-x$ only for $x<3$, because the argument of $ln$ must be positive.]
    ]

    #block(breakable: false)[
      #solution([5.8])[The expansion is $4+1/2 ln u-3 ln v$. At the stated inputs this is $4+1-3=2$, matching $ln (e^2)$.]
    ]

    #block(breakable: false)[
      #solution([5.9])[The multiplier is 1.08, so $k=ln 1.08 approx 0.076961$ per day. Taking $k=0.08$ gives $e^0.08-1 approx 0.083287$, or about 8.329% daily growth.]
    ]

    #block(breakable: false)[
      #solution([5.10])[At minute 3 the value is $200e^(-0.24) approx 157.33$. The one-minute factor is $e^(-0.08) approx 0.923116$. The loss is about 7.688% of the starting value for that minute.]
    ]

    #block(breakable: false)[
      #solution([5.11])[Since $Q(0)=1$, evaluate $(e^(0.2h)-1)/h$. The results are about 0.202013, 0.200200 and 0.200020. These suggest 0.2, the coefficient of time in the exponent.]
    ]

    #block(breakable: false)[
      #solution([5.12])[Use $k=ln 1.2$. The estimate is $300 times 0.01 times ln 1.2 approx 0.5470$ GB. The exact gain is $300(1.2^0.01-1) approx 0.5475$ GB.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 6]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([6.1])[Base 2 gives $3x-3=2x+4$, so $x=7$. Both exponents are then 18. In the second equation $-4x=3$, giving $x=-3/4$.]
    ]

    #block(breakable: false)[
      #solution([6.2])[We need $2^(2x-1)=7$, so $x=(1+log_2 7)/2 approx 1.904$. A right side of 4 would require a zero exponential. There is no real solution in that case.]
    ]

    #block(breakable: false)[
      #solution([6.3])[Division gives $(5/2)^t=6$, so $t=(ln 6)/(ln(5/2)) approx 1.955$. The ratio grows strictly from 1 to values above 6, so there is exactly one solution.]
    ]

    #block(breakable: false)[
      #solution([6.4])[The first domain is $x>2/3$. Then $3x-2=8$, so $x=10/3$. The second domain is $x<4$ and $4-x=1$, so $x=3$.]
    ]

    #block(breakable: false)[
      #solution([6.5])[We require $x>1$. The equation becomes $x+5=9(x-1)$, giving $x=7/4$. The arguments are $27/4$ and $3/4$, whose ratio is 9.]
    ]

    #block(breakable: false)[
      #solution([6.6])[We need $x>3$. The quadratic $x^2-3x-10=(x-5)(x+2)=0$ gives 5 and $-2$. Only 5 survives, since $-2$ makes both arguments negative. At 5 the product is 10.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([6.7])[With $u=e^x>0$, we get $(u-5)(u+1)=0$. Only 5 is positive, giving $x=ln 5$. Substitution gives $25-20-5=0$.]
    ]

    #block(breakable: false)[
      #solution([6.8])[Here $x>0$ and $u=ln x$ may take any real value. Both 5 and $-1$ solve the same quadratic as before, so $x=e^5$ or $x=e^(-1)$. Each has the required logarithm.]
    ]

    #block(breakable: false)[
      #solution([6.9])[The first requires $2x-1>3$, giving $x>2$. The second requires $2x-1<3$, giving $x<2$. Both exclude 2 because equality holds there.]
    ]

    #block(breakable: false)[
      #solution([6.10])[We need $x<5/2$. The decreasing logarithm gives $5-2x>=2$, so $x<=3/2$. At 1 the argument is 3 and the logarithm is below $-1$. At 2 the argument is 1 and the result is zero.]
    ]

    #block(breakable: false)[
      #solution([6.11])[The domain is $-1<x<5$. Compare arguments to get $x>=2$, so $2<=x<5$. The rising and falling curves meet at $(2,ln 3)$. Shade rightwards from a filled point at 2 to an open point at 5.]
    ]

    #block(breakable: false)[
      #solution([6.12])[Divide by 100 to obtain $2<=1.2^t<3$. Since the base exceeds 1, $log_(1.2) 2<=t<log_(1.2) 3$. The bounds are about 3.802 and 6.026 months. Checks 4, 5 and 6 qualify. At month 6 the archive still occupies only 298.5984 GB.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 7]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([7.1])[Use $Q_0=200$, $Q_(n+1)=1.1Q_n$ and $Q_n=200(1.1)^n$. At four months this gives 292.82 GB. Fractional inputs require the assumption of equal factors over equal time intervals within each month.]
    ]

    #block(breakable: false)[
      #solution([7.2])[The factor 4 represents two doublings in six hours. Thus $D=3$ hours and $Q(t)=18 times 2^((t-2)/3)$. At hour 5 the value is 36. This lies between the measurement times, so it is interpolation.]
    ]

    #block(breakable: false)[
      #solution([7.3])[The fraction is $0.85^5 approx 0.4437$. At year 4 it is $0.85^4 approx 0.5220$. Since the sequence decreases, the first review below half is year 5.]
    ]

    #block(breakable: false)[
      #solution([7.4])[The source falls from 100 to 25, two halvings in six hours. The half-life is three hours. A further halving gives 12.5 from the source, hence 17.5 counts per minute in total.]
    ]

    #block(breakable: false)[
      #solution([7.5])[Both times are $(ln 2)/0.08 approx 8.664$ days. The signs determine growth or decay, and the initial quantities cancel in the ratios.]
    ]
    #colbreak()
    #block(breakable: false)[
      #solution([7.6])[The ratio is $10^(15/10)=10^1.5 approx 31.62$. Its base-ten logarithm is 1.5, so the interval spans one and a half orders of magnitude.]
    ]

    #block(breakable: false)[
      #solution([7.7])[The final to initial ratio is $10^(-4.7)/10^(-5.2)=10^0.5 approx 3.16$. The activity increases as pH falls.]
    ]

    #block(breakable: false)[
      #solution([7.8])[Exponentiation gives $Q=100 times 10^(-0.3t)$. The initial value is 100. Two time units give a factor $10^(-0.6) approx 0.2512$.]
    ]

    #block(breakable: false)[
      #solution([7.9])[The slope is $(4-1)/2=1.5$ and the intercept is 1. Therefore $log_10 y=1+1.5 log_10 x$ and $y=10x^(3/2)$ for $x>0$. At 4 this gives 80.]
    ]

    #block(breakable: false)[
      #solution([7.10])[The affine rule $10+5t$ predicts 20 and 25. Its mean absolute error is $(2+10)/2=6$. The exponential $10(1.5)^t$ predicts 22.5 and 33.75. Its mean absolute error is $(0.5+1.25)/2=0.875$. The latter performs better on these two tests.]
    ]
  ]
  #pagebreak()
  #text(weight:"bold")[Solutions to the course synthesis problems]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([7.11])[(a) Put $theta=pi t/20$. Then $P(t)=(10 cos theta,10 sin theta)$ and $B(t)=96 times 2^(-t/60)$. (b) We need $sin theta=1/2$, giving $pi/6$ and $5pi/6$. The times are $10/3$ and $50/3$ seconds, with horizontal coordinates $5 sqrt(3)$ and $-5 sqrt(3)$ metres. (c) The chord is horizontal and has length $10 sqrt(3)$ m. The time gap is $40/3$ s, giving the ratio $2^(-2/9) approx 0.857$. (d) The vertical coordinate repeats but the brightness decreases strictly, so the pair cannot recur.]
    ]
    #colbreak()
    #block(breakable: false)[
      #solution([7.12])[(a) Use $r(t)=8 times 2^(-t/4)$ and $theta(t)=pi t/4$. The position is $(r(t) cos theta(t),r(t) sin theta(t))$. (b) The positions are $(8,0)$, $(0,4 sqrt(2))$ and $(-4,0)$. Dividing displacement by four gives $(-3,0)$ cm per second. (c) The radii are perpendicular, so the first area is $8 times 4 sqrt(2)/2=16 sqrt(2)$ square centimetres. Each new pair scales both lengths by $1/sqrt(2)$, halving the area. (d) Three halvings take 12 seconds. The direction repeats every eight seconds, but the strictly decreasing radius prevents any return to a previous position.]
    ]
  ]
]
