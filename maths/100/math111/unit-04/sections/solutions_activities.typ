#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
#solution([1.1])[The midpoints are $-1,1$. Each height is 3 and each width is 2, giving 12. The excess $12-32/3=4/3$ is four times the four-strip error. Offcuts occupy $(16-32/3)/16=1/3$ of the sheet.]

#solution([1.2])[The intercepts are 3 and 6. Vertically, $integral_0^3(6-2x) dif x=18-9=9$. Horizontally the right edge is $x=3-y/2$, so $integral_0^6(3-y/2) dif y=18-9=9$. The triangle has area $3 dot 6/2=9$.]

#solution([1.3])[The top is $-3$ and the bottom $-4$. Their difference is 1, whereas $|-3|-|-4|=-1$. In general $(2x-5)-(x^2-5)=2x-x^2$, so the integral remains $4/3$.]

#solution([1.4])[Solve $(y-2)(y+1)=0$ for intersections $(1,-1)$ and $(4,2)$. At 0 the width is 2. The line is on the right between the roots. Integrate $y+2-y^2$ from $-1$ to 2. The primitive $y^2/2+2y-y^3/3$ gives $10/3+7/6=9/2$.]

#solution([1.5])[The middle contributes $2 integral_0^1(1-x^2) dif x=4/3$. Each outer piece contributes $integral_1^2 (x^2-1) dif x=4/3$. Total area is 4. Both outer pieces count negatively in the signed result $4/3-8/3=-4/3$.]

#solution([1.6])[The positive root is $s=(sqrt(17)-1)/2$. Vertically, $integral_0^s x dif x+integral_s^2(4-x^2) dif x$ gives $s^2/2+16/3-4s+s^3/3$. Horizontally, $integral_0^s(sqrt(4-y)-y) dif y$ gives $16/3-2s^3/3-s^2/2$ since $4-s=s^2$. The difference is $s(s+s^2-4)=0$.]

#solution([1.7])[Doubling includes $[-2,-1]$, whose area is $integral_1^2(4-x^2) dif x=5/3$. Remove it from $32/3$ to obtain 9.]

#solution([1.8])[Write $9-(x-2)^2$. Reflection about $x=2$ swaps the roots $-1$ and 5. This translates the earlier arch one unit left, so its area is still 36.]

#solution([1.9])[From $18=2 dot 6H/3$ we get $H=4.5$ metres. The equation is $y=4.5-x^2/2$, for $|x|<=3$. At $x=2$ the clearance is $2.5$ metres.]

#solution([1.10])[With $a=2$ and $b=4$, the half ellipse adds $4pi-32/3$ square metres. At $x=1$ its height is $4sqrt(1-1/4)=2sqrt(3)>3$ metres, so it gives more clearance.]

#solution([1.11])[Only the upper half of the disk is inside. Remove $integral_(-1/2)^(1/2) sqrt(1/4-x^2) dif x=pi/8$. This leaves $32/3-pi/8$ square metres.]

#solution([1.12])[The central weights are 1 and $2/3$. Subtract 0.1 from 10 and $0.2/3$ from $32/3$. This gives $T=9.9$ and $S=10.6$. After cutting, $10.6-pi/4 approx 9.815$ square metres remain.]

  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

#solution([2.1])[The slope is $(16/3-32/3)/6=-8/9$. Hence $A(z)=32/3-8z/9$. Integrating from 0 to 6 gives $64-16=48$ cubic metres. Every later face is smaller than the entrance, so 64 is too large.]

#solution([2.2])[The area increases. The left sum $1+2=3$ is a lower bound and the right sum $2+5=7$ an upper bound. Equal face areas give identical sums at all resolutions, hence equal volumes.]

#solution([2.3])[The proposed radius is the diameter. Doubling a radius multiplies the disk area by four, giving $32pi$ cubic metres. This exceeds even the enclosing $16pi$ cylinder.]

