#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to exercises]
#h2(numbered:false,outlined:false)[Section 1]

#solution("1.1")[The mass is $4 times 70+2 times 130=540$ g. Divide by 6 m to obtain 90 g/m. Replacing one metre adds $130-70=60$ g.]

#solution("1.2")[The field is $7t$ and the speed is 5. The integral is $integral_0^2 35t dif t=70$. The length is 10, so the average is 7. This is halfway between 0 and 14, as expected for linear variation at constant speed.]

#solution("1.3")[Use $(2 cos t,2 sin t)$ on $[0,pi]$. The speed is 2, so $m=integral_0^pi (4+2 sin t)2 dif t=8 pi+8$ g. The density ranges from 4 to 6 g/m and the length is $2 pi$ m. The result lies between $8 pi$ and $12 pi$ grams.]

#solution("1.4")[For $r(x)=(x,x^2)$ one square root comes from the given field and the other from $norm((1,2x))$. Their product simplifies the integral to $integral_0^1 x(1+4x^2) dif x=1/2+1=3/2$.]

#solution("1.5")[The speed is $sqrt(9+16)=5$. Ascending gives $5 integral_0^pi (2+4t) dif t=10 pi+10 pi^2$ grams. The reverse path has the same speed and height $4 pi-4u$. Its mass is $5 integral_0^pi (2+4 pi-4u) dif u=10 pi+10 pi^2$ grams.]

#solution("1.6")[For $x=t$ the parameter integral is $integral_0^1 t^2 dif t=1/3$. For $x=t^3$ it is $integral_0^1 t^6 dif t=1/7$. The first speed is 1, so its path integral is $1/3$. The second speed is $3t^2$, giving $integral_0^1 3t^8 dif t=1/3$ as well.]

#solution("1.7")[On the horizontal segment $dif s=dif x$ in the outward direction, so the contribution is $integral_0^2 (2+x) dif x=6$. On the vertical segment $x=2$ and the length is 1, giving 4. Each contribution repeats on the return. The total is $2(6+4)=20$.]

#solution("1.8")[The parametrisation $(cos t,sin t)$ has unit speed. The upper semicircle contributes $integral_0^pi sin t dif t=2$ and the lower contributes $integral_pi^(2 pi) sin t dif t=-2$. The total and mean are zero. For $abs(y)$ both halves contribute 2. The total is 4 and the mean is $4/(2 pi)=2/pi$.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 2]

#solution("2.1")[The displacement is $(6,8)$ and the length is 10 m. Thus $T=(3/5,4/5)$. The tangential force is $5(3/5)-2(4/5)=7/5$ N. The work is $10(7/5)=14$ J, also obtained as $30-16$.]

#solution("2.2")[The ramp is $sqrt(12^2+5^2)=13$ m long. The cable contributes $25 times 13=325$ J and the weight contributes $-50 times 5=-250$ J. The normal reaction does zero work. Thus kinetic energy increases by 75 J.]

#solution("2.3")[Along $r$, the dot product is $(t^2,2t) dot (1,2t)=5t^2$, giving $5/3$ J. Along $q$ it is $(u^4,2u^2) dot (2u,4u^3)=10u^5$. The integral is $10/6=5/3$ J again.]

#solution("2.4")[On $(t,t)$ the integrand is $t+2t=3t$, giving $3/2$ J. Via $(1,0)$ the horizontal leg gives zero and the vertical leg gives 2 J. Via $(0,1)$ the vertical leg gives zero and the horizontal leg gives 1 J. In increasing order the values are $1 < 3/2 < 5/3 < 2$ J.]

#solution("2.5")[Take $r(t)=(cos t,sin t)$ on $[0,pi]$. The force equals the unit tangent, so both integrals equal $pi$. In reverse the tangent changes sign. The work becomes $-pi$ J while the integral of the magnitude remains $pi$ in the same units.]

