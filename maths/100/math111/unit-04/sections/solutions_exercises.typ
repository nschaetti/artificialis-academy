#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
#solution([1.1])[Heights at $1/2,3/2$ are $5/4,13/4$. The estimate is $9/2$. The exact value is $2+8/3=14/3$. Each tangent lies below this convex parabola, so the midpoint sum falls short by $1/6$.]

#solution([1.2])[The intersections have $x=0,3$. Integrating $3x-x^2$ from 0 to 3 gives $27/2-9=9/2$. At height $y$ the endpoints are $y/3$ and $sqrt(y)$. Integrating $sqrt(y)-y/3$ from 0 to 9 gives $18-81/6=9/2$.]

#solution([1.3])[Both ordinates are negative for $-2<=x<=2$, since $x^2<=4$. Subtract the lower from the upper. The gap is $4-x^2$, giving $2(8-8/3)=32/3$.]

#solution([1.4])[The width $2-y-y^2=(1-y)(2+y)$ is positive from $-2$ to 1. Evaluate $2y-y^2/2-y^3/3$ at 1 and $-2$ to obtain $7/6+10/3=9/2$.]

#solution([1.5])[The factors $(x+1)(x-2)$ give cuts at $-1,2$. Using $x^3/3-x^2/2-2x$, the three signed contributions are $11/6,-9/2,11/6$. Their sum is $-5/6$. Adding magnitudes gives $49/6$.]

#solution([1.6])[The lines meet at $(2,4)$. Vertically, $integral_0^2 2x dif x+integral_2^6 (6-x) dif x=4+8=12$. Horizontally one integral suffices, $integral_0^4 (6-y-y/2) dif y=24-12=12$.]

#solution([1.7])[Shifting $x$ by 2 reverses the sine's sign and preserves its magnitude. The sine is positive on $(0,2)$. Double $integral_0^2 sin(pi x/2) dif x=4/pi$ to obtain $8/pi$.]

#solution([1.8])[The area is $2 dot 12 dot 6/3=48$ square metres. The boundary $y=6-x^2/6$ reaches 4 at $x=plus.minus sqrt(12)$. The width is $4sqrt(3)$ metres.]

#solution([1.9])[In principal axes, $x^2/25+y^2/9<=(x^2+y^2)/9<=4/9$ throughout the disk. Therefore the remaining area is $5 dot 3pi-4pi=11pi$.]

#solution([1.10])[For $0<=x<=1$ the missing length is $2sqrt(1-x^2)$. The area is $2(integral_0^1 (4-2sqrt(1-x^2)) dif x+integral_1^3 4 dif x)$. The quarter circle contributes $pi/4$, giving $24-pi$.]

#solution([1.11])[The trapezoids give $2(4+5+6)=30$ square metres. Simpson gives $2(16+10+24)/3=100/3$ square metres. Widths between stations are unknown. Different profiles can match all five readings.]

#solution([1.12])[For $0<=t<=2$ the highest possible top is $4-t^2$. Thus $A(t)=8t-2t^3$ and $A'(t)=8-6t^2$. The derivative switches from positive to negative at $2/sqrt(3)$, and both endpoints give zero. The maximum is $32/(3sqrt(3))$ square metres, a fraction $1/sqrt(3)$ of the window.]

  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 2]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

#solution([2.1])[Each gap is 2 metres. The estimate is $2(9/2+12+14+10/2)=71$ cubic metres. This is exact if area varies linearly between stations. Linear variation of radius alone would not ensure this.]

#solution([2.2])[The midpoint areas are $8.75,6.75,2.75$. Each width is 1, giving $18.25$. Integrating $9-z^2$ from 0 to 3 gives $27-9=18$. The midpoint sum exceeds it by $1/4$.]

#solution([2.3])[Disks of radius $sqrt(x)$ give $pi integral_0^4 x dif x=8pi$. The cylinder of radius 2 and length 4 has volume $16pi$, twice the result.]

#solution([2.4])[The segment touches the axis, so the face is a disk of radius $4-x^2$. Using symmetry gives $2pi integral_0^2 (16-8x^2+x^4) dif x=2pi(32-64/3+32/5)=512pi/15$.]

#solution([2.5])[Radii are $5-x^2$ and 1. Subtract the previous squared radius from $(5-x^2)^2-1$ to get $2(4-x^2)$. The increase is $2pi$ times the region area $32/3$, or $64pi/3$.]

