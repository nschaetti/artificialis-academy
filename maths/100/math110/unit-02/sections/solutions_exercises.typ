#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      The initial value is 5. The second value is $5+4h+h^2$, giving a slope of $4+h$ for $h != 0$. The four slopes are 3, 3.9, 4.1 and 5. The limiting slope is 4 since the error is $abs(h)$.
    ]

    #solution([1.2])[
      The quotient $(h^3-2h)/h=h^2-2$ tends to $-2$. The tangent is $y=-2x$. Subtracting its height from the height of the curve gives $x^3$. This is negative on the left and positive on the right, so the curve crosses its tangent.
    ]

    #solution([1.3])[
      We have $f(-1)=14$ and
      $ f(-1+h)=14-10h+3h^2. $
      The quotient is $-10+3h$, so $f'(-1)=-10$. The line through $(-1,14)$ is $y-14=-10(x+1)$, or $y=-10x+4$.
    ]

    #solution([1.4])[
      The starting value is $1/2$. Exclude $h=-2$ because the second input would be $-1$, and $h=0$ because the increment must be non-zero. Then
      $ (1/(2+h)-1/2)/h
         =(-h)/(2(2+h)h)
         =-1/(2(2+h)). $
      The derivative is $-1/4$.
    ]

    #colbreak()
    #solution([1.5])[
      For $x>=0$ with $x != 9$, rationalise to get
      $ (sqrt(x)-3)/(x-9)=1/(sqrt(x)+3). $
      As $x -> 9$ this tends to $1/6$. Setting $x=9+h$ gives
      $ (sqrt(9+h)-3)/h=1/(sqrt(9+h)+3) $
      for $h>=-9$, $h != 0$. The limit at zero is again $1/6$.
    ]

    #solution([1.6])[
      Both heights are 17 m. The net displacement is zero, so the average velocity is 0 m/s. Since $z(1+h)=17-2h+h^2$, the quotient is $-2+h$ and $z'(1)=-2$ m/s. The lift descends to 16 m at two seconds and then rises to its earlier height.
    ]

    #solution([1.7])[
      Example 1.5 gives slope 12. The lines are
      $ y-8 &=12(x-2), \
        y-8 &=-1/12 (x-2). $
      For intersections with the tangent, set $x^3=12x-16$. Factoring gives $(x-2)^2(x+4)=0$. The other intersection is $(-4,-64)$.
    ]

    #solution([1.8])[
      The first quotient is $abs(h)/h$, with left and right limits $-1$ and 1. There is no unique tangent or normal. The second quotient is $h^2/h=h$, with limit zero. The tangent is $y=2$ and the normal is $x=1$. A minimum alone does not ensure a horizontal tangent.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[
      Draw horizontal segments at heights $4/2=2$ on $(-2,0)$, 0 on $(0,1)$ and $-4/2=-2$ on $(1,3)$. Leave the points at 0 and 1 open since adjacent slopes disagree. The inward slopes at the endpoints are 2 and $-2$.
    ]

    #solution([2.2])[
      For $h != 0$, subtracting $f(x)+c$ from $f(x+h)+c$ cancels both constants. The resulting quotient is identical to that of $f$. Thus both limits agree wherever the derivative exists.
    ]

    #solution([2.3])[
      Expansion gives
      $ p(x+h)-p(x)=4x h+2h^2-3h. $
      Divide by $h$ to get $4x+2h-3$. The limit is $4x-3$. The slope vanishes at $x=3/4$. Substitution into the original function gives the point $(3/4,23/8)$.
    ]

    #solution([2.4])[
      Set $u=x+h$. After cancelling $u-x=h$ the quotient is
      $ u^4+u^3 x+u^2 x^2+u x^3+x^4. $
      Each term tends to $x^4$. Thus $f'(x)=5x^4$ and $f'(-1)=5$.
    ]

    #solution([2.5])[
      Fix $x != 3$. Require $h != 0$ and $h != 3-x$. Combining the fractions gives a quotient of
      $ (-h)/(h(x+h-3)(x-3)). $
      The limit is $-1/(x-3)^2$ on $RR without \{3\}$.
    ]

    #colbreak()
    #solution([2.6])[
      For $x> -1/2$, rationalising gives
      $ (2h)/(h(sqrt(2x+2h+1)+sqrt(2x+1))). $
      The limit is $1/sqrt(2x+1)$. The original domain includes $-1/2$, where the right quotient is $sqrt(2h)/h=sqrt(2)/sqrt(h)$. It grows without bound. The derivative domain is $(-1/2,+infinity)$.
    ]

    #solution([2.7])[
      The quotient is $(8t h+4h^2-8h)/h$. Its limit gives
      $ s'(t)=(dif s)/(dif t)=dot(s)(t)=8t-8. $
      At two seconds the velocity is 8 m/s.
    ]

    #solution([2.8])[
      Since $abs(f(x))<=abs(x)$, the limit is $0=f(0)$. The quotient is $cos(1/h)$. For positive integers $n$, choose $h=1/(2n pi)$ and $h=1/((2n+1)pi)$. The slopes are respectively 1 and $-1$ for arbitrarily small increments. No derivative exists at zero.
    ]

    #solution([2.9])[
      The left branch is $2-x$ and the right branch is $x-2$. At 0 the inward slope is $-1$ and at 5 it is 1. At 2 the left derivative is $-1$ and the right derivative is 1, so there is a corner.
    ]

    #solution([2.10])[
      The value at $-1$ is 2, requiring $-a+b=2$. The left quotient is $(-2h+h^2)/h=-2+h$. With continuity imposed, the right quotient is $a h/h=a$. Thus $a=-2$ and $b=0$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[
      For all real $x$, $P'(x)=20x^4-6x+2$. The point is $(1,-4)$ and the slope is 16. The tangent is $y+4=16(x-1)$.
    ]

    #solution([3.2])[
      The product rule gives $2x(3x-1)+3(x^2+2)=9x^2-2x+6$. Expanding first gives $3x^3-x^2+6x-2$, with the same derivative for all real inputs.
    ]

    #solution([3.3])[
      The rates contribute $0.4(5)=2$ and $8(-0.3)=-2.4$ square metres per second. The area is decreasing at 0.4 square metres per second. The calculation applies at the specified instant.
    ]

    #solution([3.4])[
      The polynomial is differentiable everywhere. At 2, both terms that retain $x-2$ vanish. The remaining term gives $1(2+1)(2^2+4)=24$.
    ]

    #solution([3.5])[
      Exclude 0 and 3. The reciprocal rule gives
      $ -(2x-3)/(x^2-3x)^2. $
      The numerator vanishes at $3/2$, where the denominator is non-zero. This is the only horizontal tangent.
    ]

    #colbreak()
    #solution([3.6])[
      For $x != 1$ the quotient rule yields
      $ (4x(x-1)-(2x^2+3))/(x-1)^2
        = (2x^2-4x-3)/(x-1)^2. $
      Division gives $2x+2+5/(x-1)$, whose derivative is $2-5/(x-1)^2$. Putting it over the common denominator confirms the result.
    ]

    #solution([3.7])[
      The quotient equals $x+3$ for $x != 3$, so $H'(x)=1$ on that domain. Since $H(3)$ is undefined, $H'(3)$ does not exist. Assigning the value 6 gives an extension with derivative 1 everywhere, including at 3.
    ]

    #solution([3.8])[
      The reciprocal terms exclude zero and the square root requires $x>=0$. For $x>0$ the derivative is
      $ -6/x^4+5/x^2+1/(2sqrt(x)). $
      At 1 the value is $-6+5+1/2=-1/2$.
    ]

    #solution([3.9])[
      At $-8$, the value is $(-2)^5=-32$ and the slope is $5/3 (-8)^(2/3)=20/3$. The tangent is $y+32=20/3 (x+8)$. At zero the quotient $h^(5/3)/h=h^(2/3)$ tends to zero. The derivative exists throughout the real line.
    ]

    #solution([3.10])[
      For $x != 0$ the product equals $x$, so its derivative is 1. Multiplying the derivatives gives $2x(-1/x^2)=-2/x$. This equals 1 at $-2$ but gives $-2$ at 1. A rule must hold at every allowed input.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[
      Taking the reciprocal last gives
      $ f(g(x))=1/(x^2-4), quad x!=plus.minus 2. $
      The slope is $-2x/(x^2-4)^2$ on this domain. In the other order $g(f(x))=1/x^2-4$ for $x!=0$. Its slope is $-2/x^3$ there. The excluded inputs arise at the reciprocal step in each calculation.
    ]

    #solution([4.2])[
      For $t>0$, $A'(t)=2 pi r(t) dot 2t$. At two seconds the radius is 6 cm and its rate is 4 cm/s. This gives $48 pi$ square centimetres per second. Expanding $A=pi(4+4t^2+t^4)$ gives $A'=pi(8t+4t^3)$, in agreement.
    ]

    #solution([4.3])[
      The successive inputs to $g$, $f$ and $p$ are 1, 4 and 3. Thus the slope is
      $ p'(3)f'(4)g'(1)=(-1) dot 5 dot (-2)=10. $
      The two negative rates reverse the direction of change twice.
    ]

    #solution([4.4])[
      The student found the rate with respect to $u=x^2+3$. Multiplication by $2x$ gives $10x(x^2+3)^4$ for all real $x$. At zero this gives 0, as expected for a differentiable even function. The proposed expression gives $5 dot 3^4=405$.
    ]

    #solution([4.5])[
      The radicand requires $-3/2<=x<=3/2$. In the interior the derivative is
      $ (-8x)/(2sqrt(9-4x^2))=(-4x)/sqrt(9-4x^2). $
      At the left endpoint the right quotient is $sqrt(12h-4h^2)/h$ for $h>0$. It tends to $+infinity$. At the right endpoint the left quotient $sqrt(-12h-4h^2)/h$ for $h<0$ tends to $-infinity$. Neither slope is finite.
    ]

    #colbreak()
    #solution([4.6])[
      Take $u=3+(1-x)^2$. Then $u'=-2(1-x)$ and the outer rate is $-3u^(-4)$. Their product is
      $ 6(1-x)/(3+(1-x)^2)^4. $
      The denominator is positive everywhere. The only zero is at $x=1$, where the horizontal tangent is $y=1/27$.
    ]

    #solution([4.7])[
      For $x>-3/2$ the square root has slope $2/(2sqrt(2x+3))$. The product rule gives
      $ 2x sqrt(2x+3)+(x^2+1)/sqrt(2x+3). $
      At $a=-3/2$ the function is zero. For $h>0$ the quotient is $((a+h)^2+1)sqrt(2)/sqrt(h)$. The first factor tends to $13/4$, so the quotient tends to $+infinity$.
    ]

    #solution([4.8])[
      Set $u=x^2+4$. The denominator $u^3$ has derivative $6x u^2$. The quotient rule gives
      $ (2u^3-(2x+1)6x u^2)/u^6
        &=(2u-6x(2x+1))/u^4 \
        &=(8-10x^2-6x)/(x^2+4)^4. $
      Cancellation is valid for all real $x$ since $u>=4$.
    ]

    #solution([4.9])[
      At zero the inner rate is $3x^2=0$ and the outer rate is $2u+2=2$. The total rate is zero. To recover the outer rate by division would require dividing zero by zero. All three derivative formulas exist for all real inputs.
    ]

    #solution([4.10])[
      Both inner functions reach zero, where the outer absolute value has one-sided slopes $-1$ and 1. Since $x^2>=0$, $F(x)=x^2$ and $F'(x)=2x$ everywhere, including zero. For $G$ the quotient $abs(h)/h$ has different one-sided limits. Its derivative exists only away from zero, with value $-1$ on the left and 1 on the right.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[
      For all real $t$, $H'=6cos(2t-pi/6)$. At zero this is $3sqrt(3)$ m/s. The first positive zero occurs at $2t-pi/6=pi/2$, so $t=pi/3$ seconds.
    ]

    #solution([5.2])[
      Subtraction gives $sec x tan x-sec^2 x=(sin x-1)/cos^2 x$. Wherever $cos x!=0$, the numerator is strictly negative since $sin x=1$ would force $cos x=0$.
    ]

    #solution([5.3])[
      Set $u=2h ln 3$. The first expression is $2ln 3 dot (e^u-1)/u$, tending to $2ln 3$. The second is
      $ 3/2 dot (e^(3h)-1)/(3h) dot (2h)/(sin(2h)) -> 3/2. $
      Each variable factor tends to one.
    ]

    #solution([5.4])[
      Solve $e^(-0.3t)=1/4$ to obtain $t=(ln 4)/0.3 approx 4.62$ s. The rate is $-0.3 S(t)$ for $t>0$ and from the right at zero. At 30 V it is $-9$ V/s.
    ]

    #solution([5.5])[
      Both summands increase strictly. Their sum is continuous with limits $-infinity$ and $+infinity$ at the two ends. Its slope $e^x+1$ never vanishes, so the inverse is differentiable everywhere. Since $f(0)=1$ and $f(1)=e+1$, the slopes are $1/2$ and $1/(e+1)$ respectively.
    ]

    #solution([5.6])[
      Subtract $ln abs(x+1)$ from $ln abs(x-1)$. This gives
      $ 1/(x-1)-1/(x+1)=2/(x^2-1) $
      for $x!=plus.minus 1$. Without absolute values the ratio must be positive, requiring $abs(x)>1$.
    ]

    #colbreak()
    #solution([5.7])[
      Require $cos x>0$, so $-pi/2+2k pi<x<pi/2+2k pi$ for integers $k$. The derivative there is $-tan x/(ln 3)$, giving $-sqrt(3)/(ln 3)$ at $pi/3$.
    ]

    #solution([5.8])[
      On the first interval up to $pi/2$ the returned angle is $x$. Beyond that point it is $pi-x$ up to $3pi/2$. The slopes are 1 and $-1$. They disagree at $pi/2$, so there is no derivative at the peak.
    ]

    #solution([5.9])[
      Divide numerator and denominator by $e^x$ to obtain
      $ e^x/(1+e^(2x))=1/(e^(-x)+e^x)=1/(2cosh x). $
      This holds on $RR$. Replacing $x$ by $-x$ just interchanges the two terms.
    ]

    #solution([5.10])[
      The slope $sinh(x/4)$ exists everywhere. Put $z=e^(x/4)>0$. Then $z-1/z=2$, so $z=1+sqrt(2)$ after discarding the negative root. Hence $x=4ln(1+sqrt(2))$ metres.
    ]

    #solution([5.11])[
      Since $cosh x>0$, the slope is $tanh x$ everywhere. Write it as $(e^(2x)-1)/(e^(2x)+1)$. At $-infinity$ this tends to $-1$. Dividing through by $e^(2x)$ gives limit 1 at $+infinity$.
    ]

    #solution([5.12])[
      The first requires $abs(x)>=1$. Its slope is $2x/sqrt(x^4-1)$ for $abs(x)>1$. At either end the secant quotient factors into the secant slope of $op("arcosh")$ from input 1 and the square function's secant slope. The former tends to $+infinity$, the latter to $-2$ at $-1$ or 2 at 1. Neither endpoint has finite slope. The second has slope $2x/sqrt(1+x^4)$ on all of $RR$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[
      The branches $y=plus.minus sqrt(20-x^2)/2$ have slopes $minus.plus x/(2sqrt(20-x^2))$ for $abs(x)<sqrt(20)$. At 2 the heights are $2$ and $-2$, with slopes $-1/4$ and $1/4$. Implicitly $2x+8y y'=0$ gives $-x/(4y)$, confirming both values.
    ]

    #solution([6.2])[
      The two sides both equal $27/4$. Dividing the derivative equation by 3 gives
      $ x^2+y^2 y'=y+x y'. $
      Thus $y'=(y-x^2)/(y^2-x)$ if $y^2!=x$. At the given point the slope is $(-3/4)/(3/4)=-1$, so the tangent is $X+Y=3$. At zero the equation gives $0=0$ and does not select a slope.
    ]

    #solution([6.3])[
      Require $y>0$. From $y+x y'+y'/y=0$ we get $y'=-y/(x+1/y)$ when $x+1/y!=0$. At $(2,1)$ the slope is $-1/3$.
    ]

    #solution([6.4])[
      The slope from Exercise 6.1 vanishes at $x=0$, giving the lines $Y=plus.minus sqrt(5)$. For $x!=0$, reversing variables gives $dif x/dif y=-4y/x$. This vanishes at $y=0$, giving vertical lines $X=plus.minus sqrt(20)$.
    ]

    #solution([6.5])[
      Near zero use $y=plus.minus x sqrt(1+x)$. These two functions cover the curve even though they swap their vertical order at zero. Their slopes at zero are the limits of $plus.minus h sqrt(1+h)/h$, namely 1 and $-1$. The tangents are $Y=X$ and $Y=-X$.
    ]

    #colbreak()
    #solution([6.6])[
      Away from 1 and $-2$,
      $ y'/y=3/(x-1)+2/(x+2). $
      Multiplication and factoring give $y'=(x-1)^2(x+2)(5x+4)$. The product rule gives
      $ 3(x-1)^2(x+2)^2+2(x-1)^3(x+2) $
      everywhere. Both terms vanish at each excluded point, so the factored result holds on $RR$.
    ]

    #solution([6.7])[
      For every real $x$, $ln y=2x-1/2 ln(1+x^2)$. The relative rate is $2-x/(1+x^2)$, giving $3/2$ at 1. Multiply by $e^2/sqrt(2)$ to obtain the slope $3e^2/(2sqrt(2))$.
    ]

    #solution([6.8])[
      Require $x> -1/2$. The exponent stays fixed and the inner rate is 2. Thus
      $ y'=-2sqrt(3)(2x+1)^(-sqrt(3)-1). $
      The power is positive, so the slope is strictly negative throughout this interval.
    ]

    #solution([6.9])[
      Write $ln y=(ln x)/x$. The quotient rule gives $y'/y=(1-ln x)/x^2$ for $x>0$. Thus
      $ y'=x^(1/x)(1-ln x)/x^2. $
      Only $1-ln x$ can vanish. The horizontal tangent occurs at $x=e$.
    ]

    #solution([6.10])[
      Since $2+sin x>=1$, the formula holds on $RR$.
      $ y'=y (ln(2+sin x)+(x cos x)/(2+sin x)). $
      At zero this gives $ln 2$. At $pi$ it gives $2^pi(ln 2-pi/2)$. The exponent changes from 0 to $pi$, and the rate of the base changes from 1 to $-1$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[
      Each differentiation of $p(x)e^x$ replaces $p$ by $p'+p$. Hence
      $ f'&=(x^2+2x)e^x, \
        f''&=(x^2+4x+2)e^x, \
        f'''&=(x^2+6x+6)e^x. $
      At zero the third derivative is 6.
    ]

    #solution([7.2])[
      Each step supplies $-3$, giving $(-3)^n e^(-3x)$. For sine, $17=4 dot 4+1$. The cycle leaves cosine and the inner derivative supplies 17 factors of 2. At zero the value is $2^17=131072$.
    ]

    #solution([7.3])[
      Velocity is $3t^2-6t$ and acceleration is $6t-6$. At $t=1.5$ these are $-2.25$ m/s and $3$ m/s². Velocity is negative nearby, so speed is $-s'$. Its rate is $-3$ m/s², a decrease.
    ]

    #solution([7.4])[
      At zero the difference quotient is zero for $h<0$ and $h$ for $h>0$. Both tend to zero. The derivative is zero for $x<=0$ and $2x$ for $x>0$, continuous at zero. Thus $f in C^1 (RR)$. The next one-sided quotients are 0 and 2, so the function fails to be twice differentiable there.
    ]

    #solution([7.5])[
      Since $f'(2)=12$, $dif y=12h$. Expansion gives
      $ Delta y=(2+h)^3-8=12h+6h^2+h^3. $
      The error is $6h^2+h^3$. Division by $h!=0$ gives $6h+h^2 -> 0$.
    ]

    #colbreak()
    #solution([7.6])[
      At 1 the value is zero and the slope is 1. Thus $L(x)=x-1$ gives $0.03$ and $-0.03$. The exact sum is $ln(1.03 dot 0.97)=ln(0.9991)<0$. Opposite steps do not make the inputs reciprocals.
    ]

    #solution([7.7])[
      The absolute value of the quotient at zero is $abs(h)^(3/2)/abs(h)=sqrt(abs(h)) -> 0$. The tangent is $Y=0$. The error divided by $h^2$ is $1/sqrt(abs(h))$, unbounded as $h -> 0$. A first-order approximation need not have a quadratic error bound.
    ]

    #solution([7.8])[
      For $V'=4pi r^2$ the estimated absolute uncertainty is $4pi dot 36 dot 0.03=4.32pi$ cm³. Divide by $288pi$ cm³ to get $0.015$, or 1.5%. This is three times the relative radius uncertainty.
    ]

    #solution([7.9])[
      The derivative is $-0.2 dot 62e^(-0.2t)$. Since $T-18=62e^(-0.2t)$, the law holds for every $t$. At zero $18+62=80$. The exponential tends to zero as $t -> infinity$, so the limiting value is 18.
    ]

    #solution([7.10])[
      Differentiating twice gives
      $ y'&=-3A sin(3t)+3B cos(3t), \
        y''&=-9A cos(3t)-9B sin(3t). $
      Thus $y''=-9y$ for every $t$. At zero $y(0)=A$ and $y'(0)=3B$. The conditions give $A=2$, $B=-2$, so the required function is $2cos(3t)-2sin(3t)$.
    ]
  ]
]