#solution("2.6")[The horizontal dot product is $4 sin^2 t+4 cos^2 t=4$ and the vertical term is $-3$. The contributions are $8 pi$ and $-6 pi$ J, giving $2 pi$ J. Replace $2 sin t$ by $-2 sin t$ for a clockwise climb. The horizontal term reverses but the rise stays positive, giving $-8 pi-6 pi=-14 pi$ J.]

#solution("2.7")[Velocity is $(2t,3)$ and acceleration is $(2,0)$. The net force is $(4,0)$ N, so power is $8t$ W. Integration from 0 to 2 gives 16 J. The squared speed rises from 9 to 25, giving a kinetic energy change of $(2/2)(25-9)=16$ J.]

#solution("2.8")[The field gives $54-48=6$ J. The weight gives $-60+60=0$ J. Resistance acts over $5+3+4=12$ m and contributes $-2 times 12=-24$ J. The three contributions sum to $-18$ J.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 3]

#solution("3.1")[The first circuit gives $5-2+4=7$. The second gives $-2+4+5=7$. The third goes backwards and contributes $-4+2-5=-7$. Two forward laps and one backward lap give $7+7-7=7$.]

#solution("3.2")[The field becomes $(-4 sin t,6 cos t)$ and the derivative is $(-2 sin t,2 cos t)$. The dot product is $8 sin^2 t+12 cos^2 t$. Each squared trigonometric function integrates to $pi$ over one full turn, so the circulation is $20 pi$. The clockwise value is $-20 pi$.]

#solution("3.3")[The bottom gives $integral_0^1 x dif x=1/2$ and the right gives $integral_0^1 2 dif y=2$. On the top we have $integral_1^0 (x+1) dif x=-3/2$. On the left $x=0$, giving zero. The sum is 1. Reversal negates the three nonzero values and leaves the zero unchanged.]

#solution("3.4")[The diameter contributes zero because $y=0$. The upper arc is $(2 cos t,2 sin t)$ with $0 <= t <= pi$. Its integral is $integral_0^pi (-4 sin^2 t) dif t=-2 pi$. This is also the total. The enclosed half-disc stays on the left, so the orientation is anticlockwise.]

#solution("3.5")[The outer circulation is $7+(-3)=4$. The left cell contributes $7-5=2$ on its unshared edges. The right has shared contribution $-5$, leaving $-3-(-5)=2$ on its unshared edges. These also sum to 4.]

#solution("3.6")[For a cell from $x=j$ to $x=j+1$, the horizontal sides give zero. The vertical sides give $(j+1)^2-j^2$. For $j=0,1,2$ this yields 1, 3 and 5. Their sum is 9. On the outer boundary the upward edge contributes $3^2=9$ and the downward edge contributes zero.]

#solution("3.7")[The loops give $8-3=5$ and $3-6=-3$. The two traversals of $V$ cancel, leaving $U$ out and $W$ back. The combined circulation is therefore $8-6=2$.]

#solution("3.8")[The large square has zero horizontal contributions. Its right side gives 2 and its left gives $-2$ since $x^2=1$ on both. The smaller square gives $1-0=1$ from its vertical sides. Thus a zero total on one boundary can hide nonzero circulation on a smaller circuit.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 4]

#solution("4.1")[Substitution gives $1-2t+2t^2-t^3$ with derivative $-2+4t-3t^2$. The gradient is $(y,x+2y)$. Its dot product with $(2t,-1)$ along the path is $2t(1-t)-(t^2+2-2t)$, the same expression. Integration gives $-2+2-1=-1$, matching $f(1,0)-f(0,1)=0-1$.]

#solution("4.2")[The endpoint difference is $-4-1=-5$. The field is $(2x,-2y)$. Along the first leg $integral_1^0 2x dif x=-1$. Along the second $integral_0^2 (-2y) dif y=-4$. The sum is $-5$.]

#solution("4.3")[The first leg contributes $-12(9-4)=-60$ J. The descent gives $-12(1-9)=96$ J. Gravity does 36 J in total, so the potential energy decreases by 36 J.]