#solution([2.6])[Up to 1 the segment touches or crosses the axis and $x+1$ reaches farther. Beyond 1 the hole radius is $x-1$. Hence $V/pi=integral_0^1 (x+1)^2 dif x+integral_1^3 4x dif x=7/3+16=55/3$.]

#solution([2.7])[The height is $6-2x$. Integrate $2pi x(6-2x)$ from 0 to 3 to get $2pi(27-18)=18pi$. The cone has volume $pi dot 3^2 dot 6/3=18pi$.]

#solution([2.8])[Radius $3-x$ and height $x^2$ give $2pi integral_0^2 (3x^2-x^3) dif x=8pi$. At height $y$, $x$ runs from $sqrt(y)$ to 2. Thus $V=pi integral_0^4 ((3-sqrt(y))^2-1) dif y$.]

#solution([2.9])[The shell radius is $y$ and its length is $2sqrt(a^2-y^2)$. Put $u=a^2-y^2$ in $4pi integral_0^a y sqrt(a^2-y^2) dif y$. This gives $2pi integral_0^(a^2) sqrt(u) dif u=4pi a^3/3$.]

#solution([2.10])[The diagonal $d=2sqrt(9-x^2)$ gives side $d/sqrt(2)$. Thus $A=2(9-x^2)$. Integrating from $-3$ to 3 gives $4(27-9)=72$.]

#solution([2.11])[From the small end, the side grows linearly as $2+4z/3$. Set $u=2+4z/3$. Then $V=3/4 integral_2^6 u^2 dif u=(216-8)/4=52$ cubic metres.]

#solution([2.12])[At axial distance $z$ from the centre the face area is $pi(25-z^2-9)$ for $|z|<=4$. Integration gives $2pi(64-64/3)=256pi/3$. For sphere radius $R$ and drill radius $r$, half the remaining height is $c=sqrt(R^2-r^2)$. The faces have area $pi(c^2-z^2)$ on $[-c,c]$, so only the height matters.]

  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 3]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

#solution([3.1])[Divide by 36 to obtain $x^2/9+y^2/4=1$. Thus $y=plus.minus 2sqrt(1-x^2/9)$ for $|x|<=3$. Use $(3 cos t,-2 sin t)$ on $[0,2pi]$. The initial velocity points down and the angle covers a full turn.]

#solution([3.2])[Since $t=y/2$, $x=y^2/4-1$ for $-4<=y<=2$. Motion is upwards from $(3,-4)$ through $(-1,0)$ to $(0,2)$.]

#solution([3.3])[Angles $t$ and $-3t$ give one anticlockwise and three clockwise circuits. The velocity lengths are $sqrt(sin^2 t+cos^2 t)=1$ and $3sqrt(sin^2(3t)+cos^2(3t))=3$.]

#solution([3.4])[At 1 the point is $(2,-2)$ and velocity $(2t,3t^2-3)=(2,0)$. Speed is 2 and the tangent is $y=-2$. Only $t=0$ gives zero horizontal velocity, with vertical velocity $-3$. The tangent there is $x=1$.]

#solution([3.5])[The times are $t=plus.minus 1$. The velocities $(2t,3t^2-1)$ are $(-2,2)$ and $(2,2)$. Hence $y=-x$ and $y=x$ describe the two branches locally to first order.]

#solution([3.6])[The first point gives $(-2sqrt(3),-2)$, hence $(4,7pi/6)$ in polar form. For the second $r=2$, and the signs give quadrant IV, so use $(2,5pi/3)$.]

#solution([3.7])[Multiplying by $r$ gives $x^2+(y-2)^2=4$. From 0 to $pi$ the radius is non-negative and the circle is traced once from the pole. The area is $8 integral_0^pi sin^2 theta dif theta=4pi$.]

#solution([3.8])[Each interior ray is used once. Integrating $theta^2/8$ from 0 to $2pi$ gives $(2pi)^3/24=pi^3/3$.]

#solution([3.9])[The right petal runs from $-pi/4$ to $pi/4$. Its area is $9/4$ times the integral of $1+cos(4theta)$ over that range, or $9pi/8$. The tips are $(plus.minus 3,0)$ and $(0,plus.minus 3)$, the latter from negative radii. Four petals give $9pi/2$.]

