#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      The period is multiplied by 0.95, so the frequency becomes $120/0.95 = 2400/19$ Hz. This is about 126.31579 Hz. Rounding gives 126.32 Hz, high by $126.32-2400/19=2/475$ Hz.
    ]
    #solution([1.2])[
      Since $1.4142^2=1.99996164<2$ and squaring is increasing on positive numbers, the display is low. The symbol $sqrt(2)$ specifies the unique positive number whose square is 2, regardless of how many digits we know.
    ]
    #solution([1.3])[
      Subtract each prediction from $5000/49$ Hz. The signed errors are
      $ 5000/49 - 2551/25 = 1/1225, $
      $ 5000/49 - 2041/20 = -9/980. $
      Only the first magnitude is below $1/1000$ Hz.
    ]
    #solution([1.4])[
      In centimetres the ratios are $2/50=0.04$ and $2/500000=0.000004$. The percentage errors are 4% and 0.0004%. Converting to metres divides both numerator and denominator by 100, preserving each ratio.
    ]
    #solution([1.5])[
      The midpoint is 1.41425. The distance to either endpoint is 0.00005, so the absolute error is smaller than this. Dividing by the lower endpoint gives a safe relative bound
      $ 0.00005/1.4142 < 3.536 times 10^(-5). $
    ]
    #solution([1.6])[
      The area error is $x^2-(4x-4)=(x-2)^2$. Thus $abs(x-2)<=sqrt(0.0025)=0.05$, giving $[1.95,2.05]$ metres. Outside this interval the error exceeds the tolerance. A check at 2 alone gives no information about its growth.
    ]
    #colbreak()
    #solution([1.7])[
      The displacement is $h=-0.2$. With slope $1/10$ we obtain $5-0.2/10=4.98$. Since $4.98^2=24.8004>24.8$, the estimate is high. The signed error is negative on both sides of 25, as in Example 1.7.
    ]
    #solution([1.8])[
      We have $F(-0.1)=10/11$. The constant prediction 1 gives $10/11-1=-1/11$. The linear prediction 0.9 gives $10/11-9/10=1/110$. Only the constant model switches to an overestimate.
    ]
    #solution([1.9])[
      Both $f(0)$ and $f'(0)$ vanish, so $P_0(h)=P_1(h)=0$. At 0.1 both miss the true value by 0.01. Adding $h^2$ recovers the function exactly.
    ]
    #solution([1.10])[
      The prediction is $100(1-0.02+0.0004)=98.04$ Hz. The signed error in hertz is
      $ (100(-0.02)^3)/1.02 = -1/1275. $
      The prediction is high by about 0.000784 Hz, within 0.01 Hz.
    ]
    #solution([1.11])[
      Compare $abs(h)$, $abs(h)^2$ and $abs(h)^3$ with 0.01. Taking the corresponding roots gives the largest fractions
      $ 0.01, quad 0.1, quad root(3,0.01). $
      These correspond to 1%, 10% and approximately 21.544% of the original period.
    ]
    #solution([1.12])[
      Choose $P_2(h)=h-h^2/2$. For $h != 0$ the scaled error is
      $ (ln(1+h)-h)/h^2 + 1/2. $
      Its limit is $-1/2+1/2=0$. The logarithm requires $1+h>0$, so the domain is $h> -1$.
    ]
  ]
]
