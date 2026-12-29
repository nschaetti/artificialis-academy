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