#solution([3.10])[Normalise to $3/(1+(3/2)cos theta)$. Thus $e=3/2$, $d=2$. This hyperbola branch has directrix $x=2$. Positivity requires $|theta|<arccos(-2/3)$. At either end the denominator tends to zero from above and $r$ grows without bound.]

#solution([3.11])[We require $cos theta>=0$. By symmetry the area equals the integral of $2cos theta+cos^2 theta$ from 0 to $pi/2$. The result is $2+pi/4$.]

#solution([3.12])[Velocity $(-sin(2t),cos(2t))$ has length 1. In $2pi$ time units the cutter travels $2pi$, twice the circumference. Both turns cut the same rim. The opening occupies only $pi(1/2)^2=pi/4$ square unit.]

  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 4]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

#solution([4.1])[The fourth side closes the path, so the distance is 8 metres and displacement zero. The logger joins the three readings by two diagonals, each $2sqrt(2)$ metres, giving $4sqrt(2)$ metres.]

#solution([4.2])[The endpoints give $sqrt(4+16)=2sqrt(5)$. The intermediate point $(1,1)$ gives $sqrt(2)+sqrt(10)$. Refinement increases the sum strictly because the three points are not collinear. Each chord can be refined again on this strictly convex graph.]

#solution([4.3])[Since $y'=sqrt(x)$, integrate $sqrt(1+x)$ from 0 to 3 to get $2(8-1)/3=14/3$. The vertical rise is $2sqrt(3)$, so the chord is $sqrt(9+12)=sqrt(21)<14/3$.]

#solution([4.4])[The slope is $-tan x$, so the factor is $abs(sec x)=sec x$ since cosine is positive. The primitive $ln(sec x+tan x)$ gives $ln(2+sqrt(3))$ after subtracting $ln 1$.]

#solution([4.5])[The speed is $6abs(t)sqrt(1+t^2)$. Double the positive half and substitute $u=1+t^2$ to get $6 integral_1^2 sqrt(u) dif u=4(2sqrt(2)-1)$. The sign of $y$ distinguishes the branches.]

#solution([4.6])[Speed 2 gives $5pi$ travelled. The first turn covers the full rim of length $4pi$. The final quarter turn repeats an arc. From $(2,0)$ to $(0,2)$ the displacement has magnitude $2sqrt(2)$.]

#solution([4.7])[Both $r$ and $r'$ equal $e^theta$. The length is $sqrt(2) integral_0^(ln 2) e^theta dif theta=sqrt(2)$. The radius increases by only 1 because angular motion also contributes.]

#solution([4.8])[The equation is $x^2+(y-3/2)^2=9/4$. The radius is positive between the two visits to the pole, with distinct rays. The length factor is $sqrt(9sin^2 theta+9cos^2 theta)=3$. This gives $3pi$, the circumference.]

#solution([4.9])[The slant length is 5, so $S=pi(2+5)5=35pi$. The two disks add $pi(4+25)=29pi$, giving $64pi$ in total.]

#solution([4.10])[With radius $x$, the area is $2pi integral_0^1 x sqrt(1+4x^2) dif x$. Put $u=1+4x^2$ for $pi(5sqrt(5)-1)/6$. The disk at $y=1$ of radius 1 adds $pi$.]

#solution([4.11])[Both use $dif s=sqrt(5) dif x$. Integrating the radii $3-x$ and $2x+1$ from 0 to 2 gives 4 and 6. Multiply by $2pi sqrt(5)$ to obtain $8pi sqrt(5)$ and $12pi sqrt(5)$. The second average radius is larger.]

#solution([4.12])[The speed is $a$ and radius $R+a cos t>0$. Thus $S=2pi a integral_0^(2pi) (R+a cos t) dif t=4pi^2 a R$. Each radius and height pair occurs once apart from the closing point, so the bands cover the torus once.]

  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 5]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

#solution([5.1])[The accumulated mass is $2x+x^3/3$ from the left end. At 3 this is 15 kg, giving 5 kg per metre on average. The final metre has $15-(4+8/3)=25/3$ kg.]

#solution([5.2])[The speed is $sqrt(9sin^2 t+9cos^2 t)=3$. Thus $m=3 integral_0^pi (2+sin t) dif t=6pi+6$ kg. A radian corresponds to three metres of wire, so ignoring the length factor gives one third of the mass.]

#solution([5.3])[The total mass is 6. The moment about 0 is $-4+1+12=9$ kg m. About 2 it is $9-2 dot 6=-3$ kg m. The centre lies at $9/6=1.5$ m.]

