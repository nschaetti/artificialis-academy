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