#solution([2.4])[Similar triangles give $R/b=z/H$. Thus $V=pi b^2 integral_0^H (z/H)^2 dif z=pi b^2 H/3$. The fraction of base area is $(z/H)^2$, smaller than the window's linear fraction $z/H$ at every interior relative height measured from the tip.]

#solution([2.5])[The first gives $pi/16$, the area of a disk of radius $1/4$. The actual washer has area $3pi/16$, three times as large. The disk places the same radial width against the axis.]

#solution([2.6])[At $1/2$ the parabola is $7/4$ from the axis and the line is $3/2$ away. Use $R=2-x^2$, $r=2-x$. The difference of squares is $4x-5x^2+x^4$. Integrating from 0 to 1 gives $pi(2-5/3+1/5)=8pi/15$ after multiplication by $pi$.]

#solution([2.7])[At $x=2$ the distances agree. The volume is $pi(4 dot 2+(27-8)/3)=43pi/3$. Adding both disks counts the central disk of radius $min(x,2)$ twice at each position.]

#solution([2.8])[The signed integral is zero by oddness. Using $abs(x)$ gives $16pi$, twice the answer. Opposite strips sweep the same shell. A negative coordinate cannot give a negative radius.]

#solution([2.9])[Shells give $2pi integral_0^1 x(1-x^3) dif x=2pi(1/2-1/5)=3pi/5$. The disk radius is $(1-y)^(1/3)$. Integrate $pi(1-y)^(2/3)$ from 0 to 1 to obtain $3pi/5$.]

#solution([2.10])[The length is $2-y$ and radius $1+y$. Shells give $2pi integral_0^2 (2+y-y^2) dif y=20pi/3$. The axis is one unit below the base. Washers give $pi integral_0^2 ((3-x)^2-1) dif x=pi(26/3-2)=20pi/3$.]

#solution([2.11])[The altitude is $sqrt(w^2-w^2/4)=sqrt(3)w/2$. The face area is $sqrt(3)w^2/4$, giving $8sqrt(3)$ cubic metres. This exceeds $4pi$ since $2sqrt(3)>pi$.]

#solution([2.12])[All dimensions halve, so the tip occupies $1/8$ of the volume. The remainder is $(b^2/H^2) integral_(H/2)^H z^2 dif z=7b^2 H/24$, seven eighths of the whole.]

  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

#solution([3.1])[Solving for $x$ gives $x=plus.minus sqrt(1/4-(y-1)^2)$. The domain is $1/2<=y<=3/2$. The branches meet at $(0,1/2)$ and $(0,3/2)$.]

#solution([3.2])[At $x=1$ the points are $(1,plus.minus 2)$. Use $x=y^2/4$. Starting at $(4,-4)$, the point moves up and left to $(0,0)$, then up and right to $(4,4)$.]

#solution([3.3])[Use $y=1-1/2 sin t$, leaving $x$ unchanged. At $pi/2$ the point is $(0,1/2)$. Stopping at $pi$ gives the lower half ending at $(-1/2,1)$.]

#solution([3.4])[The angles are $0,pi,0$. The point travels from $(1/2,1)$ to $(-1/2,1)$ and back. It retraces the upper semicircle because $sin(pi-t)=sin t$.]

#solution([3.5])[Now $x=4s^2$ and $y=6s-1$. At $s=1/2$ the velocity is $(4,6)$ and speed $2sqrt(13)$. Both have doubled. The slope $6/4=3/2$ is unchanged.]

#solution([3.6])[The point is $(3sqrt(2)/2,sqrt(2))$. The ratio $2 cos t/(-3 sin t)$ gives $-2/3$. Implicit differentiation gives $2x/9+y y'/2=0$, so $y'=-4x/(9y)=-2/3$.]

#solution([3.7])[The ratio $t^3/t^2=t$ tends to zero. The tangent is vertical, $x=0$. Since $x^2=y^3$, the left branch descends to the origin and the right branch rises from it.]

