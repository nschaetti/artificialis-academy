#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      Taking the reciprocal gives $1/0.03=100/3$ Hz. The rounded frequency is 33.33 Hz, so the signed error is
      $ 100/3-3333/100=1/300 " Hz". $
    ]
    #solution([1.2])[
      Since $22/7>3.14160$, the fraction is high. Its distance from $pi$ is less than
      $ 22/7-3.14159 < 0.001268. $
      The estimate 3.14 is low and its distance from $pi$ exceeds $3.14159-3.14=0.00159$. Thus $22/7$ is closer.
    ]
    #solution([1.3])[
      The signed error is $500-498=2$ g and the absolute error is 2 g. The ratio $2/500=0.004$ gives 0.4%. In kilograms the difference is $0.500-0.498=0.002$ kg. Its magnitude is 0.002 kg and $0.002/0.500$ again gives 0.4%.
    ]
    #solution([1.4])[
      Subtracting and adding 0.003 gives $[7.843,7.849]$. The display exceeds every possible true value, so the largest discrepancy occurs at the lower endpoint. It is $7.850-7.843=0.007$. Here the rounding step adds 0.004 to the original error bound.
    ]
    #solution([1.5])[
      The greatest distance from 80 is 1, attained at 79 and 81. For any true value $x$ in the interval,
      $ abs(x-80)/x <= 1/79. $
      At 79 the numerator is 1 and the denominator is 79. Thus the maximum relative error is $1/79$ (about 1.27%), attained only at 79.
    ]
    #colbreak()
    #solution([1.6])[
      Put $h=x-3$. Expanding gives $(3+h)^2=9+6h+h^2$, hence $P_0(h)=9$ and $P_1(h)=9+6h$. The omitted term satisfies $h^2<=0.04$ exactly when $abs(h)<=0.2$. The largest interval is $[2.8,3.2]$.
    ]
    #solution([1.7])[
      At 9 the square root has value 3 and slope $1/(2 sqrt(9))=1/6$. The step is $-0.1$, giving $3-0.1/6=179/60$. Now
      $ (179/60)^2 = 8.9 + 1/3600. $
      The estimate is positive and too large, so the signed error is negative.
    ]
    #solution([1.8])[
      The exact value is $1/0.8=1.25$. The predictions are 1, 1.2 and 1.24. Divide the absolute errors 0.25, 0.05 and 0.01 by 1.25 to get 0.20, 0.04 and 0.008, or 20%, 4% and 0.8%.
    ]
    #solution([1.9])[
      The denominator is at least 0.9 and the numerator in the absolute error is at most $0.1^3$. Hence
      $ abs(h)^3/(1-h) <= 0.001/0.9 = 1/900. $
      At $h=0.1$ both bounds hold with equality, so this is the maximum.
    ]
    #solution([1.10])[
      Let $P_3(h)=1+h+h^2+h^3$. Subtracting $h P_3$ from $P_3$ cancels all intermediate powers, giving $(1-h)P_3(h)=1-h^4$. Thus
      $ F(h)-P_3(h)=h^4/(1-h). $
      Dividing the magnitude by $abs(F(h))$ gives $abs(h)^4<=0.1^4=0.0001$. The 0.01% tolerance holds, with equality at both endpoints.
    ]
  ]
]
