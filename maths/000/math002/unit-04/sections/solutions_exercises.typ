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
]