#solution([5.4])[Integrating $k x$ gives $m=k L^2/2$, so $k=(2m)/L^2$. The first moment is $k L^3/3$. Dividing by the mass gives $2L/3$ from the light end.]

#solution([5.5])[The beam acts at its midpoint 2. The combined centre is $(6 dot 2+2 dot 4)/8=2.5$ m from the left. About that support the moments are $-3$ and $+3$ kg m.]

#solution([5.6])[Lengths 4 and 2 weight the midpoints $(2,0)$ and $(4,1)$. The common density cancels, giving $overline(x)=(8+8)/6=8/3$ and $overline(y)=2/6=1/3$.]

#solution([5.7])[Intersections occur at 0 and 2. The line is above the parabola. Integrating $2x-x^2$ gives $A=4/3$. The horizontal numerator is $integral_0^2 (2x^2-x^3) dif x=4/3$. The vertical one is $1/2 integral_0^2 (4x^2-x^4) dif x=32/15$. The centroid $(1,8/5)$ lies between heights 1 and 2 there.]

#solution([5.8])[The width is $sqrt(y)$, with midpoint $sqrt(y)/2$. The area is $16/3$. The horizontal numerator is $integral_0^4 y/2 dif y=4$. The vertical one is $integral_0^4 y^(3/2) dif y=64/5$. Division gives $(3/4,12/5)$.]

#solution([5.9])[The cut removes material on the right, so the centre shifts left. Symmetry gives $overline(y)=2$. Subtracting the hole's moment gives $overline(x)=(72-4pi)/(24-pi)=3-pi/(24-pi)$.]

#solution([5.10])[Odd terms integrate to zero. Thus $m=2$, $M_0=integral_(-1)^1 x^2 dif x=2/3$, and $overline(x)=1/3$. Integrating $x^2+x^3$ gives $I_0=2/3$ kg m². The numerical match with $M_0$ does not extend to the units.]

#solution([5.11])[The offset from the centre is $L/4$. Thus $I=m L^2(1/12+1/16)=7m L^2/48$. Directly, integrate $(m/L)(x-L/4)^2$ from 0 to $L$ to obtain $m/(3L)((3L/4)^3+(L/4)^3)$, the same value.]

#solution([5.12])[Every piece lies distance $R$ from the perpendicular axis, giving $m R^2$. For the horizontal diameter use $dif m=m/(2pi) dif t$ and distance $R abs(sin t)$. The integral of $sin^2 t$ over a full turn is $pi$, giving $m R^2/2$.]

  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 6]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

#solution([6.1])[The force vanishes at 2. The first triangle contributes $2 dot 6/2=6$ J. The second contributes $-3 dot 9/2=-13.5$ J. Net work is $-7.5$ J.]

#solution([6.2])[The stiffness is $15/0.06=250$ N per metre. The work is $125(0.12^2-0.04^2)=1.6$ J. Dividing by 0.08 m gives a mean force of 20 N.]

#solution([6.3])[Integrate $9810 dot 1.5h$ from 2 to 5 to get $9810 dot 1.5 dot 21/2=154507.5$ N. The area is 4.5 square metres and the mean depth 3.5 m, giving the same product.]

#solution([6.4])[Similar triangles give $w(h)=4h/3$. Integrate $9810 dot 4h^2/3$ from 0 to 3 to obtain $9810 dot 12=117720$ N. The base is the widest and deepest part.]

#solution([6.5])[The volume is $12+6t-t^2$ litres. The rate changes from positive to negative at 3 minutes. Capacity must be at least $V(3)=21$ litres. At 6 minutes 12 litres remain.]

#solution([6.6])[The primitive $2t+t^2/2$ gives 2.5 kWh at 1 hour and 10.5 kWh at 3. The cost is $0.30 dot 2.5+0.15 dot 8=1.95$ Swiss francs.]

#solution([6.7])[The balance is $50+2t^2-12t$. Its rate changes from negative to positive at day 3. The minimum is 32 credits and the final balance is 40 credits.]

#solution([6.8])[The triangle has area $2c$, so $c=1/2$. Integrating $1-x/2$ from $1/2$ to $3/2$ gives $1/2$. The mean is the integral of $x-x^2/2$ from 0 to 2, giving $2-4/3=2/3$.]