#solution("4.4")[Integration gives $f=x^3+2x y+g(y)$. The second component requires $g'=cos y$, so $g=sin y+5$ after imposing the initial value. The integral is $(1+pi+1+5)-5=2+pi$.]

#solution("4.5")[Integrating the first component gives $f=x^2 y+x y^2+g(y)$. Matching the second gives $g'=0$. The endpoint difference is 2. Along the curve the dot product is $(2t^3+t^4)+(t^2+2t^3)2t=4t^3+5t^4$. Integration from 0 to 1 gives $1+1=2$.]

#solution("4.6")[Integrate $y z$ in $x$ to get $x y z+g(y,z)$. The last two components give $g_y=1$ and $g_z=2z$, so take $f=x y z+y+z^2$. The endpoints are $(1,0,0)$ and $(1,0,2 pi)$, giving $4 pi^2$. The horizontal projection closes but the space curve does not.]

#solution("4.7")[Matching $P_y$ and $Q_x$ requires $k=3$. In that case $f=3x y+x^2+2y^2$ works. For general $k$ the contributions from the bottom, right, top and left are $1,5,-k-1,-2$. Their sum is $3-k$, nonzero whenever $k != 3$.]

#solution("4.8")[The endpoints both have value 1, so the gradient integral is zero. In fact the gradient is radial and perpendicular to the tangent everywhere. Its magnitude is 2 and the arc has length $pi$, giving $2 pi$ for the scalar integral. Only the signed tangential integral is an endpoint difference.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 5]

#solution("5.1")[We have $I(W)=2$, $I(V)=2+4=6$ and $I(U)=6$. Go out on $V$ and return on $W$. The loop gives $6-2=4$, ruling out path independence.]

#solution("5.2")[The horizontal integral gives $x^2$ and the vertical integral gives $x y+y^2$. Hence $f=x^2+x y+y^2$. The endpoint difference is $7-1=6$. On the first leg $integral_1^2 (2x-1) dif x=2$. On the second $integral_(-1)^1 (2+2y) dif y=4$. The sum agrees.]

#solution("5.3")[The disc and the half-plane are convex, so the straight-line contraction to a fixed interior point stays inside each domain. Zero curl suffices on both. In the punctured disc the vortex is a counterexample. Its circulation on the circle of radius $1/2$ is $2 pi$.]

#solution("5.4")[The logarithm is defined since $x^2+y^2>0$. Differentiating gives $f_x=x/(x^2+y^2)$ and $f_y=y/(x^2+y^2)$. Thus the integral along any allowed route is $(ln 4-ln 1)/2=ln 2$. The direct line passes through the excluded origin. A semicircle of radius 1 followed by a segment on the negative axis works.]

#solution("5.5")[Both trips end at $(0,3)$ because the angles differ by $4 pi$. The dot product with the angular derivative is 1, so the integrals are $5 pi/2$ and $-3 pi/2$. Their difference represents two anticlockwise turns.]

#solution("5.6")[The added field is the gradient of $x^2+y^2$. Its integral around any closed path is zero. The circulation therefore remains $2 pi$, so the sum cannot be path independent.]

#solution("5.7")[On $y>0$, differentiation gives $g_x=-y/(x^2+y^2)$ and $g_y=x/(x^2+y^2)$. In the first quadrant the two positive acute angles $arctan(y/x)$ and $arctan(x/y)$ are complementary. Thus $f-g=pi/2$. Adding a constant does not change the gradient.]

#solution("5.8")[Dividing by $pi R^2$ gives 2 for rigid rotation and $2/R^2$ for the vortex. The second ratio grows without bound as $R$ tends to zero. These circles shrink towards the origin, where the vortex has no value. At every allowed point sufficiently small circles centred there avoid the singularity and lie with their interiors in a rectangle supporting a local potential.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 6]

#solution("6.1")[Reverse both inner readings, including the negative one. The result is $14-5-(-2)=11$. Reversing every component changes the total to $-11$.]

