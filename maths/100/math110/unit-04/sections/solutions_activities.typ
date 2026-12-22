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

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[
      The tangent is $V(T)=2.4-0.08(T-20)$. At 20 the second term vanishes. At 20.5 the predicted change is $-0.08 dot 0.5=-0.04$ V, giving 2.36 V.
    ]
    #solution([2.2])[
      Expanding gives $1+3h+3h^2+h^3$. Subtract $1+B h$ and divide by $h$ to get $3-B+3h+h^2$. Its limit is $3-B$, which vanishes only for $B=3$.
    ]
    #solution([2.3])[
      The slope is $1/(2 sqrt(16))=1/8$. The step is $-0.16$, so the tangent gives $4-0.16/8=3.98$. Its square is 15.8404, slightly above 15.84. Equivalently, $4(1+u/2)=4(1-0.005)=3.98$.
    ]
    #solution([2.4])[
      For $A=pi r^2$ the relative sensitivity is 2. The predicted magnitude is $2(0.2/50)=0.008$ or 0.8%. At the upper endpoint the actual fractional increase is
      $ (50.2/50)^2-1=0.008016. $
      This is 0.8016%, so 0.8% fails as an upper bound. The extra area comes from the positive square term.
    ]
    #solution([2.5])[
      The slope $-sin(60 degree)=-sqrt(3)/2$ and the step $-pi/180$ are both negative. Their product is positive. Adding it to $1/2$ gives about 0.515115. The complementary-angle identity gives $cos(59 degree)=sin(31 degree)$.
    ]
    #colbreak()
    #solution([2.6])[
      The estimates are $1-0.04=0.96$ and $-0.04$. The exponential lies above its tangent on both sides of zero. The logarithm lies below its tangent on both sides of 1. The first estimate remains low and the second high.
    ]
    #solution([2.7])[
      With $h=t-3$, the model is $5+2h-3h^2$. At $h=-0.1$ it gives $5-0.2-0.03=4.77$ m. At $h=0.1$ it gives $5+0.2-0.03=5.17$ m. The quadratic correction lowers both estimates by 0.03 m.
    ]
    #solution([2.8])[
      The derivatives are $-(1+h)^(-2)$ and $2(1+h)^(-3)$. Hence $P_2(h)=1-h+h^2$. Only the linear coefficient changes sign. Since $(1+h)P_2(h)=1+h^3$, the signed error is $-h^3/(1+h)$.
    ]
    #solution([2.9])[
      The true factor is $5/7$. Subtract 1, 0.6 and 0.76 in turn. The signed errors are
      $ -2/7, quad 4/35, quad -8/175. $
      The constant and quadratic models are above the curve. The magnitudes decrease from left to right in this list, as they did for the positive step.
    ]
    #solution([2.10])[
      We need $4h<abs(1-4h)$. Both sides are nonnegative, so squaring preserves the comparison. This gives
      $ 16h^2 < 1-8h+16h^2, $
      or $0<h<1/8$ for positive steps. At $1/8$ the errors have opposite signs and equal magnitudes.
    ]
  ]
]