#solution([3.8])[The points give $(3,3pi/2)$ and $(2sqrt(2),5pi/4)$. The first has $x=0$, so division by $x$ fails. Subtract $2pi$ for angles $-pi/2$ and $-3pi/4$.]

#solution([3.9])[Use $(-3,11pi/6)$ and $(3,-7pi/6)$. The first adds half a turn and changes sign. The second subtracts a full turn. Both give $(-3sqrt(3)/2,3/2)$.]

#solution([3.10])[The shift by $pi$ negates $r$, $cos theta$ and $sin theta$, leaving both products unchanged. Two circuits occur. The spiral radius increases by $pi$ instead of reversing sign.]

#solution([3.11])[At $pi/3$, $r=-2$, giving $(-1,-sqrt(3))$, the tip at $4pi/3$. On $[-pi/6,5pi/6]$ the interior zeros are $pi/6$ and $pi/2$.]

#solution([3.12])[Write $r=(3/2)/(1+1/2 cos theta)$. Thus $e=1/2$ and $d=3$. Angles 0 and $pi$ give $(1,0)$ and $(-3,0)$. Squaring $2r=3-x$ gives $(x+1)^2/4+y^2/3=1$. Since $x<=1$, the sign is valid.]

#solution([3.13])[The integral of $1+cos(2theta)$ over a full turn is $2pi$. The points repeat after $pi$ and the squared values add on both visits.]

#solution([3.14])[The adjacent zeros are 0 and $pi/3$. Integrating $1-cos(6theta)$ between them gives $pi/3$. Replacing $theta$ by $theta-pi/6$ in the cosine rose gives the sine rose.]

#solution([3.15])[Subtract from $pi$ to obtain $2pi/3-sqrt(3)/2$. Doubling the upper half cancels the sector factor. Integrate 1 from 0 to $pi/3$, then $4cos^2 theta$ to $pi/2$. This gives $pi/3+(pi/3-sqrt(3)/2)$.]

  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

#solution([4.1])[The endpoint is the starting point, so the displacement is zero. The full turn reaches the entire rim, of length $pi$ metres. The two quarter turns add $pi/2$, giving $3pi/2$ metres of travel.]

#solution([4.2])[With $E_n=pi-n sin(pi/n)$ we get $E_8 approx 0.0801252$ and $E_16 approx 0.0201475$. Their ratio is about 3.977. Dividing $E_16$ by that ratio predicts 0.005066. The actual $E_32 approx 0.005044$ gives a ratio near 3.994. The factor is not constant.]

#solution([4.3])[The integral gives $(3/4)4=3$, the accumulated vertical travel. It ignores horizontal movement. A horizontal segment from $x=0$ to 4 has length 4 but zero vertical travel.]

#solution([4.4])[Each chord measures $sqrt(2^2+4^2)$, so the lower bound is $4sqrt(5)$. For $g(u)=sqrt(1+u^2)$ Simpson gives $(1+4sqrt(2)+2sqrt(5)+4sqrt(10)+sqrt(17))/3 approx 9.3004$. Add 4 to the exact curved length to obtain 13.29 metres to the nearest centimetre.]

#solution([4.5])[The angular rates are $-2pi$ and $4pi$, giving speeds $pi$ and $2pi$. Distances are $pi$ and $2pi$ metres. Both displacements are zero. The absolute value changes the sign of the clockwise rate.]

#solution([4.6])[The speed is $sqrt(4t^2+9t^4)=abs(t)sqrt(4+9t^2)$. Double the integral over $[0,1]$. With $u=4+9t^2$ the length is $1/9 integral_4^13 sqrt(u) dif u=2(13sqrt(13)-8)/27$. The branches have opposite signs of $y$, so no arc repeats.]

