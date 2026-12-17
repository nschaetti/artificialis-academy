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
]
