#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[The increments are $2-0$, $7-2$, $7-7$ and $10-7$, giving 2, 5, 0 and 3 mm. The two hours from 13:00 to 15:00 contribute $7-2=5$ mm. The unchanged reading in the third hour indicates no rainfall.]

    #solution([1.2])[The elapsed time is 140 s. The mass is $450 dot 140=63000$ g, or 63 kg. On the requested axes the horizontal line is at $0.45 dot 60=27$ kg/min from time zero to $140/60=7/3$ min. The rectangle has area $27 dot 7/3=63$ kg.]

    #solution([1.3])[Take east as positive. Draw horizontal segments at 3, 0 and $-2$ m/s over the time intervals 0–40, 40–50 and 50–80 seconds. The signed displacement is $120+0-60=60$ m east. For distance reflect only the final rectangle above the axis, giving $120+60=180$ m.]

    #solution([1.4])[The widths are 1, 2 and 3 minutes. The left sum is $2 dot 1+4 dot 2+5 dot 3=25$ L. The right sum is $4 dot 1+5 dot 2+9 dot 3=41$ L. A common width of 2 gives 22 L for the left sum. It gives too much weight to the lowest rate and too little to the highest starting rate.]

    #solution([1.5])[The two sums are $sum_(j=0)^4 (2j+3)^2$ and $sum_(k=1)^5 (2k+1)^2$. Expanding the second gives $4S_2(5)+4S_1(5)+5$. Substitution yields $4 dot 55+4 dot 15+5=285$.]

    #solution([1.6])[At $n=2$ the left side is $4+9=13$ and the proposed right side is $1+4+1=6$. The shifted sum contains the squares from 2 to $n+1$. Subtracting the original sum cancels the squares from 2 to $n$, leaving $(n+1)^2-1=n^2+2n$.]

    #solution([1.7])[The sampling times are 0.5, 1.5, 2.5 and 3.5 minutes. Each width is 1 minute, so the estimate is $0.25+2.25+6.25+12.25=21$ L. This is $1/3$ L low. The mean of the endpoint estimates is $(14+30)/2=22$ L. Sampling the middle time differs from averaging the two heights on this curved graph.]

    #solution([1.8])[The width is $3/n$ and the right heights are $6k/n+1$. Hence $U_n=18/n^2 S_1(n)+3=12+9/n$ metres. The gap is $(3/n)(7-1)=18/n$ metres. Thus $L_n=12-9/n$. Both tend to 12, so the distance is 12 m.]

    #solution([1.9])[Both pumps start at 0 and finish at 16 L/min. The first graph forms a triangle of area $4 dot 16/2=32$ L. The second supplies $64/3$ L. Even before calculation, $4t-t^2=t(4-t)>0$ for $0<t<4$, so the first pump delivers more throughout the interior of the interval.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([2.1])[The corners in order are $(1,0),(3,0),(3,1),(1,3)$. The parallel vertical sides have lengths 3 and 1, separated by 2. The area is $2(3+1)/2=4$. At $x=2$ the height is 2, giving the same area $2 dot 2=4$.]

    #solution([2.2])[The widths are $0.5,0.5,2,1$. Their sum is 4 and the mesh is 2. The length 2 needs at least three pieces since $2(0.75)<2$. The length 1 needs at least two. Insert $2/3,4/3$ and $2.5$. The new mesh is $2/3$ and three insertions are necessary.]

    #solution([2.3])[The widths are 1 and 2. The left sum is $0+2(1)=2$ and the right sum is $1+2(9)=19$. The midpoints are 0.5 and 2, giving $0.25+2(4)=8.25$. The mean endpoint estimate is 10.5, larger by 2.25.]

    #solution([2.4])[The proposed result is $1.5(1+9)=15$. It gives the narrower strip too much width and the taller strip too little. Changing to equal widths also moves the first right edge to 1.5. The uniform right sum would be $1.5(2.25+9)=16.875$.]

    #solution([2.5])[The sum is $1(2.5)+2(3.5)+1(6)=15.5$. The trapezium has area $4(2+6)/2=16$. Midpoint heights would be $2.5,4,5.5$. The first strip is exact, the second loses $2(0.5)=1$ and the third gains 0.5. The net shortfall is 0.5.]

    #solution([2.6])[Since $f(x)=1-(x-1)^2$, the graph is a downward parabola with vertex $(1,1)$. Both endpoint sums are zero. The midpoint sum is $2(1)=2$. On $[0.5,1.5]$ the height is at least 0.75, so the area is positive. The endpoint heights miss the peak.]

    #solution([2.7])[Each width is $3/n$. The sum of the height increases telescopes to $7-2=5$. Thus the gap is $15/n$. The requirement $15/n<=0.02$ gives $n>=750$. Equality is allowed.]

    #solution([2.8])[The width is $1/n$. The right sum is $3+2/n^3 sum_(i=1)^n i^2$, or $3+1/3(1+1/n)(2+1/n)$. Its limit is $3+2/3=11/3$. The function increases and the endpoint gap is $(5-3)/n=2/n$, which tends to zero. The area is trapped between the two sums.]

    #solution([2.9])[The right sum is $2+16/n^4 sum_(i=1)^n i^3$. The cube formula gives $2+4(1+1/n)^2$, tending to 6. The increasing profile has endpoint gap $16/n$, tending to zero. The equation $x^3=x^2$ gives 0 and 1, with only 1 in the interior. The cubic window is lower before 1 but higher afterwards. It needs $6-14/3=4/3$ extra square metres.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([3.1])[The width is $3/n$. The right endpoints $1+3i/n$ start one width beyond 1 and end at 4. The limit is $integral_1^4 (2+x^2) dif x$. The integrand is continuous and the mesh tends to zero.]

    #solution([3.2])[The function increases by $6-0=6$. The gap between the endpoint sums is at most $6 norm(P)$. Since both the integral and every sampled sum lie between them, $norm(P)<0.01$ suffices.]

    #solution([3.3])[Join $(0,-4)$ and $(5,6)$ by a straight line. It crosses the axis at 2 s. The first triangle contributes $-2 dot 4/2=-4$ m and the second contributes $3 dot 6/2=9$ m. Displacement is 5 m and distance is 13 m. The final position is $-3+5=2$ m.]

    #solution([3.4])[The first rectangle contributes 2, the second $-3$. The signed integral is $-1$ and the geometric area is $2+3=5$. The exceptional height affects at most two strips. Compared with setting the value there to zero, its effect on either sum is at most $200 norm(P)$, which tends to zero.]

    #solution([3.5])[Each right endpoint $i/n$ is rational. Every height is 1 and the widths total 1. But irrational samples can be chosen in every strip, giving zero for every mesh. The two sequences of sums disagree, so no Riemann integral exists.]

    #solution([3.6])[First integrate in increasing order. The integral of $f$ is $8-2=6$. Linearity gives $2(6)-3(5)+7=4$. The requested limits are reversed, so the answer is $-4$.]

    #solution([3.7])[The lower graph forms a triangle of base 2 and height 2, of area 2. The upper graph forms a trapezium with heights 2 and 4, of area 6. The integral lies in $[2,6]$. The constant bounds would give the wider interval $[0,8]$.]

    #solution([3.8])[Write $P-N=-7$ and $P+N=13$. Adding gives $2P=6$, so $P=3$ and $N=10$. An integral of 6 for the magnitude would violate the triangle inequality since $7>6$.]

    #solution([3.9])[The odd term integrates to zero. The constant contributes 12 and the two triangles under $abs(x)$ contribute 9, leaving 3. The expression is 2 at zero and $-244$ at $-3$. By continuity it has both signs over intervals of positive length. Taking the absolute value first therefore gives a result strictly greater than 3.]

    #solution([3.10])[At an interior point $c$ with $f(c)=4$, continuity gives a small interval $[c-h,c+h]$ inside $[0,1]$ on which $f(x)>2$. Its integral is at least $4h>0$. Non-negativity elsewhere prevents cancellation. The same one-sided reasoning excludes a positive endpoint value. Without continuity a function equal to 4 at one point and zero elsewhere has integral zero.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([4.1])[One primitive is $3x^3-4x^2+6x$. Its derivative is $9x^2-8x+6$. Add $C$ for the family. At 1 we obtain $3-4+6+C=4$, giving $C=-1$.]

    #solution([4.2])[The Mean Value Theorem applied to $F-G$ shows that $F-G$ is constant on the interval. At $-1$ its value is $8-3=5$. Therefore $F(4)=10+5=15$.]

    #solution([4.3])[For $x>0$ write $ln x+C_1$. Since $ln 1=0$, we have $C_1=5$. For $x<0$ the function is $ln(-x)+C_2$ with arbitrary $C_2$. The second condition fixes $C_2=2$ without affecting the positive side.]

    #solution([4.4])[The first family is $t^3+C$. The second is $3t^2 x+C$ with $t$ fixed. The constant may depend on $t$. For the definite integral, subtract the rectangle of width 2 and height 1 from the window. The remaining area under $t^2$ is $14/3-2=8/3$. Multiplication by 3 gives 8.]

    #solution([4.5])[Rewrite the second term as $-6x^(-4)$. The result is $8/5 x^(5/2)+2x^(-3)+2ln x+C$. The derivative coefficients are $(8/5)(5/2)=4$, $2(-3)=-6$ and 2 respectively.]

    #colbreak()
    #solution([4.6])[The proposed derivative is $(ln 5)5^x-sin x$. Divide the exponential by $ln 5$ and reverse the sign of the cosine. The family is $5^x/(ln 5)-cos x+C$.]

    #solution([4.7])[The primitive is $2 arctan x+arcsin x+C$. Both inverse functions vanish at zero, so $C=-1$. The square root in the denominator must be positive, giving $-1<x<1$.]

    #solution([4.8])[Write $V(t)=4t+t^2+C$. The condition $35=12+9+C$ gives $C=14$. The initial and final volumes are 14 L and 59 L. The rate graph forms a trapezium of width 5 with heights 4 and 14. Its area is $5(4+14)/2=45$ L, matching the increase.]

    #solution([4.9])[Write $s(t)=6t-t^2+C$. At 1 s, $9=6-1+C$, hence $C=4$. The cart turns at $t=3$. Its positions at 0, 3 and 5 seconds are 4, 13 and 9 metres. Displacement is $9-4=5$ m. Distance is $(13-4)+(13-9)=13$ m.]

    #solution([4.10])[On the real line every candidate is $x^2+C$ and must take equal values at $-1$ and 1. No solution exists there. With zero removed use $x^2-1$ on the negative side and $x^2+1$ on the positive side. Each branch has derivative $2x$ and satisfies its own condition.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([5.1])[The first triangle contributes $9/2$ and the next removes $9/2$ by time 6. At 7 the negative triangle has area 8. Thus the values are $0,9/2,0,-7/2$. The maximum occurs at 3, where the integrand changes from positive to negative. Part 2 gives $A(x)=3x-x^2/2$.]

    #solution([5.2])[Equal limits give $B(2)=0$. By Part 1, $B'(2)=sqrt(5)$. The tangent is $y=sqrt(5)(x-2)$ and the estimate is $0.01sqrt(5)$, approximately 0.02236.]

    #solution([5.3])[Put $d=abs(h)$. Every sampled height lies between $(2-d)^2$ and $(2+d)^2$ because all inputs are positive. These also bound the quotient, which is the average height. Its distance from 4 is at most $4d+d^2$, which tends to zero.]

    #solution([5.4])[The first line segment goes from $(-1,0)$ to $(0,-1)$ with formula $-x-1$. The second goes from $(0,-1)$ to $(1,1)$ with formula $-1+2x$. The segments meet, so the function is continuous. The one-sided slopes $-1$ and 2 differ, so the derivative at zero does not exist.]

    #solution([5.5])[(a) The upper limit moves at rate 2, giving $2e^(-(2x+1)^2)$. (b) The moving lower limit gives $-2x cos(x^2)$. (c) Subtract the lower contribution to obtain $1+x^2-(1+sin^2 x)cos x$.]

    #colbreak()
    #solution([5.6])[(a) The primitive $x^3-x^2+x$ gives $1-(-14)=15$. The integrand $3(x-1/3)^2+2/3$ is positive. (b) The primitive $ln x$ gives $ln 4$. The reciprocal is positive here. (c) The primitive $-cos x$ gives $1-(-1)=2$. Sine is positive in the interior.]

    #solution([5.7])[A non-negative integrand cannot give a negative integral with increasing limits. The function is undefined and unbounded near zero. There is no primitive continuous across the whole interval to which the evaluation formula can be applied.]

    #solution([5.8])[Use $F(t)=t^3+2t$. The delivery from minute 1 to minute 3 is $F(3)-F(1)=33-3=30$ L. The tank therefore holds 50 L. The delivery since minute zero is 33 L, including 3 L already present in the reading at minute 1.]

    #solution([5.9])[Use $F(t)=t^3/3-4t$. The velocity changes sign at 2 s. We have $F(0)=0$, $F(2)=-16/3$ and $F(3)=-3$. Displacement is $-3$ m. Distance is $16/3+7/3=23/3$ m. The turning position is $7-16/3=5/3$ m.]

    #solution([5.10])[Part 1 gives $f(x)=3x^2-3$. Its integral from 1 to $x$ is $x^3-3x-(1-3)$, as required. The alternative expression has the same derivative but takes the value 3 at 1. An accumulation starting at 1 must vanish there.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([6.1])[The chain rule gives $6(2+x^3)^5 dot 3x^2$. This is 18 times the desired integrand. Divide the original function by 18 to obtain $(2+x^3)^6/18+C$.]

    #solution([6.2])[Set $u=x^2-x$. The factor $4x-2$ is twice $2x-1$, giving $2e^(x^2-x)+C$. The proposed quotient simplifies to this primitive with $C=0$ away from $1/2$. At $1/2$ it is undefined. The simplified function supplies the missing value $2e^(-1/4)$ and is differentiable there.]

    #solution([6.3])[The numerator is the derivative of the denominator. Hence the answer is $ln abs(x^2+x-2)+C$. The factorisation $(x+2)(x-1)$ gives the intervals $(-infinity,-2)$, $(-2,1)$ and $(1,infinity)$. Three independent constants are possible.]

    #solution([6.4])[Since $dif u=1/(2sqrt(x)) dif x$, the integral becomes $2 integral 1/(1+u^2) dif u$. The answer is $2 arctan(sqrt(x))+C$. Its derivative is $2/(1+x) dot 1/(2sqrt(x))$, which simplifies to the given integrand.]

    #solution([6.5])[The limits are 1 and 2. The integral becomes $1/2 integral_1^2 (1-1/u) dif u=(1-ln 2)/2$. This is approximately 0.1534. The original integrand lies between 0 and $x^3$, so its integral must lie between 0 and $1/4$.]

    #colbreak()
    #solution([6.6])[Choose $u=cos x$. The derivative contributes a minus sign and the endpoints give 1 then 0. Reversing the limits gives $-integral_1^0 u^4 dif u=integral_0^1 u^4 dif u=1/5$.]

    #solution([6.7])[The substitution $u=1+x^2$ gives $x dif x=1/2 dif u$. The first integral equals half of 12, hence 6. Reversing the original limits gives $-6$.]

    #solution([6.8])[With $u=x^2$ the new limits are 4 and 1, giving $e-e^4$. Splitting gives $(1-e^4)+(e-1)$. On the negative side the factor $2x$ is negative and the coordinate travels from 4 down to 0. Only the part from 0 to 1 is retraced.]

    #solution([6.9])[Put $u=1+t^2$ so $6t dif t=3 dif u$. The delivery is $3 integral_1^5 1/u dif u=3ln 5$ litres, about 4.83 L. The final volume is $10+3ln 5$ litres, about 14.83 L.]

    #solution([6.10])[The square root is $abs(x)$, equal to $-x$ on the negative side and $x$ on the positive side. The two triangles each have area $1/2$, giving 1. For $u=x^2$ one must use $x=-sqrt(u)$ on the left and $x=sqrt(u)$ on the right when expressing $x$ in terms of $u$.]
  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([7.1])[Use $F(x)=x^3/3-4x$. Its values at $-2,2,3$ are $16/3,-16/3,-3$. The curve is below the axis from $-2$ to 2 and above from 2 to 3. The signed contributions are $-32/3$ and $7/3$. Their sum is $-25/3$. The area is $39/3=13$, greater than $25/3$.]

    #solution([7.2])[Solve $x(2-x)=0$ to find 0 and 2. The line is above the parabola up to 2, giving $[x^2-x^3/3]_0^2=4/3$. The parabola is higher thereafter, giving $[x^3/3-x^2]_2^3=4/3$. Total area is $8/3$.]

    #solution([7.3])[The durations in hours are $1/2,1/4,3/4$. The energy in kWh is $1/2+3/4+6/4=11/4$. Divide by $3/2$ hours to get $11/6$ kW. The unweighted mean of 2 kW gives the brief 3 kW setting too much influence.]

    #solution([7.4])[The integral is $[ln x]_1^e=1$. The average is $1/(e-1)$. Solving $1/c=1/(e-1)$ gives $c=e-1$, which lies in $[1,e]$. The reciprocal is strictly decreasing there, so the solution is unique.]

    #solution([7.5])[The average is $12/4=3$. Continuity gives the required point by the Mean Value Theorem for integrals. The function $g(x)=x-1$ has endpoint heights 1 and 5, hence average 3, attained only at 4. The constant function 3 attains it everywhere.]

    #colbreak()
    #solution([7.6])[Let the value 5 last for $d$ units and the value 1 for $4-d$. Then $5d+(4-d)=8$, giving $d=1$. Use 5 on $[0,1)$ and 1 on $[1,4]$. The integral exists, yet the average 2 is never attained because continuity fails at 1.]

    #solution([7.7])[The displacement $D(t)=t^3/3-4t$ gives $D(2)=-16/3$ and $D(3)=-3$. The final position is 2 m. At 2 s the velocity changes sign. The distance is $16/3+7/3=23/3$ m. Divide by 3 s to obtain average velocity $-1$ m/s and average speed $23/9$ m/s. Solving $t^2-4=-1$ gives $t=sqrt(3)$ s in the interval.]

    #solution([7.8])[The net rate is $t-2$. Its integral from zero to $t$ is $t^2/2-2t$, least at minute 2. The minimum volume is 18 L and the final volume 20 L. The fall and rise total 4 L. The inlet passes $[t+t^2/2]_0^4=12$ L and the outlet 12 L, giving 24 L combined.]

    #solution([7.9])[Write $F(x)=4+integral_1^x (2t)/(1+t^2) dif t$. Substitute $u=1+t^2$ to get $4+ln(1+x^2)-ln 2$. Thus $F(0)=4-ln 2$. The chain rule gives the stated derivative and the logarithms cancel at 1.]

    #solution([7.10])[The integral vanishes at zero, so $P(0)=50$. Part 1 of the Fundamental Theorem yields $P'(t)=0.2P(t)$. The proposed function has initial value 50 and derivative $10e^(0.2t)=0.2P(t)$. Its average is $1/5 [250e^(0.2t)]_0^5=50(e-1)$, about 85.9 individuals.]
  ]
]