#solution([4.7])[Since $r'=-2 sin theta$, the length factor is 2. The interval has width $pi$, giving $2pi$ for a circle of radius 1. Over a full turn each point is traced twice, giving $4pi$.]

#solution([4.8])[The factor is $2a abs(sin(theta/2))$. The sine is non-negative throughout, giving $8a$ on integration. The cusp is at the pole for 0 and $2pi$. The curve is the earlier cardioid rotated by $pi$ and scaled by $a$.]

#solution([4.9])[The slant length is $sqrt(15^2+8^2)=17$ cm. Area is $pi(6+14)17=340pi$ square centimetres. The shortfall relative to the true area is $100(17-15)/17 approx 11.76$ percent.]

#solution([4.10])[The radius is $1+(3x)/4$. Integrating $2pi(1+(3x)/4)5/4$ from 0 to 4 gives $25pi$. The radii 1 and 4 and slant length 5 also give $pi(1+4)5$.]

#solution([4.11])[Use $rho=sqrt(4-y)$ and $(dif x)/(dif y)=-1/(2sqrt(4-y))$. For $y<4$, the product $rho sqrt(1+((dif x)/(dif y))^2)$ equals $sqrt(17-4y)/2$. Take the limit at 4. The area $pi integral_0^4 sqrt(17-4y) dif y$ is $pi(17sqrt(17)-1)/6$.]

#solution([4.12])[Put $t_0=arccos(1-h/a)$. The integral from 0 to $t_0$ gives $2pi a^2(1-cos t_0)=2pi a h$, equal to the cylinder band. The hemisphere gives $2pi a^2$ and the full sphere $4pi a^2$.]

  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

#solution([5.1])[Integrating $1+x$ from 0 to 1 gives $3/2$ kg. The other half has $4-3/2=5/2$ kg, a fraction $5/8$ of the total. The mean density $4/2=2$ kg per metre equals $lambda(1)$ because the density is linear.]

#solution([5.2])[Integrate $10+2 sin t$ over $[0,pi]$ and $[pi,2pi]$. The masses are $10pi+4$ and $10pi-4$ grams. Each upper piece outweighs its reflected lower piece away from the endpoints, so the centre shifts upwards.]

#solution([5.3])[Write $-1+2(x-1)=0$. Thus $x=3/2$ metres. The contributions are $-1$ and $+1$ kg m.]

#solution([5.4])[The primitive is $x^3/3-x$. The two contributions are $-2/3$ and $4/3$ kg m. The right magnitude is twice the left. Absolute offsets give 2 kg m instead of $2/3$, losing the opposing directions.]

#solution([5.5])[Integrate to $b$ and set $b+b^2/2=2$. The admissible root $sqrt(5)-1 approx 1.236$ exceeds $7/6$. The equal masses have different mean distances from this dividing point, so their moments need not cancel.]

#solution([5.6])[Vertical symmetry gives $overline(x)=0$. About $y=1$ the moment is the integral of $(sin t)/2 (10+2 sin t)$ over a full turn. The linear sine term cancels and the square contributes $pi$ gram metres. Divide by $20pi$ grams for an upward shift of 0.05 m.]

#solution([5.7])[Multiply $(f-g)(f+g)/2$ to get $(f^2-g^2)/2$. For the symmetric strip this gives $(4-4)/2=0$. The equal contributions above and below have opposite signs.]

#solution([5.8])[The answer shifts to $(4/3,-1/3)$. The height remains $x$, so the area and horizontal coordinate stay fixed. The other coordinate is $1/4 integral_0^2 (x^2-2x) dif x=(8/3-4)/4=-1/3$.]

#solution([5.9])[The moment is $integral_0^R 2y sqrt(R^2-y^2) dif y=integral_0^(R^2) sqrt(u) dif u=2R^3/3$. Reflection gives $(0,-(4R)/(3pi))$ for the lower half.]