#solution([6.9])[Divide width $4h/3$ by area 6 to get $2h/9$ on $[0,3]$, zero elsewhere. The probability is $1-4/9=5/9$. Integrating $2h^2/9$ gives mean depth 2 m. This also checks the force $9810 dot 6 dot 2$ N.]

#solution([6.10])[Integrating $3x^3$ and $3x^4$ gives $3/4$ and $3/5$. The variance is $3/5-9/16=3/80$ and the standard deviation is $sqrt(3/80)$.]

#solution([6.11])[The primitive $-e^(-2t)$ gives total probability 1 and tail probability $e^(-2)$. Integrate $2t e^(-2t)$ by parts. The endpoint term $-t e^(-2t)$ vanishes at zero and in the limit. The remaining integral of $e^(-2t)$ gives half a minute.]

#solution([6.12])[The integral of $x^(-p)$ is $1/(p-1)$ over this range, so $c=p-1$. The first moment uses $x^(1-p)$ and converges for $p>2$. The second uses $x^(2-p)$ and converges for $p>3$, the condition for finite variance. At each threshold the corresponding integral diverges logarithmically.]

  ]
]

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 7]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

#solution([7.1])[The change since opening is $12t-3t^2/2$. At 2 it is 18 kg, giving 32 kg initially. The rate changes sign at 4, so the peak is $32+24=56$ kg. At 6 the stock is $32+18=50$ kg.]

#solution([7.2])[Integrate from 1 to $t$ to get $Q(t)=5+arctan t-pi/4$. Since $arctan t$ tends to $pi/2$, the limit is $5+pi/4$.]

#solution([7.3])[Both start at 1. The first has slope 0 at zero instead of 2. The second has derivative $2(1+t)=2abs(1+t)$ for $t>=0$. For $t<-1$ its derivative is negative, impossible for the given right side.]

#solution([7.4])[The equilibrium $y=3$ gives zero on both sides. Otherwise $ln(abs(y-3)/2)=t^2$. Since $y(0)<3$, take $y=3-2e^(t^2)$. The derivative is $-4t e^(t^2)=2t(y-3)$ and the initial value is 1.]

#solution([7.5])[With $m'=k m$, $e^(4k)=3/4$. Thus $m=80(3/4)^(t/4)$. Half-life is $(4ln(1/2))/ln(3/4) approx 9.64$ days. After three four-day periods the mass is 33.75 kg.]

#solution([7.6])[The excess $D=T-20$ satisfies $D'=-k D$. It halves from 60 to 30 in ten minutes. Thus $D=60 dot 2^(-t/10)$. Set $D=5$ for $t=(10ln(12))/ln(2) approx 35.85$ minutes.]

#solution([7.7])[Integrating twice gives $v=3-t^2$ and $x=1+3t-t^3/3$. The turn is at $sqrt(3)$ seconds and position $1+2sqrt(3)$ m. At 3 seconds the position is 1 m again. Total distance is $4sqrt(3)$ m.]

#solution([7.8])[Use $y(t)=integral_0^t (2y(u)+1) dif u$. The updates are $t$, $t+t^2$ and $t+t^2+2t^3/3$. The proposed function starts at zero and has derivative $e^(2t)=2y+1$.]

#solution([7.9])[Integrate $1-t^2+t^4/2$ to get $1/2-1/24+1/320 approx 0.4614583$ litre. The next term is negative with magnitude $1/5376$. The bounds lie between 0.46127 and 0.46146 litre, both rounding to 461 mL.]

#solution([7.10])[Until full, $V'=8-V/5$ gives $V=40-30e^(-t/5)$. At 25 litres $t=5ln 2$ minutes. Then the outlet removes 5 litres per minute. The excess spills at 3 litres per minute, giving $3(8-5ln 2) approx 13.60$ litres.]

#solution([7.11])[Set $2t+t^2/2=64/3$. The positive root is $-2+sqrt(140/3)$ minutes. At minute 2 the volume is 6, hence $d^(3/2)=8-18/8=23/4$. The height is $4-(23/4)^(2/3)$ m.]

#solution([7.12])[Write $A=4/3(8-2sqrt(2))$ and $J=4/5(32-4sqrt(2))$ for wet area and its moment about the roof level. The force is $9810 integral_2^4 2(h-2)sqrt(h) dif h=9810(J-2A) approx 71453$ N. The mean depth is $J/A-2$, giving the same force. Solve $2t+t^2/2=2A$ for $t=-2+sqrt(4+4A) approx 3.62$ minutes.]

  ]
]
