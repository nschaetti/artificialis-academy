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
]
