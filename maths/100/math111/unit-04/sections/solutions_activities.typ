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