#solution([5.10])[The disk lies in $0<=x<=1$, $1/2<=y<=3/2$, where the arch is at least 3 high. Subtracting the disk on the right moves the centre left. Thus $overline(x)=(-pi/8)/(32/3-pi/4) approx -0.0397$ m. The height stays 1.64769 m to five decimals.]

#solution([5.11])[Solve $2/3+(x-1)=0$ for $x=1/3$ m. The largest available arm on the rail is 0.5 m. Hence the smallest load is $(2/3)/0.5=4/3$ kg at $x=0.5$.]

#solution([5.12])[The inertia is $2(0.5)(0.4)^2=0.16$ kg m². The energy is $0.16 dot 3^2/2=0.72$ joules. Halving the distances divides both by four, giving 0.04 kg m² and 0.18 joules at the same speed.]

#solution([5.13])[Integrating $x^2+x^3$ gives $8/3+4=20/3$. Subtract $4(7/6)^2$ to get $11/9$ kg m². Expanding the direct integral gives $20/3-2(7/6)(14/3)+4(7/6)^2=11/9$.]

  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

#solution([6.1])[Reversing the limits gives $-6$ J and the round trip gives zero. Adding both triangle magnitudes gives 10 J. That sum ignores the sign of the force.]

#solution([6.2])[The change is $100(0.05^2-0.20^2)=-3.75$ J. The spring delivers 3.75 J and the agent does $-3.75$ J as it resists the return.]

#solution([6.3])[Integrate $19620h$ from 1 to 4 to obtain $19620 dot 15/2=147150$ N. The extra pressure is 9810 Pa over 6 square metres, adding 58860 N.]

#solution([6.4])[Integrating $2sqrt(h)$ from 0 to 1 gives area $4/3$, a fraction $1/8$. For force the common factor 9810 cancels. The fraction is $(4/5)/(128/5)=1/32$. The top strip also has lower pressure.]

#solution([6.5])[Setting $20+8t-2t^2=26$ gives 1 and 3. The first filling occurs at 1 minute. The excess inflow from 1 to 2 is 2 litres, all lost. After 2 the level drops by 8 litres, leaving 18. The later root belongs to the unconstrained model.]

#solution([6.6])[The three hours use 2, 3 and 3 kWh. The bill is $0.20(2+3)+0.35(3)=2.05$ Swiss francs.]

#solution([6.7])[At hour 1 stock reaches zero. Until hour 2 all incoming material is used immediately. The lost demand is $integral_1^2 (4-2t) dif t=1$ square metre. From 2 to 4 the net gain is $integral_2^4 (2t-4) dif t=4$ square metres.]

#solution([6.8])[The primitive $t^2/4$ gives cumulative values $0,1/16,4/16,9/16,1$. Differences give the four stated probabilities. The flat bar gives $(1/4)(1/8)=1/32$ and the curve gives $(1/4)^2/4=1/64$.]

#solution([6.9])[Every nonzero constant leaves a negative part and zero gives no mass. The integral of $2abs(x)$ is 2, so use $abs(x)$ on $[-1,1]$ and zero elsewhere.]

#solution([6.10])[The accumulated area fraction is $h^(3/2)/8$, equal to 1 at 4. The deepest metre has probability $1-3sqrt(3)/8 approx 0.3505$ compared with $1/4$ for uniform depth. More area lies at large depths.]

#solution([6.11])[The exact mean is $integral_0^2 t^2/2 dif t=4/3$ minutes. The midpoint mean is $(1+9+25+49)/64=21/16$ minutes. Within each bin the density rises, placing more probability above its midpoint.]

#solution([6.12])[Use density $1/2$. Integrating $t/2$ and $t^2/2$ gives 1 and $4/3$. Variance is $1/3$ square minute and standard deviation $1/sqrt(3)$ minutes. This exceeds $sqrt(2)/3$. Multiplying the variances by 3600 gives 1200 and 800 square seconds respectively.]

