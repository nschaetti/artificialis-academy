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

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[
      The tangent is $y=7-3(x-4)$. The step is $-0.04$, so the predicted change is $(-3)(-0.04)=0.12$. The estimated value is 7.12.
    ]
    #solution([2.2])[
      Combining the fractions gives
      $ (1/(2+h)-1/2)/h - B = -1/(2(2+h))-B. $
      The limit is $-1/4-B$, so the required slope is $-1/4$.
    ]
    #solution([2.3])[
      At 27 the value is 3 and the slope is $1/(3 dot 3^2)=1/27$. Thus $3-0.27/27=2.99$. Its cube is 26.730899, larger than 26.73, so the estimate is high.
    ]
    #solution([2.4])[
      At $pi/4$ the value and slope are both $sqrt(2)/2$. Since $h=-pi/180$, the prediction is
      $ sqrt(2)/2 (1-pi/180) approx 0.6948. $
      The four decimal places describe the tangent estimate. They do not guarantee four correct places for the sine.
    ]
    #solution([2.5])[
      With fixed distance $d$, time is $d/v$. Its relative sensitivity to speed is $-1$, giving a predicted increase of 2%. The exact fractional increase is
      $ 1/0.98-1=1/49, $
      or about 2.0408%. The prediction is low by about 0.0408 percentage points.
    ]
    #colbreak()
    #solution([2.6])[
      The value, slope and second derivative at 1 are 0, 1 and $-1$. Thus $P_2(h)=h-h^2/2$. At 0.08 the models give 0.08 and 0.0768. Subtracting these from the reference gives signed errors of about $-0.00303896$ and $0.00016104$.
    ]
    #solution([2.7])[
      The derivatives at 4 are $1/4$ and $-1/32$. Hence $P_2(h)=2+h/4-h^2/64$. At 0.16 the predictions are 2.04 and 2.0396. Their squares are 4.1616 and 4.15996816. The root lies between them. Even their midpoint 2.0398 squares to 4.16078404, above 4.16, so the lower prediction is closer.
    ]
    #solution([2.8])[
      Expanding $(2+h)^3$ gives the models 8, $8+12h$ and $8+12h+6h^2$. At $-0.1$ these give 8, 6.8 and 6.86. Subtract each from $1.9^3=6.859$ to get $-1.141$, 0.059 and $-0.001$.
    ]
    #solution([2.9])[
      All derivatives at zero have value 1, giving $1+h+h^2/2$. The quotient equals $1/2+E_2(h)/h^2$. The second term tends to zero, leaving $1/2$.
    ]
    #solution([2.10])[
      The errors are $h^2(-2+5h)$ and $5h^3$. For $h>0$ compare $abs(-2+5h)$ with $5h$. Subtracting their squares gives $4-20h$. This vanishes at $h=1/5$. Below this positive threshold the quadratic wins. Above it the linear model wins.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[
      Set $h=x+2$. Division by the factorials gives $3-h+3h^2-h^4$. At $-1.8$ the step is 0.2, giving $3-0.2+0.12-0.0016=2.9184$.
    ]
    #solution([3.2])[
      Multiply the coefficient of $(x-1)^k$ by $k!$. The values are $2,0,-6,0,0,600$. In particular $5 dot 5!=600$.
    ]
    #solution([3.3])[
      The difference has zero coefficients on powers zero through three of $x-2$. It must be $C(x-2)^4$ for some real $C$. Matching fourth derivatives gives $24C=0$, so the polynomials are identical.
    ]
    #solution([3.4])[
      Each derivative at 1 equals $e$. With $h=x-1$ the polynomial is
      $ e(1+h+h^2/2+h^3/6). $
      Put $h=-0.1$ to get $e(1-0.1+0.005-0.001/6) approx 0.90483333 e$.
    ]
    #solution([3.5])[
      Write $h=x-pi/2$. Since $cos(pi/2+h)=-sin h$, the polynomial is $-h+h^3/6$. The fourth coefficient vanishes, so the degree is three. At $h=0.1$ the prediction is about $-0.0998333$.
    ]
    #colbreak()
    #solution([3.6])[
      Write $1/(2+h)=(1/2)/(1+h/2)$. The cubic is
      $ P=1/2-h/4+h^2/8-h^3/16. $
      Multiplication gives $(2+h)P=1-h^4/16$, so the signed error is $h^4/(16(2+h))$ for $h != -2$.
    ]
    #solution([3.7])[
      The factors $1/3,-2/3,-5/3$ give
      $ 1+x/3-x^2/9+5x^3/81. $
      Since $8.24=8(1+0.03)$, double the value at 0.03 to obtain approximately 2.01980333.
    ]
    #solution([3.8])[
      Substituting $u=x^2$ into $1-u^2/2$ gives $1-x^4/2$. The cubic coefficient of the cosine is zero, so there is no $x^6$ term. The next nonzero term has degree eight.
    ]
    #solution([3.9])[
      Add the fourth-order logarithm polynomial to its product with $x$, discarding degree five. This gives
      $ x+x^2/2-x^3/6+x^4/12. $
      Its derivative $1+x-x^2/2+x^3/3$ agrees through degree three with $1+ln(1+x)$, the derivative of the original function.
    ]
    #solution([3.10])[
      Each factor supplies $x^2/2$ times the other's constant. Together with $x dot x$ this gives $2x^2$. Squaring $1+x+x^2/2$ through degree two yields $1+2x+2x^2$. Substitution of $2x$ into $1+x+x^2/2$ gives the same result.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[
      Put $h=x-2$. Expanding gives $8+12h+6h^2+h^3$, hence $R_2=h^3$. Solving $abs(h)^3<=0.008$ gives the largest radius $0.2$.
    ]
    #solution([4.2])[
      The change is $3-2=1$. By the Mean Value Theorem $1=5/(2 sqrt(xi))$, so $xi=25/4$, strictly between 4 and 9.
    ]
    #solution([4.3])[
      The tangent is zero and $f''(t)=12t^2$. Hence $16=12xi^2 dot 4/2$, giving $xi^2=2/3$. Only $sqrt(2/3)$ lies in $(0,2)$.
    ]
    #solution([4.4])[
      Set $u=t-1$. The tangent is $1+3u$, leaving $3u^2+u^3$. Since $u=2$ at the target, $K=20/4=5$. Thus
      $ H(t)=u^3-2u^2. $
      The interior zero of $H'=u(3u-4)$ is at $u=4/3$, so $c=7/3$. Solving $H''=6u-4=0$ gives $xi=1+2/3=5/3$.
    ]
    #solution([4.5])[
      The fifth derivative has magnitude at most 1. Solve $r^5/120<=10^(-5)$ to obtain
      $ r <= root(5,0.0012) approx 0.26052. $
      Use the exact root for the largest radius.
    ]
    #colbreak()
    #solution([4.6])[
      The bound $2(0.2)^(n+1)/(n+1)!$ decreases since its successive ratio is $0.2/(n+2)$. At orders four and five it is about $5.33 times 10^(-6)$ and $1.78 times 10^(-7)$ respectively. The first certified order is five.
    ]
    #solution([4.7])[
      The prediction is $2-0.2/4=1.95$. Since $f''(t)=-1/(4t^(3/2))$ is negative, the prediction is high. Its greatest derivative magnitude on the interval occurs at 3.8. Put
      $ B=0.2^2/(8 dot 3.8^(3/2)). $
      The root lies in $[1.95-B,1.95]$.
    ]
    #solution([4.8])[
      The second derivative has maximum magnitude $1/(1-r)^2$. Thus require
      $ r^2/(2(1-r)^2)<=1/200. $
      Taking positive square roots gives $r/(1-r)<=1/10$, or $0<r<=1/11$.
    ]
    #solution([4.9])[
      The interval contains zero, where the function is undefined. The theorem does not apply. The tangent at $-1$ gives $-1-(1+1)=-3$ at 1. The signed error is $1-(-3)=4$.
    ]
    #solution([4.10])[
      All derivatives of the added function vanish at zero, so the polynomials coincide. At 1 the cosine remainder has magnitude at most $1/(n+1)!$, tending to zero. The remainder for $g$ adds $f(1)=e^(-1)$ to it, so its limit is $e^(-1)$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[
      For $abs(h)<1$ we have $2-h>1$. Choose $delta=1$ and $C=1$. Dividing by $h^3$ gives $1/(2-h) -> 1/2$, so the little-o claim fails.
    ]
    #solution([5.2])[
      The ratios to $h^2$ are $h^2$, 3 and $1/sqrt(abs(h))$. The first tends to zero, so both statements hold. The second is bounded and nonzero, so only big O holds. The last is unbounded, so neither holds.
    ]
    #solution([5.3])[
      Choose $r(h)=abs(h)^(3/2)$. The ratio to $h$ has magnitude $sqrt(abs(h)) -> 0$. The ratio to $h^2$ grows as $1/sqrt(abs(h))$, with no fixed upper bound.
    ]
    #solution([5.4])[
      The expansion tends to 2. Continuity is necessary for differentiability, so set $f(3)=2$. The difference quotient then becomes $5+o(1)$, giving $f'(3)=5$.
    ]
    #solution([5.5])[
      Addition gives $2+3h^2+O(h^3)$. In the product the linear terms cancel. The quadratic coefficient is $4-4-1=-1$, so $A B=1-h^2+O(h^3)$.
    ]
    #colbreak()
    #solution([5.6])[
      Multiply $1+2h$ by $1+h+h^2+O(h^3)$ to obtain $1+3h+3h^2+O(h^3)$. Multiplying the polynomial by $1-h$ gives $1+2h-3h^3$. Thus the exact remainder is $3h^3/(1-h)$, of order $O(h^3)$.
    ]
    #solution([5.7])[
      The numerator is $h^3/3+O(h^4)$, so the limit is $1/3$. For a direct check, the original form is $0/0$. Differentiating gives
      $ (1/(1+h)-1+h)/(3h^2)=1/(3(1+h)) $
      for small nonzero steps. This tends to $1/3$.
    ]
    #solution([5.8])[
      Subtract $h-h^3/2+O(h^5)$ from $h-h^3/6+O(h^5)$. The result is $h^3/3+O(h^5)$. After division the quotient is $1/3+O(h^2)$, with limit $1/3$.
    ]
    #solution([5.9])[
      The leading terms are $h^2/2$ and $h^3/6$. The quotient is $(3/h)(1+O(h^2))$. The second factor tends to 1, so the left limit is $-infinity$ and the right limit is $+infinity$.
    ]
    #solution([5.10])[
      The expression equals
      $ (1-a)h+(1/2-b)h^2+h^3/6+O(h^4). $
      Both displayed coefficients through degree two must vanish. Thus $a=1$ and $b=1/2$. Dividing the remaining terms by $h^3$ gives $1/6+O(h)$, with limit $1/6$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[
      Start with 3 and use coefficients $0,-2,5,-1$. Multiplying by $-2$ and adding the next coefficient gives $-6,10,-15,29$. The standard loop uses four multiplications and four additions. The addition of zero can be omitted.
    ]
    #solution([6.2])[
      Multiply the current term by $0.5/k$ at step $k$. Including the initial term, the sum is
      $ 1+1/2+1/8+1/48+1/384=633/384=211/128. $
    ]
    #solution([6.3])[
      The third derivative at zero vanishes, so the quadratic is also the order-three polynomial. The fourth derivative is cosine. Hence the uniform bound is $0.2^4/24=1/15000<0.0001$.
    ]
    #solution([6.4])[
      The sum rounds to 1.000, giving zero directly. The alternative adds 0.0006000 and 0.00000009, giving 0.0006001 after rounding. The exact answer is 0.00060009. The absolute errors are 0.00060009 and $10^(-8)$ respectively.
    ]
    #solution([6.5])[
      Multiply by the conjugate divided by itself. The numerator simplifies exactly to 1, giving
      $ 1/(sqrt(x+1)+sqrt(x)). $
      The denominator adds two positive values, avoiding the loss of digits from subtracting close roots.
    ]
    #colbreak()
    #solution([6.6])[
      Subtract the fractions before dividing by the step. This gives
      $ D_+ = -1/(1+h), quad D_- = -1/(1-h), $
      $ D_0 = -1/(1-h^2). $
      The true slope is $-1$. The absolute errors are $h/(1+h)$, $h/(1-h)$ and $h^2/(1-h^2)$. Their leading powers are $h,h,h^2$ respectively.
    ]
    #solution([6.7])[
      The forward slope is $0.66/0.2=3.3$ m/s. The backward slope is $0.54/0.2=2.7$ m/s. The central slope is $1.20/0.4=3$ m/s. Reading errors alone contribute at most $0.004/0.4=0.01$ m/s.
    ]
    #solution([6.8])[
      Solve $8h-10^(-6)/h^2=0$ to obtain $h=0.005$. The derivative changes from negative to positive. The minimum bound is $0.0001+0.0002=0.0003$.
    ]
    #solution([6.9])[
      Subtract the first two equations to get $0.03=C(0.04-0.01)$. Hence $C=1$ and $L=2.01-0.01=2$. The third prediction is $2+0.05^2=2.0025$, as observed.
    ]
    #solution([6.10])[
      Both numerators vanish, giving slopes of zero and absolute errors of 1. A smaller step may leave both values rounded to 1 again. Increase the step or use an expression that computes the small increment directly.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[
      The length is 1500 mm. The bound is $1500(0.08)^3/6=0.128$ mm, so the 0.15 mm tolerance is guaranteed.
    ]
    #solution([7.2])[
      The tangent is $125-15.625(T-8)$, giving 123.75 Hz. The signed error is
      $ 1000/8.08-123.75=5/404 " Hz". $
      It is positive because the graph is concave up and lies above its tangent.
    ]
    #solution([7.3])[
      The inequality $-1<1-k<1$ gives $0<k<2$. The multiplier is negative for $k>1$, in particular for $1<k<2$ within that range. At 2 its magnitude is 1, so the strict contraction test is inconclusive.
    ]
    #solution([7.4])[
      The slope vanishes and $J''(0)=10>0$, so zero is a strict local minimum. At 0.2 the model gives 20.2 and the exact cost is $20.2-0.032=20.168$. Since $J(2)=20+20-32=8$, zero is not a global minimum.
    ]
    #solution([7.5])[
      The quadratic is $2x^2-4x$ and its minimum is at 1. The true cost drops from 0 to $1+2-4=-1$. But $J'(1)=4+4-4=4$, so this point is not stationary.
    ]
    #colbreak()
    #solution([7.6])[
      The cubic bound is $50(0.1)^4/24=1/4800$. Adding 0.0005 gives about 0.0007083, below 0.001. This assumes no additional error sources.
    ]
    #solution([7.7])[
      Multiplying each geometric polynomial by $1-h$ leaves $1-h^(n+1)$. The maximum absolute error occurs at $h=0.03$ since the numerator magnitude is maximal and the denominator minimal there. The errors in hertz are
      $ 100(0.03)^3/0.97 approx 0.002784, $
      $ 100(0.03)^4/0.97 approx 0.00008351. $
      Only the cubic meets the requirement over the whole interval.
    ]
    #solution([7.8])[
      The slope magnitude $1000/T^2$ is greatest at 9. The Mean Value Theorem bounds the frequency discrepancy by $(1000/81)0.001=1/81$ Hz, about 0.01235 Hz.
    ]
    #solution([7.9])[
      Differentiating gives $6-2t$. Add 5 for the initial position, giving $5+6t-t^2$. The velocity changes from positive to negative at 3 s, giving the maximum position $5+18-9=14$ m.
    ]
    #solution([7.10])[
      The increasing rate takes values 20, 21.5, 23, 24.5 and 26. Multiply the sums of the first four and last four rates by 0.5 s to obtain 44.5 and 47.5 cycles. The derivative of $20t+1.5t^2$ is the stated rate. Its increase is $40+6=46$ cycles, between the bounds.
    ]
  ]
]
