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
