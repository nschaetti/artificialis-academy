#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      At $h=-0.5$ the second point is $(0.5,0.25)$. The slope is $(-0.75)/(-0.5)=1.5$. At $h=-0.1$ the point is $(0.9,0.81)$ and the slope is $(-0.19)/(-0.1)=1.9$. Both changes are negative, so their ratio is positive.
    ]

    #solution([1.2])[
      The slope is $(h^3-h^2)/h=h^2-h$ for $h != 0$. Its limit is zero, so the tangent is $y=0$. Factoring $x^3-x^2=x^2(x-1)$ shows that the tangent meets the curve again at $(1,0)$.
    ]

    #solution([1.3])[
      The initial value is $g(-1)=3$. Expanding gives
      $ g(-1+h)=5-2(-1+h)^2
        =3+4h-2h^2. $
      The quotient is $(4h-2h^2)/h=4-2h$ for non-zero $h$. At $h=0.5$ it gives 3. Directly, $g(-0.5)=4.5$, so the slope is $(4.5-3)/0.5=3$.
    ]

    #solution([1.4])[
      The new input must satisfy $4+h>=0$, and we exclude zero increments. Thus $h in [-4,0) union (0,+infinity)$. Multiplication by the conjugate gives
      $ (sqrt(4+h)-2)/h
        =h/(h(sqrt(4+h)+2))
        =1/(sqrt(4+h)+2). $
      The limit is $1/4$.
    ]

    #colbreak()
    #solution([1.5])[
      Expanding gives
      $ (2+h)^3=8+12h+6h^2+h^3. $
      Subtract 8 and divide by $h != 0$. The quotient is $12+6h+h^2$, which approaches 12. This agrees with the moving-input calculation.
    ]

    #solution([1.6])[
      Since $s(t)=(t-3)^2$, we have $s(3)=0$ m and $s(3+h)=h^2$. The quotient is $h$, with limit 0 m/s. Both $s(2.9)$ and $s(3.1)$ equal 0.01 m. The trolley reaches the origin and reverses direction. It does not stay there for any positive interval.
    ]

    #solution([1.7])[
      The point is $(2,1/2)$ and the slope is $-1/4$. The equations are
      $ y-1/2 &= -1/4 (x-2), \
        y-1/2 &= 4(x-2). $
      Substituting 2 for $x$ gives $y=1/2$ in both lines. The slopes multiply to $-1$.
    ]

    #solution([1.8])[
      The first formula becomes $y=(x-2)^3+1$. At $(2,1)$ the derivative is zero, the tangent is $y=1$ and the normal is $x=2$.

      The second becomes $y=root(3,x-2)+1$. Its tangent is $x=2$ and its normal is $y=1$. There is no finite derivative. Translation changes the position of each graph while preserving the secant directions.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[
      The heights are $3,0,-1,0,3$. The slopes are $-4,-2,0,2,4$. The first graph is a parabola with vertex $(0,-1)$. The second is a straight line through the origin. The slope of the parabola vanishes at $x=0$.
    ]

    #solution([2.2])[
      One possible graph is the falling line $y=4-2x$. It is positive before 2, zero at 2 and negative afterwards. Raising both endpoints of any secant by 5 leaves its slope unchanged, so the derivative graph stays fixed.
    ]

    #solution([2.3])[
      The volume change is $-3h$. Dividing by $h != 0$ gives $-3$ litres per minute, also the limit. The tank loses three litres each minute. Changing the initial volume leaves this rate unchanged.
    ]

    #solution([2.4])[
      The change is $6x h+3h^2-12h$. Divide by $h$ and take the limit to obtain $6x-12$. This vanishes at 2. Since $q(2)=-4$, the tangent is $y=-4$.
    ]

    #solution([2.5])[
      The quotient becomes
      $ (x+h)^3+(x+h)^2 x+(x+h)x^2+x^3. $
      Each term tends to $x^3$, so $f'(x)=4x^3$. At $-2$ the slope is $-32$. The curve falls as the input moves towards zero from the left.
    ]

    #solution([2.6])[
      The slopes are 1 and $1/4$ respectively. At zero, $sqrt(h)/h=1/sqrt(h)$ for $h>0$. This grows without bound as $h -> 0^+$, giving a vertical direction.
    ]

    #colbreak()
    #solution([2.7])[
      We have $s'(t)=(dif s)/(dif t)=dot(s)(t)=2t-6$. At two seconds the position is $s(2)=1$ m. The velocity is $dot(s)(2)=-2$ m/s, directed towards decreasing position.
    ]

    #solution([2.8])[
      For $x != 2$ the rule is $x+2$. Continuity requires $k=4$. With this choice the quotient at 2 is $(4+h-4)/h=1$ for $h != 0$, so the derivative exists and equals 1.
    ]

    #solution([2.9])[
      Reflection across the horizontal axis changes the quotient to $-1/root(3,h)$. The left limit is $+infinity$ and the right limit is $-infinity$. The two branches form a cusp with a maximum at zero.
    ]

    #solution([2.10])[
      The quotient is $3+h cos(1/h)$. Its distance from 3 is at most $abs(h)$, so $H'(0)=3$. The tangent through the origin is $y=3x$.
    ]

    #solution([2.11])[
      At 0 the quotient becomes $-1/(sqrt(4-h)+2)$ after rationalisation, giving $-1/4$. At 4, $sqrt(-h)/h=-1/sqrt(-h)$ for $h<0$. The limit is $-infinity$, so no finite left derivative exists.
    ]

    #solution([2.12])[
      The value is $-2$, so $2a+b=-2$. On the right the quotient is $(h+h^2)/h=1+h$. On the left it is $(2a+b+2+a h)/h=a$. The common limit requires $a=1$, hence $b=-4$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[
      The midpoint velocity is $(2t+3)/2$, giving 3.5 m/s at two seconds. Equal velocities require $2t=3$, so $t=1.5$ s. The positions are 2.25 m and 8.5 m, still 6.25 m apart.
    ]

    #solution([3.2])[
      We obtain $R'(x)=-2+10x-4x^3$. Since $R(-1)=9$ and $R'(-1)=-8$, the tangent is $y-9=-8(x+1)$. Increasing the constant by 27 moves the tangent upwards by 27 without changing its slope.
    ]

    #solution([3.3])[
      The strips now have areas $3(0.1)=0.3$ and $5(0.05)=0.25$ square centimetres. The corner contributes $0.1(0.05)=0.005$. The total increase is 0.555 square centimetres. Each strip halves and the corner falls to one quarter.
    ]

    #solution([3.4])[
      Write $0=0.3(4)+6v'$. Hence $v'=-0.2$ cm/s. The height must decrease. This only fixes the rate at one instant. For example, maintaining these side rates for one second gives area $6.3(3.8)=23.94$ square centimetres, below 24.
    ]

    #solution([3.5])[
      Each term differentiates just one factor. At least one copy of $x-1$ remains in every term. Thus $G'(1)=0$. Since $G(1)=0$, the tangent is $y=0$.
    ]

    #colbreak()
    #solution([3.6])[
      For $x != 0$ the derivative is $-4x^3/x^8=-4x^(-5)$. For the other function the derivative is $-4x^3/(x^4+1)^2$. This formula is valid for all real inputs since $x^4+1>=1$.
    ]

    #solution([3.7])[
      The derivative is
      $ (3(x+2)-(3x-1))/(x+2)^2
        =7/(x+2)^2. $
      It is positive for every $x != -2$. Differentiating $3-7/(x+2)$ gives the same result by the reciprocal rule.
    ]

    #solution([3.8])[
      The simplified rule is $x^2-4$, with derivative $2x$ for $x != 0$. Setting the value at zero to $-4$ gives a polynomial extension whose derivative at zero is 0.
    ]

    #solution([3.9])[
      The expression is $x^2-2x^(-1)+x^(-3)$, so its derivative is $2x+2x^(-2)-3x^(-4)$. The quotient rule gives
      $ ((5x^4-4x)x^3-3x^2(x^5-2x^2+1))/x^6
        \ = (2x^7+2x^3-3x^2)/x^6, $
      which gives the same result for $x != 0$.
    ]

    #solution([3.10])[
      For $x>0$ the derivatives are $5/3 x^(2/3)$, $-1/2 x^(-3/2)$ and $5/2 x^(3/2)$ respectively. Only the first extends to negative inputs, with the same rule, and has two-sided derivative 0 at zero. The second is undefined at zero. The third has right derivative 0 there.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[
      Expanding gives $A=4+4t^2+t^4$. Hence $A'(t)=8t+4t^3$. At one second the area is increasing at $12$ square centimetres per second.
    ]

    #solution([4.2])[
      Set $u=sqrt(x+1)$, $v=3-u$ and $y=1/v$. At 3 these give 2, 1 and 1. The square root requires $x>=-1$. Taking the reciprocal excludes $v=0$, which occurs at $x=8$.
    ]

    #solution([4.3])[
      The side changes from 3 to 3.0201 cm. Thus $Delta u=0.0201$ cm and the average speed of the side is $2.01$ cm/s. The area gain per centimetre is $6.0201$ cm. Their product is $12.100401$ square centimetres per second, closer to 12 than the earlier estimate.
    ]

    #solution([4.4])[
      At two seconds $r=3$ cm. The radius changes at $-1$ cm/s and the area changes by $2 pi r=6 pi$ square centimetres per centimetre of radius. The area rate is $-6 pi$ square centimetres per second. The patch is shrinking.
    ]

    #solution([4.5])[
      For every $h$, $k=4-4=0$. The composition is constant at 16, so its slope is zero. The rule gives $f'(4)g'(x)=8 dot 0=0$. The error term is defined at zero, so the proof never divides by $k$.
    ]

    #solution([4.6])[
      Put $u=1+x^2$. Multiplying $-1/u^2$ by $2x$ gives $-2x/(1+x^2)^2$. The reciprocal rule gives the same numerator by negating the derivative of the denominator. This holds for all real $x$ since $u>=1$.
    ]

    #colbreak()
    #solution([4.7])[
      Reversing the order gives $g'(f(2))f'(2)=7g'(f(2))$. We need the value of $f(2)$ and the slope of $g$ at that value. Knowing the slope of $f$ at 2 does not determine its value there.
    ]

    #solution([4.8])[
      At $x=0$ we have $u=0$. The inner rate is $2x=0$, the outer rate is 5 and the total rate is $10x=0$. Division would give $0/0$. Every finite outer slope would give the same zero total rate here.
    ]

    #solution([4.9])[
      Both expressions have inner function $5-2x$ with slope $-2$. Multiplying by $6(5-2x)^5$ gives $-12(5-2x)^5$ for all real $x$. For the second power we get $4/(5-2x)^3$, defined for $x!=5/2$.
    ]

    #solution([4.10])[
      Write $u=2x-1$, $v=1+u^4$ and $y=v^3$. The derivative is
      $ 3v^2 dot 4u^3 dot 2=24v^2 u^3. $
      At $x=1/2$, $u=0$ and $v=1$. The middle rate $4u^3$ vanishes, while the other rates are 3 and 2.
    ]

    #solution([4.11])[
      The two product terms give
      $ Q'&=(1+x^2)^(-2)-4x^2 (1+x^2)^(-3) \
          &=(1+x^2-4x^2)/(1+x^2)^3. $
      This is the result of Example 4.12 for every real input.
    ]

    #solution([4.12])[
      The last operation is cubing. Apply the chain rule first. The quotient inside has slope $((x+1)-(x-1))/(x+1)^2=2/(x+1)^2$. Hence
      $ R'(x)=6(x-1)^2/(x+1)^4, quad x!=-1. $
      This gives zero at 1 as predicted. Example 4.12 starts with the quotient rule and uses the chain rule inside it.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[
      Both heights are $1/2$ m. The cosines give $sqrt(3)/2$ and $-sqrt(3)/2$ m/s. The marker passes that height once rising and once falling.
    ]

    #solution([5.2])[
      The angle is $pi t/2$ radians. Hence $X=cos(pi t/2)$ and $X'=-(pi/2)sin(pi t/2)$. At one second the velocity is $-pi/2$ m/s.
    ]

    #solution([5.3])[
      For cotangent the quotient gives $(-sin^2 x-cos^2 x)/sin^2 x=-csc^2 x$. For cosecant we get $-cos x/sin^2 x=-csc x cot x$. Thus $(cot(3x))'=-3csc^2 (3x)$ for $x!=k pi/3$, $k in ZZ$.
    ]

    #solution([5.4])[
      Write $q(-h)=(1-2^(-h))/h=q(h)/2^h$. The denominator tends to 1. Halving samples only a sequence of steps, leaving intermediate steps unchecked.
    ]

    #solution([5.5])[
      At zero the chord gives $1<=(h 2^(-k)+k 2^h)/(h+k)$. Rearrange to get $(1-2^(-k))/k<=q(h)$. Hence $q(-k)<=c<=q(k)$. At $k=0.01$, rounding outwards gives $0.69074<c<0.69556$.
    ]

    #solution([5.6])[
      With $N=300 dot 2^(t/4)$ the rate at 8 is $1200(ln 2)/4 approx 208$ cells/h. The average is $(2400-1200)/4=300$ cells/h. The growing population raises the rate.
    ]

    #solution([5.7])[
      The inverse is $-sqrt(x)$. Reflection takes $(-2,4)$ to $(4,-2)$. The original slope is $-4$, giving $-1/4$ on the lower branch.
    ]

    #solution([5.8])[
      The difference is $(v-u)(v^2+v u+u^2+1)>0$ since $v^2+v u+u^2=(v+u/2)^2+3u^2/4$. As $f(2)=10$, the inverse slope is $1/(3 dot 2^2+1)=1/13$.
    ]

    #colbreak()
    #solution([5.9])[
      The sensitivity is $1/200$ s per unit. Both increments take $1/2 ln(1.1)$ seconds because both multiply the level by 1.1.
    ]

    #solution([5.10])[
      The rate $2x/((1+x^2)ln(1/2))$ is positive for $x<0$. There the decreasing inner function feeds a decreasing logarithm. The rate is zero at 0 and negative for $x>0$.
    ]

    #solution([5.11])[
      The first gives $2x/x^2=2/x$ for $x!=0$. The second gives $2/x$ only for $x>0$. Since $x^2=abs(x)^2$, $2ln abs(x)$ agrees with the first wherever it exists.
    ]

    #solution([5.12])[
      The input must satisfy $abs(2x)<=1$. On $(-1/2,1/2)$ the slope is $-2/sqrt(1-4x^2)$. Moving right on the upper semicircle decreases the angle. Endpoint slopes are unbounded.
    ]

    #solution([5.13])[
      Differentiate $arctan(s/d)$ to get $v d/(d^2+s^2)$. Half of $v/d$ requires $s^2=d^2$, so $s=plus.minus d$.
    ]

    #solution([5.14])[
      The numerator is $cosh^2 t-sinh^2 t=1$. Divide by $cosh^2 t$ to obtain $1-tanh^2 t$. At zero the value is 0 and the slope is 1.
    ]

    #solution([5.15])[
      Both heights are $2(cosh(1.5)-1) approx 2.705$ m by evenness. The slopes are $-sinh(1.5)$ and $sinh(1.5)$ by oddness, about $-2.129$ and $2.129$. Height decreases to the left of the centre as $x$ increases.
    ]

    #solution([5.16])[
      Rearranging gives $e^(2y)=(1+x)/(1-x)$, positive exactly for $abs(x)<1$. Thus $y=(ln(1+x)-ln(1-x))/2$. Its slope is $(1/(1+x)+1/(1-x))/2=1/(1-x^2)$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[
      The heights are 4 and $-4$ cm. Moving right towards the vertical diameter increases the distance from the horizontal diameter. The upper slope is positive and the lower slope negative.
    ]

    #solution([6.2])[
      For $x>=-4$ the branches are $y=plus.minus sqrt(x+4)$. At $(5,-3)$ take the negative sign. Just to the right of $-4$ both signs occur arbitrarily near the vertex. In the other direction $x=y^2-4$ works for every real $y$.
    ]

    #solution([6.3])[
      From $8x+18y y'=0$ we get $y'=-4x/(9y)$ for $y!=0$. At $(0,2)$ the slope is zero, giving a horizontal tangent. When $y=0$ we have $x=plus.minus 3$, where division fails.
    ]

    #solution([6.4])[
      At $(2,1)$ the formula gives $-(4+1)/(2+2)=-5/4$. Interchanging $x$ and $y$ preserves the equation and swaps rise and run. The slope is the reciprocal of $-4/5$.
    ]

    #solution([6.5])[
      Differentiating gives $e^y y'+y+x y'=1$. The term $y$ comes from differentiating $x$, and $x y'$ from differentiating $y$. Hence $y'=(1-y)/(e^y+x)$ when the denominator is non-zero. At the origin the slope is 1.
    ]

    #solution([6.6])[
      The lines are $4X+5Y=14$ and $5X+4Y=14$. Subtract to obtain $X=Y$, then solve $9X=14$. The intersection $(14/9,14/9)$ lies on the mirror line because reflection swaps the two tangents.
    ]

    #colbreak()
    #solution([6.7])[
      We obtain $2x+2y y'=0$ and $2(y-x)(y'-1)=0$. Both reduce to $0=0$. The first relation describes only the origin, so there is no curve to follow. The second is the straight line $y=x$ with slope 1.
    ]

    #solution([6.8])[
      We need $h'/20=-0.6/30$, so $h'=-0.4$ cm/s. After ten seconds the area would be $36 dot 16=576$ cm². In fact $(30+0.6t)(20-0.4t)=600-0.24t^2$. The rate vanishes only at the starting instant.
    ]

    #solution([6.9])[
      Differentiating the logarithm gives
      $ y'/y=5/(x+2)-2/(x+1)-1/(2x). $
      Multiply by the original expression for $y$ to get $y'$ for $x>0$. At 1 the rate is $5/3-1-1/2=1/6$. Since $y(1)=243/4$, the slope is $81/8$.
    ]

    #solution([6.10])[
      For $x!=2$, $y'/y=2/(x-2)+1$, giving $y'=x(x-2)e^x$. At 2 the quotient is $h^2 e^(2+h)/h=h e^(2+h) -> 0$. The tangent is horizontal, whereas the simple zero gave slope $e^2$.
    ]

    #solution([6.11])[
      For $x<3$ the derivative is $-pi(3-x)^(pi-1)$. At 3 take $h<0$. The quotient is $(-h)^pi/h=-(-h)^(pi-1) -> 0$ since $pi>1$.
    ]

    #solution([6.12])[
      The base is always positive. With $y=(1+x^2)^(sin x)$ we get
      $ y'=y (cos x ln(1+x^2)+(2x sin x)/(1+x^2)). $
      At zero both terms vanish. At $pi/2$ the exponent has zero rate and value 1. The base contributes its own slope $pi$.
    ]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[
      From $g'=4x^3-8x$ and $g''=12x^2-8$ we obtain $g'(0)=0$ and $g''(0)=-8$. Squaring the first derivative gives zero at zero. The 2 counts successive differentiations.
    ]

    #solution([7.2])[
      The derivatives are $-3sin(3x)$, $-9cos(3x)$, $27sin(3x)$ and $81cos(3x)$. Each step contributes a factor of 3. As $10=2 dot 4+2$, we get $-3^10 cos(3x)$ and hence $-59049$ at zero.
    ]

    #solution([7.3])[
      The derivatives are $3t^2-12t+9$, $6t-12$ and 6. At two seconds these give $-3$ m/s, 0 m/s² and 6 m/s³. The trolley moves left. Acceleration is zero only at that instant, so velocity is changing on either side.
    ]

    #solution([7.4])[
      Both first and second derivatives vanish at zero. The cubic crosses $Y=0$ and its second derivative $6x$ changes sign. The fourth power stays above the line on both sides and $12x^2$ stays positive away from zero.
    ]

    #solution([7.5])[
      The pieces are $-x^3$ on the left and $x^3$ on the right. At zero $abs(h)^3/h -> 0$. Thus $f'(x)=3x abs(x)$ everywhere. At zero $3h abs(h)/h -> 0$, so $f''(x)=6abs(x)$ everywhere. This is continuous, giving $C^2$, but its slopes $-6$ and 6 disagree at zero.
    ]

    #solution([7.6])[
      At zero $h^2 sin(1/h) -> 0$. Elsewhere $f'=3x^2 sin(1/x)-x cos(1/x)$ tends to zero, giving $C^1$. The next quotient at zero is $3h sin(1/h)-cos(1/h)$. It equals $-1$ and 1 on the two sequences, so $f''(0)$ does not exist.
    ]

    #colbreak()
    #solution([7.7])[
      The differential is $4(-0.1)=-0.4$ cm². The exact change is $1.9^2-4=-0.39$ cm². The positive difference of $0.01$ cm² means the tangent overestimates the loss.
    ]

    #solution([7.8])[
      The slope at 1 is $-1$, giving $dif y=-h$. The predictions are $-1/10$ and $1/10$. The exact changes are $10/11-1=-1/11$ and $10/9-1=1/9$. Their sum is $2/99$.
    ]

    #solution([7.9])[
      The slope is $-1/4$, so $L(x)=1/2-(x-2)/4$. At $2.04$ the prediction is $49/100$. The exact value is $25/51$, giving a positive error of $25/51-49/100=1/5100$.
    ]

    #solution([7.10])[
      For $V=s^3$, the estimate is $3 dot 5^2 dot 0.02=1.5$ cm³. Volume increases with positive side length. The gain is $5.02^3-125=1.506008$ cm³ and the loss is $125-4.98^3=1.494008$ cm³. The maximum exceeds the estimate by $0.006008$ cm³.
    ]

    #solution([7.11])[
      We have $Q'=6$, whereas $0.03Q=6+0.18t$. At one hour the required rate is 6.18, so the equation fails. The line is the linearisation of $200e^(0.03t)$ at zero.
    ]

    #solution([7.12])[
      The velocities are $-6sin(2t)$ and $6cos(2t)$. Differentiating again gives $-12cos(2t)$ and $-12sin(2t)$, each equal to $-4s$. Only cosine gives position 3 m and velocity zero at the start. The coefficient has units of inverse seconds squared.
    ]
  ]
]