#solution([6.13])[Integrate $2/x^3$ from 1 to $b$ to get $1-1/b^2$, tending to 1. The first moment gives $2-2/b$, tending to 2. The second moment gives $2 ln b$, which diverges. Thus the variance is infinite.]

  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

#solution([7.1])[The accumulated change at minute 3 is $24-18=6$ litres, so the initial volume is 24. Adding the maximum gain of 8 gives 32 litres. Over four minutes the two signed triangular areas cancel.]

#solution([7.2])[Use $V(t)=B+integral_1^t e^(-u^2) dif u$. At zero this is $B-integral_0^1 e^(-u^2) dif u$. For earlier times the reversed integral has a minus sign. Differentiating its variable lower bound cancels that sign, giving $e^(-t^2)$.]

#solution([7.3])[The initial rate is $6-40/5=-2$ litres per minute. The orange curve starts at 40 and falls towards 30. The constant solution fails the starting condition.]

#solution([7.4])[Differentiation gives $-(C/5)e^(-t/5)$, equal to $6-V/5$. At zero $V=30+C$, so $C=10$ for the 40-litre tank. Equilibrium requires $C=0$.]

#solution([7.5])[Integrate to get $arctan y-pi/4=t^3$. Thus $y=tan(t^3+pi/4)$ and the first positive pole occurs at $(pi/4)^(1/3)$. At zero $y=1$. The derivative is $3t^2 sec^2(t^3+pi/4)=3t^2(1+y^2)$.]

#solution([7.6])[First $y=0$ works. Otherwise $-1/y+1/2=t$, so $y=2/(1-2t)$ on $(-infinity,1/2)$. It grows without bound as $t$ approaches $1/2$ from below.]

#solution([7.7])[Solving $2^(t/3)=2^(3-t/3)$ gives $t=4.5$ hours and amount $2sqrt(2)$. The one-hour fractional gain is $2^(1/3)-1 approx 0.260$, while $k approx 0.231$ per hour is the instantaneous relative rate. Growth continues on the added amount.]

#solution([7.8])[Solve $6-V/4=0$ for 24 litres. The difference decays at rate $-1/4$, so $V=24+16e^(-t/4)$. For 26 litres $e^(-t/4)=1/8$, giving $4ln 8$ minutes.]

#solution([7.9])[With $v=4-2t$ and $x=2+4t-t^2$, the turn is at 2 s and 6 m. At 5 s, $x=-3$ m. Displacement is $-5$ m and distance $4+9=13$ m.]

#solution([7.10])[We have $y'=t y$, $y(1)=3$. Integrating $1/y$ gives $y=3e^((t^2-1)/2)$. The integrand has primitive $3e^((u^2-1)/2)$, so the integral adds $y(t)-3$ to 3.]

#solution([7.11])[The updates are $1-t$, then $1-t+t^2/2$, then $1-t+t^2/2-t^3/6$. At 1 the cubic gives $1/3$. The next term is positive, so the sum is low by at most $1/24$.]

#solution([7.12])[The first four terms give $1-1/3+1/10-1/42 approx 0.742857$. Adding $1/216$ gives 0.747487 approximately. These sums bracket the integral but round to different thousandths.]

#solution([7.13])[The chain rule gives $-4sqrt(d)d'=4$. Thus the height rises at $-d'=1/sqrt(d)$ metres per minute. The rates are 0.5 and 1. As the horizontal area shrinks to zero the predicted rate diverges. The filling model ends at capacity.]

#solution([7.14])[Use $9810 integral_d^4 2(h-d)sqrt(h) dif h$. At 4 the interval vanishes. At 0 this gives $9810 dot 128/5=251136$ N. At 1 the wet area is $integral_1^4 2sqrt(h) dif h=28/3$. Mean pressure is $151728/(28/3) approx 16257$ Pa and centroid depth is $58/35$ m.]

  ]
]
