#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[Subtract successive readings. Each delivery is 4 L. At minutes 1, 2 and 3 the new totals exceed the old ones by $4-1=3$, $8-4=4$ and $12-9=3$ litres. The greatest difference occurs after two minutes. Both totals reach 16 L at the end.]

    #solution([1.2])[The interval lasts 3.5 minutes, giving $12 times 3.5=42$ L. In seconds, the width is 210 and the height is $12/60=0.2$ L/s. The product is still 42 L.]

    #solution([1.3])[The volume is $2 dot 2+5 dot 1+8 dot 1=17$ L. Divide by four minutes to get 4.25 L/min. The ordinary mean of 5 L/min gives each setting equal weight, although the slowest setting occupies half the time.]

    #solution([1.4])[The readings are 16, 15, 12, 7 and 0 L/min. Right endpoints now give the smaller heights. The lower estimate is $15+12+7+0=34$ L and the upper is $16+15+12+7=50$ L.]

    #solution([1.5])[At width $1/4$ minute the gap is $16/4=4$ L. The eight-interval bounds allow values between 17.5 and 18 L, so these bounds alone cannot certify 18 L.]

    #solution([1.6])[The terms are $5+7+9+11$. Put $j=k-3$, so $k=j+3$. The new sum is $sum_(j=0)^3 (2j+5)$. Changing only the bounds gives $-1+1+3+5$ instead.]

    #solution([1.7])[Linearity gives $4 dot 21-6 dot 3=66$. The lists $(1,2,3,4,5,6)$ and $(0,0,0,0,0,21)$ have the same sum but their sums of squares are 91 and 441. Squaring does not distribute over addition.]

    #solution([1.8])[Subtract $30 dot 31/2$ from $70 dot 71/2$ to get $2485-465=2020$. Alternatively, there are 40 terms, hence 20 pairs. Each pair adds to $31+70=101$, giving $20 dot 101=2020$.]

    #solution([1.9])[We obtain $S_2(10)-S_2(4)=385-30=355$. The differences of cubes sum to $10^3-4^3=936$. The first term is $5^3-4^3$, and there is no preceding term to cancel the negative cube.]

    #solution([1.10])[The width is $1/n$ and the heights are $(k/n)^3$. The right estimate in grams is $1/n^4 sum_(k=1)^n k^3=(n+1)^2/(4n^2)$. This equals $(1+1/n)^2/4$, which tends to $1/4$.]

    #solution([1.11])[We require $64/n<0.1$, so $n>640$. The smallest integer is 641. The midpoint is at most half the gap from any enclosed value. Its error is at most $32/641$ L, less than 0.05 L.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[The bottom rectangle has area $2 dot 1=2$ square metres. The trapezia contribute $(1+2)/2=1.5$ and $(2+5)/2=3.5$, giving 5 square metres. Over the second strip the line is $y=3x-1$. The excess height is $(x-1)(2-x)>=0$ on $[1,2]$. Over the first strip the excess is $x(1-x)>=0$.]

    #solution([2.2])[Cutting at 0.25 leaves the last width at 1, so the mesh is still 1. Bisect $[1,2]$ at 1.5 instead. All four widths are then 0.5. No smaller mesh is possible since four widths must add to 2.]

    #solution([2.3])[The heights are 5, 4.75, 4 and 1. The left sum is $2.5+2.375+4=8.875$ and the right sum is $2.375+2+1=5.375$. The left sum is larger. The two left sums add to $8.875+3.125=12$. The combined height is always $f(x)+g(x)=6$, giving a rectangle of width 2.]

    #solution([2.4])[The mean is $(3.125+6.625)/2=4.875$, which exceeds the midpoint sum by 0.3125. On the left of 1.5, the rectangle rises above the graph. On the right, the graph rises above the rectangle.]

    #solution([2.5])[The second sample must lie in $[0.5,1]$. Replace 1.1 by 0.75. The corrected area estimate is $0.5(1.04)+0.5(1.5625)+1(2.44)=3.74125$ square metres.]

    #solution([2.6])[The added cut at 1.5 produces two widths of 0.5. The first eight widths are still 0.125. The mesh is 0.5. Two further cuts are needed, one at 1.25 and the other at 1.75. Each half-metre strip needs its own cut.]

    #solution([2.7])[The bound is $4 dot 1=4$ square metres, compared with an actual gap of 3.5. For equal widths the gap is exactly $4(2/n)=8/n$. Solving $8/n<0.05$ gives $n>160$. The least choice is 161.]

    #solution([2.8])[The widths are $2-1.2=0.8$ m and $3.7-2=1.7$ m. The areas are 0.48 and 1.02 square metres, giving 1.50 in total. The whole shelf has area $0.6(3.7-1.2)=1.5$ square metres.]

    #solution([2.9])[The right estimate is $6+4/4=7$. At $0.25,0.75,1.25,1.75$ the heights are $1.5,2.5,3.5,4.5$. The midpoint estimate is $0.5(12)=6$. Straight edges give equal triangles of excess and deficit on each midpoint strip. Right rectangles have only excess here.]

    #solution([2.10])[The straight cut wastes $6-14/3=4/3$ square metres. The uneven midpoint sum is $4.5625=73/16$. The missing area is $14/3-73/16=(224-219)/48=5/48$ square metres.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[Choose $delta=0.004/4=0.001$ m. A mesh strictly below 1 mm gives the required error. At equality the estimate $abs(S-A)<=4 norm(P)$ alone gives only $abs(S-A)<=0.004$. A sharper argument would be needed to deduce a strict inequality from that case.]

    #solution([3.2])[The renamed integral is $integral_1^4 (p+2u) dif u$. With $p=1$ the end heights are 3 and 9. The area is $3(3+9)/2=18$. Integrating with respect to $p$ instead gives end heights $1+2t$ and $4+2t$, hence $3(5+4t)/2=7.5+6t$.]

    #solution([3.3])[At 3 s the position is $12+4.5=16.5$ m. At 5 s it is $16.5-2=14.5$ m. By 6 s the negative triangle has base 3 and height 3. The trolley returns to 12 m after travelling $4.5+4.5=9$ m.]

    #solution([3.4])[Write $E+W=26$ and $E-W=-6$. Adding gives $2E=20$, so the cyclist rides 10 km east and 16 km west. A displacement of 30 km would require at least 30 km of travel, since $abs(E-W)<=E+W$.]

    #solution([3.5])[Two adjacent strips can both sample 1. Each has excess height 9 and width at most $norm(P)$. Hence the sum is between 2 and $2+18 norm(P)$. Both bounds approach 2, giving the integral 2.]

    #solution([3.6])[(a) The square root is continuous on the closed interval, including zero. (b) The function is unbounded since the values at $1/n$ are $n$. Assigning a value at zero cannot fix this. (c) Only ten values differ from zero. Their combined contribution is at most $20 norm(P)$, so the integral exists and equals zero.]

    #solution([3.7])[The integral is $2(7)-3(-3)+5(6-2)=43$. The weight $x$ varies. For example, put height 7 on $[2,3]$ and zero elsewhere, then move the strip to $[5,6]$. Both areas are 7. The weighted integrals are $7(2.5)$ and $7(5.5)$ by the trapezium rule.]

    #solution([3.8])[The integral from 2 to 5 is $1-6=-5$. Reversing it gives 5. The constant contributes $2(2-5)=-6$, so the final answer is $5-6=-1$.]

    #solution([3.9])[The whole interval gives bounds 2 and $2 sqrt(3)$. The two unit intervals give $1+sqrt(2)$ and $sqrt(2)+sqrt(3)$. The second lower rectangle now has height $sqrt(2)$ instead of 1.]

    #solution([3.10])[The magnitude is at most $3(0.01)+2(0.04)=0.11$ m. Zero is possible. For example, the instrument might read exactly throughout. Errors of opposite signs can also cancel.]

    #solution([3.11])[The cubic term is odd. The even part gives twice the window area, $2(14/3)=28/3$. On $[-1,2]$ the cubic term cancels on $[-1,1]$ but remains strictly negative on $[1,2]$, so its contribution is negative.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[Both velocities are $3-t$. At five seconds the first position is 2.5 m and the second is 14.5 m. Subtracting the respective starting positions of 0 m and 12 m gives the same displacement of 2.5 m. The velocity record loses the absolute starting position.]

    #solution([4.2])[Differentiating gives $12x^3-6x^2$. The constant 7 contributes zero. Add $7x$ to supply the missing 7 in the derivative. Both $3x^4-2x^3+7x$ and $3x^4-2x^3+7x+7$ work.]

    #solution([4.3])[Substitution gives $4+C=2$, so $C=-2$. At 2 this graph also has height 2. Every member gives equal values at opposite inputs because the two squares agree. The two proposed heights are incompatible.]

    #solution([4.4])[The difference has derivative zero everywhere, hence is constant by the Mean Value Theorem. Its value at zero is zero, so it vanishes everywhere. For the weaker condition take $F(x)=0$ and $G(x)=x^2$. Both values and derivatives agree at zero, yet $G(1)!=F(1)$.]

    #solution([4.5])[On the negative side $4+C_1=7$, so $C_1=3$. On the positive side $4+C_2=1$, so $C_2=-3$. Thus use $x^2+3$ for $x<0$ and $x^2-3$ for $x>0$. The left limit is 3 and the right limit is $-3$. No value at zero can make them agree.]

    #solution([4.6])[The family is $4x+C$. The rectangle over $[1,5]$ has area $4(5-1)=16$. With respect to $t$ the height $4x$ is fixed, giving $4x t+C$. Differentiate with respect to $t$ while holding $x$ fixed. If the parameter varies, the constant may itself depend on $x$.]

    #colbreak()
    #solution([4.7])[The family is $x^6+4sqrt(x)+3/x+C$. Differentiation gives $6x^5+4/(2sqrt(x))-3/x^2$. Both terms with a denominator involving $x$ are undefined at zero.]

    #solution([4.8])[Use $2ln abs(x)+3^x/(ln 3)+C$. On the negative side the derivative of the logarithmic term is $2(-1)/(-x)=2/x$. The exponential derivative cancels the denominator $ln 3$. The formula also works for positive inputs with an independent constant.]

    #solution([4.9])[The family is $sin x-2 arcsin x+C$ on $(-1,1)$. Since $2 arccos x=pi-2 arcsin x$, the alternative formula adds $pi$ to the displayed primitive. The arbitrary constant absorbs this difference.]

    #solution([4.10])[At zero the tank holds $22/3$ litres. The change is $86/3-22/3=64/3$ litres, agreeing with the rectangle limit. Choosing $C=10$ would mean 10 litres at the start and $10+8/3$ litres at two minutes.]

    #solution([4.11])[Adding 4 to $3t-t^2/2$ gives 8.5 m at 3 s and 6.5 m at 5 s. The difference in positions is always $12-4=8$ m. In the alternative recording $11=3(2)-2^2/2+C$, so the starting position is 7 m.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[The second meter reads $B(x)=integral_1^x t^2 dif t=A(x)-A(1)$ for $x>=1$. Hence $B(1)=0$. Its reading is always lower by $A(1)$, the first minute’s delivery. Both record the same increase from minute 2 to minute 4.]

    #solution([5.2])[The first trapezium has width 1 and heights 2 and 1, so $A(1)=1.5$ L. At minute 3 we have $A(3)=2-0.5=1.5$ L. The tank fills at minute 1 and empties at minute 3. At minute 5 it holds $8-2.5=5.5$ L.]

    #solution([5.3])[For the step back to 0.8 the change is $-0.2(1.2+1)/2=-0.22$ L, giving slope 1.1 L/min. For the step back to 0.98 it is $-0.02(1.02+1)/2=-0.0202$ L, giving 1.01 L/min. These approach 1 from above.]

    #solution([5.4])[For the left step the heights range from $1+0.9^2=1.81$ to 2. For the right step they range from 2 to $1+1.1^2=2.21$. The error is at most 0.19 on the left and 0.21 on the right.]

    #solution([5.5])[Changing a bounded function at one point does not affect its integral on any subinterval. Thus $A(x)=x$, including at 1. We have $A'(1)=1$, whereas the exceptional displayed value is 10.]

    #solution([5.6])[The height at the endpoint is $sqrt(1+x^6)$. The endpoint $x^3$ moves at rate $3x^2$, so $J'(x)=3x^2 sqrt(1+x^6)$. Equal limits give $J(1)=0$ while $J'(1)=3sqrt(2)$.]

    #colbreak()
    #solution([5.7])[The upper limit contributes $2x(1+x^4)$ and the lower limit contributes $-(1+x^2)$. Hence $K(1)=0$ and $K'(1)=4-2=2$. At 1 the interval has zero width but its width is increasing at rate 1 and the height there is 2.]

    #solution([5.8])[The delivery is $(4^3-3^3)/3=37/3$ L, between 9 and 16 L. Using only $4^3/3$ includes the first three minutes as well. This overstates the delivery by $3^3/3=9$ L.]

    #solution([5.9])[The primitive $x^2-5x$ gives $-6-(-4)=-2$. The negative triangle has base 1.5 and height 3. The positive one has base 0.5 and height 1. Their contributions are $-2.25$ and 0.25. Reversing the limits gives 2.]

    #solution([5.10])[The integrand lies between 2 and 3, giving bounds $pi$ and $3pi/2$. The primitive $2x+sin x$ gives $pi+1$, which lies between the bounds because $1<pi/2$.]

    #solution([5.11])[The power changes sign at 2 h. The accumulated change in kWh is $6t-3t^2/2$. It rises to 6 at 2 h and returns to zero at 4 h. The greatest increase is 6 kWh, the net change is zero and the total transfer is 12 kWh.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[Set $u=2+x^4$. A primitive is $sin(2+x^4)$. Its derivative is $cos(2+x^4) dot 4x^3$. Without the factor $4x^3$, the derivative of this candidate would fail to match the question.]

    #solution([6.2])[The areas are $1(2+6)/2=4$ and $2(1+3)/2=4$. Replacing the first height by $1+2x$ halves every height in the original diagram. Its area becomes 2, so the area on the right must be multiplied by $1/2$.]

    #solution([6.3])[The integrand is $3x^2/(1+x^6)$. Since the derivative of $arctan u$ is $1/(1+u^2)$, take $F(x)=arctan(x^3)$. Its derivative at zero is $3 dot 0^2/(1+0^6)=0$, as required.]

    #solution([6.4])[Division by $2x$ fails at zero. Even for positive $x$, the factor $1/(2x)$ varies with $u$. The product rule gives the derivative $e^(x^2)-e^(x^2)/(2x^2)$, with an extra term from differentiating that factor.]

    #solution([6.5])[Set $u=x^3-8$, so $dif u=3x^2 dif x$. The answer is $ln abs(x^3-8)+C$ on each of $(-infinity,2)$ and $(2,infinity)$. The constants may differ. On the first interval the argument of the unmodified logarithm would be negative.]

    #solution([6.6])[We obtain $1/2 integral (1-1/u) dif u$, giving $1/2(1+x^2)-1/2 ln(1+x^2)+C$. The extra $1/2$ is absorbed into the constant. Differentiating gives $x-x/(1+x^2)=x^3/(1+x^2)$.]

    #colbreak()
    #solution([6.7])[The new limits are 2 and 5, so the answer is $(125-8)/3=39$. In the original variable evaluate $(1+x^2)^3/3$ at 2 and 1. The same difference results. Using 1 and 2 as limits in $u$ would correspond to $x=0$ and $x=1$.]

    #solution([6.8])[The limits are 1 and 0 and $dif u=-sin x dif x$. The result is $-integral_1^0 e^u dif u=e-1$. The comparison gives bounds 1 and $e$, consistent with the value of about 1.718.]

    #solution([6.9])[On the negative half, $2abs(x)=-2x$. The result is $-integral_1^0 (1+u) dif u+integral_0^1 (1+u) dif u=3$. Using one integral with equal bounds would lose the extra minus sign needed on the first half.]

    #solution([6.10])[The transformed integrands are $1/(2+u)$ and $1/(1+u^2)$. The primitives are $ln(2+sin x)$ and $arctan(sin x)$, each plus a constant. Differentiation gives the stated denominators and a factor $cos x$ from the inner derivative in both cases.]

    #solution([6.11])[The differentials are $4x^3 dif x$ and $2x dif x$. The second gives $1/2 integral 1/(1+v^2) dif v=1/2 arctan(x^2)+C$. Its derivative is $1/2 dot (2x)/(1+x^4)$, as required.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[The signed sum counts the middle piece as $-4/3$ instead of $+4/3$. Changing its sign increases the result by $8/3$. On $[-1,1]$ the integrand stays non-positive. There is no cancellation, so the magnitude of the integral gives the area.]

    #solution([7.2])[At $1/2$ the line has height $-2.5$ and the parabola $-2.75$. At $3/2$ the line has height $-1.5$ and the parabola $-0.75$. Their vertical separation is still $abs(x-x^2)$, so the area remains 1. Adding $sin x$ to both curves also cancels in their difference.]

    #solution([7.3])[The endpoint average is $(0+16)/2=8$ L/min. This would deliver 32 L, an excess of $32-64/3=32/3$ L. For an affine rate the graph forms a trapezium whose area equals the width times the mean of the two end heights. Here the chord lies above the curve.]

    #solution([7.4])[The weighted average is $(6 dot 18+2 dot 22)/8=19$ degrees Celsius. Splitting the first six hours into three periods replaces $6 dot 18$ by $3 dot 2 dot 18$, leaving both the total and duration unchanged.]

    #solution([7.5])[We have $c^2=4/3$, hence $c=2/sqrt(3)$ on the positive interval. This is approximately 1.155 m from the left edge. The midpoint is 1 m, where the height is only 2 m.]

    #colbreak()
    #solution([7.6])[The integral is $0 dot 1+1 dot 1=1$. Dividing by 2 gives $1/2$. The switch never takes this value. The bounds still hold, but the jump at 1 prevents us from applying the Intermediate Value Theorem across the interval.]

    #solution([7.7])[Average velocity is $(4/3)/4=1/3$ m/s. Average speed is $4/4=1$ m/s. Factor the displacement as $D(t)=t(t-3)^2/3$. It vanishes at 0 and 3 s, so the return occurs at 3 s. Adding 10 m to every position changes none of these results.]

    #solution([7.8])[Each meter advances by $5 dot 3=15$ L. The net rate is zero at every instant, so its absolute value also integrates to zero. The contents stay constant while the two meters record a combined 30 L.]

    #solution([7.9])[Use $T(t)=15+[u^3-2u]_1^t=t^3-2t+16$. This gives 16 degrees Celsius at zero and 20 at two hours. The derivative is $3t^2-2$ and $T(1)=1-2+16=15$.]

    #solution([7.10])[The linear model starts at 12 L with derivative $-6$ L/min. At minute 1 it predicts 6 L, so the equation requires slope $-3$, while the line still has slope $-6$. At minute 2 the line gives zero and the exponential gives $12/e$, approximately 4.41 L.]
  ]
]