#solution("6.2")[The curl is $2x-x=x$, giving $integral_0^2 3x dif x=6$. Starting at the origin, the bottom contributes zero since $y=0$. The right side contributes $integral_0^3 4 dif y=12$. The top gives $integral_2^0 3x dif x=-6$ and the left gives zero since $x=0$. The sum is 6.]

#solution("6.3")[The sloping edge has $x=2(1-y)$. At height $y$ the curl $3-2y$ is constant across that width. The anticlockwise circulation is
$ integral_0^1 (3-2y) 2(1-y) dif y=6-5+4/3=7/3. $
Reverse the direction for the requested clockwise value $-7/3$.]

#solution("6.4")[The lower arc $y=x^2$ runs from left to right, keeping the region above it on the left. The curl is $2x+1$. Integrating over the slice height gives
$ integral_0^1 (2x+1)(x-x^2) dif x=1/2+1/3-1/2=1/3. $]

#solution("6.5")[The curl $2x$ changes sign under reflection in the vertical axis. The two halves contribute $integral_(-1)^0 4x dif x=-2$ and $integral_0^1 4x dif x=2$. The total is zero although the curl is nonzero everywhere off the vertical axis.]

#solution("6.6")[The curl is 2 everywhere. The hole lies entirely inside the larger disc since $2+1<4$. The remaining area is $16 pi-pi=15 pi$, so the circulation is $30 pi$. Moving the hole within the disc preserves this value because the curl is constant.]

#solution("6.7")[On the annulus the vortex has zero curl and the rotation has curl 2. The full boundary gives $2 pi (4-1)=6 pi$. On the outer circle the vortex contributes $2 pi$. The rotation has speed 2 along a circle of length $4 pi$, adding $8 pi$. The outer total is $10 pi$. The clockwise inner circle contributes $-2 pi-2 pi=-4 pi$, as required.]

#solution("6.8")[Integrate the two constant bounds over the unit disc. By Green's theorem the anticlockwise circulation lies between $2 pi$ and $5 pi$ inclusive. Since $4<2 pi$, the proposed reading is impossible.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 7]

#solution("7.1")[Turn the displacement $(3,-4)$ clockwise and divide by 5 to obtain $n=(-4,-3)/5$. The flux is $(2,-1) dot (-4,-3)=-5$. The flow is into the region.]

#solution("7.2")[The curl and divergence are both 2. Each integral therefore gives $2 dot 9 pi=18 pi$. On the circle $(x,y)$ is outward with magnitude 3 and $(-y,x)$ is positively tangent with magnitude 3. Each relevant component acts over length $6 pi$.]

#solution("7.3")[The divergence is $3x$, so the flux is
$ integral_0^2 3x(1-x/2) dif x=6-4=2. $
The coordinate axes contribute zero. Along the slope $y=1-x/2$, take $x$ from 2 to 0. Then $x^2 dif y-x y dif x=(-x^2/2-x(1-x/2)) dif x=-x dif x$, giving 2 again.]

#solution("7.4")[Remove the open unit disc. The remaining divergence is zero, while the clockwise inner boundary contributes $-2 pi$. The square therefore contributes $2 pi$. The second square avoids the singularity and its flux is zero.]

#solution("7.5")[The intersections have $y=0,2$. Travel up the right arc $x=2y$ and down the left arc $x=y^2$. Thus $integral.cont x dif y=integral_0^2 (2y-y^2) dif y=4-8/3=4/3$.]

#solution("7.6")[Here $x y'-y x'=-12$ and the lap is clockwise. The signed result is $-12 pi$ and the area is $12 pi$. The divergence is $2+1=3$, so outward flux is $36 pi$ regardless of the boat's direction.]

#solution("7.7")[The successive edge terms are $0,4,2,4,6,0$. Half the sum is 8. The lower strip has area $4 dot 1=4$ and the upper rectangle has area $2 dot 2=4$, confirming the result.]

#solution("7.8")[The water covers $15 pi-pi=14 pi$. Both divergence and curl equal 2, giving $28 pi$ for each integral. Omitting the inner boundary gives the full ellipse result $30 pi$ in each case, an overestimate of $2 pi$.]
