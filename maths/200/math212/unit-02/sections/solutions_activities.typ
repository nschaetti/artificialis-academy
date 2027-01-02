#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to activities]
#h2(numbered:false,outlined:false)[Section 1]

#solution("1.1")[The heavier material replaces two metres of the lighter 120 g/m material. Expect an increase of $2(180-120)=120$ g. The new mass is $200+540+120=860$ g. The three labels are unchanged, so their unweighted average is unchanged too.]

#solution("1.2")[Each piece is half a metre long. The lower estimate is $(100+105+110+115)/2=215$ g. The upper estimate is $(105+110+115+120)/2=225$ g. The gap halves from 20 g to 10 g. Each density is a mass per metre and contributes half that mass over half a metre.]

#solution("1.3")[The field becomes $1+3u/5$ and $norm(q'(u))=sqrt(9+16)/5=1$. Thus $integral_0^5 (1+3u/5) dif u=5+15/2=25/2$. The parameter is the distance travelled from the origin.]

#solution("1.4")[Solve $t^2=1/4$ on the allowed interval to get $t=1/2$. The substitution from Example 1.4 now ends at $u=2$. The mass is $(2 sqrt(2)-1)/2 approx 0.914$ g, well below half of 5.09 g. The early part is both less dense and less steep, so each horizontal increment carries less wire and each metre of wire has less mass.]

#solution("1.5")[The density varies linearly with distance. On the lower turn its mean is $(100+130)/2=115$ g/m. On the upper turn it is $(130+160)/2=145$ g/m. The lengths are equal, so the upper fraction is $145/(115+145)=29/52 approx 0.558$. A uniform cable would put exactly half its mass in each turn.]

#solution("1.6")[The scanner slows near $x=1$, giving more time to high readings. The time average is $integral_0^1 3(2t-t^2) dif t=2$ g/m. The speed is $2-2t$. Set $u=2t-t^2$ in the mass integral to get $integral_0^1 3u dif u=3/2$ g. The length average remains 1.5 g/m.]

#solution("1.7")[Forward, $integral_0^2 (x-1) dif x=0$. Backwards, $x=2-t$ gives unit speed and $integral_0^2 (1-t) dif t=0$. The left and right halves carry $-1/2$ C and $+1/2$ C respectively. Their charges cancel even though the density vanishes only at the midpoint.]

#solution("1.8")[Both broken paths have length 2. The vertical part of each contributes $3/2$. Along the top edge the field equals 2 instead of 1 along the bottom. The new integral is $3/2+2=7/2$, one more than before.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 2]

#solution("2.1")[The unit tangent is $(4/5,3/5)$. The vertical lift gives $(0,20) dot T=12$ N, so its work is $12 times 5=60$ J. A force along the ramp contributes its entire magnitude, giving $20 times 5=100$ J.]

#solution("2.2")[Let the horizontal push have magnitude $p$. The work balance is $4p-60=0$, hence $p=15$ N. Along the ramp the push contributes $15(4/5)=12$ N and gravity contributes $-20(3/5)=-12$ N. The normal support contributes zero along the tangent.]

#solution("2.3")[Each half has displacement $(2,1.5)$. The horizontal forces at the start, middle and end are 12, 13.5 and 15 N. Left endpoints give $2(12+13.5)=51$ J and right endpoints give $2(13.5+15)=57$ J. The force grows throughout each interval, so the first estimate is low and the second high. Their mean is exact here because the force varies linearly.]

#solution("2.4")[Both forces have magnitude 2 N. The new force points radially outwards, perpendicular to the tangent. Indeed $(2 cos t,2 sin t) dot (-2 sin t,2 cos t)=0$ throughout. The work is zero.]

#solution("2.5")[The vertical lift contributes zero. On the top segment the horizontal force is 15 N, giving $15 times 4=60$ J. Both broken routes have length $3+4=7$ m. The horizontal motion takes place at different heights, so the work differs by $60-48=12$ J.]

#solution("2.6")[The third component of $q'$ is $1/pi$, so the work is $integral_0^(6 pi) (-20/pi) dif u=-120$ J. Constant speed means zero change in kinetic energy. The normal reaction does zero work, so the drive must supply $+120$ J.]

#solution("2.7")[The motor does 54 J on the direct climb. Returning via $D$ reverses the 48 J route, giving $54-48=6$ J. Retracing the ramp gives $54-54=0$ J. Both trips close, but only the second exactly retraces the climb.]

#solution("2.8")[The fixed force gives $(3,0) dot (4,3)=12$ J out and $(3,0) dot (-4,-3)=-12$ J back. The sum is zero. Resistance changes direction to oppose both displacements, giving $-30$ J over the same trip.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 3]

#solution("3.1")[The circuit $D A B D$ gives $-48+54+0=6$ J. Starting elsewhere merely changes the order of addition. For $D B A D$ all directions reverse, giving $0-54+48=-6$ J. Reversal changes the sign.]

#solution("3.2")[The field $(R cos t,R sin t)$ is perpendicular to $(-R sin t,R cos t)$, so its circulation is zero. Its magnitude is $R$ all the way round, giving $integral_C norm(G) dif s=R(2 pi R)=2 pi R^2$. A radial field can be large while having zero tangential component.]

#solution("3.3")[On the bottom the contribution is zero. The right side at $x=2$ gives $integral_0^1 2 dif y=2$. The top gives $integral_2^1 (-1) dif x=1$. The left side at $x=1$ now contributes $integral_1^0 1 dif y=-1$. The total is 2, as for the original square.]

#solution("3.4")[Write $u=2-2t$. Along the diagonal $F=(u,u^2)$ and $r'=(-2,-2)$. The negative sign is in both components of the derivative. The integral becomes
$ integral_0^1 (-12+20t-8t^2) dif t=-12+10-8/3=-14/3. $]

#solution("3.5")[The outer sides give 0 along the bottom, 2 up the right, 2 along the top and 0 down the left. The sum is 4. If the right square alone is reversed, both copies of the internal edge go upwards. Their sum is $1+1=2$ and the internal edge no longer cancels.]

#solution("3.6")[There are three vertical joins per row and four horizontal joins between rows, giving $2 times 3+4=10$ pairs. The boundary has $4+2+4+2=12$ unit edges. Thus $2 times 10+12=32$. One reversed reading replaces 2 by $-2$, lowering the sum by 4 from 16 to 12.]

#solution("3.7")[The outward trip via $(0,1)$ gives $0+1=1$. The direct return gives $-1/2$, leaving $1/2$. Adding Example 3.7 gives 1. The two diagonal traversals cancel. The remaining circuit goes up the left edge, across the top, down the right and back along the bottom, clockwise.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 4]

#solution("4.1")[The three heights are 2, 1 and 2. The derivative $2t-2$ is negative before $t=1$ and positive afterwards. The walker loses one unit and regains one unit. The signed change is zero, while the uphill gain is one unit.]

#solution("4.2")[The recorded height is $4u^2+1$. Its derivative is $8u$, so the rate at $C$ is 8, twice the previous rate. The change from $B$ to $C$ is still $5-1=4$. The walker covers the same climb in half the time.]

#solution("4.3")[The values at $A,D,B$ are 7, 0 and 7. The two contributions are $-7$ and $+7$, giving zero. Adding 50 raises all three readings by the same amount, which cancels in each difference.]

#solution("4.4")[Take $U=20(z-3)$ and $f=-U=20(3-z)$. The energy increases from $-20$ J to 40 J, giving $Delta U=60$ J. The mathematical potential falls from 20 J to $-40$ J. Thus $Delta f=-60$ J, equal to the work of gravity.]

#solution("4.5")[Integration in $y$ gives $f=x^2 y+2y^2+h(x)$. Comparing $2x y+h'(x)$ with $2x y+3$ gives $h=3x+c$. At $(1,1)$ the sum is $1+2+3+c$, so choose $c=-6$.]

#solution("4.6")[Along the segment, $F=(4t^2+3,4t^2+4t)$ and $r'=(2,1)$. The dot product is $12t^2+4t+6$. Integration from 0 to 1 gives $4+2+6=12$. The route via $D$ in reverse contributes $-12$, so the circulation is zero.]

#solution("4.7")[The first two components still give $f=x y z+x^2+y^2+h(z)$. The last requires $h'(z)=3z^2+x$, impossible for a function of $z$ alone. Indeed $P_z=y$ while $R_x=y+1$. These would be equal mixed derivatives of a smooth potential.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 5]

#solution("5.1")[If the second forward integral is $J$, we have $5-J=-3$. Thus $J=8$. Going backwards around the loop exchanges the two routes and gives $8-5=3$. The forward integral on the second route is still 8.]

#solution("5.2")[On the first segment $y=2$, so the contribution is $2(x-1)$. On the second, the horizontal coordinate is $x$, giving $x(y-2)$. Their sum is $x y-2$. This sets the value at $(1,2)$ to zero. Differentiation removes the constant, leaving $(y,x)$.]

#solution("5.3")[The circle of radius 2 centred at the origin lies in the annulus. It surrounds the excluded central disc and cannot contract in the annulus. Nevertheless $F=(1,0)$ has the potential $f=x$ on this domain. A hole does not rule out a potential.]

#solution("5.4")[Both cross derivatives equal $2y$. The horizontal integral is $integral_0^x 2u dif u=x^2$. The vertical one is $integral_0^y (2x v+1) dif v=x y^2+y$. Thus $f=x^2+x y^2+y$. Ignoring the dependence of the second integral on $x$ would lose $y^2$ from $f_x$.]

#solution("5.5")[The vortex speeds are 1 and $1/2$. The rigid rotation speeds are 1 and 2. For the rotation $Q_x-P_y=1-(-1)=2$. Both fields have anticlockwise circular streamlines away from the origin. Their speeds and the behaviour at the centre distinguish them.]

#solution("5.6")[Use $(cos t,sin t)$ with angle running from 0 to $pi$ on the upper arc and from 0 to $-pi$ on the lower arc. The integrand with respect to the angle is 1. The integrals are $pi$ and $-pi$. Following the upper arc and reversing the lower gives one anticlockwise lap with circulation $2 pi$.]

#solution("5.7")[The derivative of the segment is $(0,1)$, selecting the second component. The integral is $integral_0^1 1/(1+t^2) dif t=pi/4$. The extra lap adds $2 pi$, giving $9 pi/4$. That lap leaves the right half-plane, so the local angle potential cannot be used for the entire trip.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 6]

#solution("6.1")[Face west at the top of the outer circle and east at the top of the inner circle. In each case the annulus lies to your left. Starting on the positive horizontal axis, use $(3 cos t,3 sin t)$ outside and $(cos t,-sin t)$ inside for $0 <= t <= 2 pi$.]

#solution("6.2")[The curl is $-1-3=-4$. Multiplying by the area gives $-4 dot 8=-32$ anticlockwise and hence $32$ clockwise. The positive orientation specifies a direction of travel. The field can oppose that direction on average.]

#solution("6.3")[Along the upper arc $y=x^2$ and $x$ decreases from 1 to 0. Hence $integral_1^0 x^4 dif x=-1/5$. The bottom has $P=0$ and the vertical side has $dif x=0$. Integrating $-2y$ from 0 to $x^2$ gives $-x^4$, whose integral from 0 to 1 is indeed $-1/5$.]

#solution("6.4")[Vertical slices give
$ integral_0^1 integral_0^x (2x-1) dif y dif x=2/3-1/2=1/6. $
Horizontal slices give
$ integral_0^1 integral_y^1 (2x-1) dif x dif y=integral_0^1 (y-y^2) dif y=1/6. $
The area increases from $1/3$ to $1/2$. The added strip has width in the vertical direction $x-x^2$, symmetric about $x=1/2$. At reflected positions the curl has opposite signs, so the added contributions cancel.]

#solution("6.5")[On the left, integrate $2x$ over height 2 to get $integral_0^1 4x dif x=2$. On the right the height is 1, giving $integral_1^3 2x dif x=8$. On the shared edge $x^2=1$. The left piece goes up from $y=0$ to 1, contributing 1. The right piece goes down, contributing $-1$.]

#solution("6.6")[Reverse the first team's inner reading to obtain $25-7=18$. The second team has already followed the positive inner direction. Add its signed reading directly to get $25+(-7)=18$.]

#solution("6.7")[Remove a disc of radius $1/2$ centred at the origin. The curl vanishes on the remaining region, so the outer circulation plus the clockwise inner circulation $-2 pi$ is zero. The rectangle therefore gives $2 pi$. The second rectangle avoids the origin throughout. Green's theorem applies directly and gives zero.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 7]

#solution("7.1")[The displacement is $(4,3)$ so the outward normal multiplied by length is $(3,-4)$. The first field is tangent and gives $4 dot 3-3 dot 4=0$. The second gives $0-2 dot 4=-8$. The upward flow enters the region.]

#solution("7.2")[The field is tangent in the direction of travel. With $x=2 cos t$ and $y=2 sin t$, circulation has integrand $-y x'+x y'=4$. Flux has integrand $-y y'-x x'=0$ because $x^2+y^2$ is constant. One lap gives circulation $8 pi$ and zero flux.]

#solution("7.3")[The right edge contributes $b^2$ and the top contributes $-b$. The equation $b(b-1)=0$ has just one positive solution, $b=1$. One unit leaves through the right edge and one enters through the top.]

#solution("7.4")[At radius 3 the field points out of the water with speed 3, giving $3 dot 6 pi=18 pi$. At radius 1 it points into the water with speed 1, giving $-2 pi$. The divergence is 2 and the area is $9 pi-pi=8 pi$, confirming the total $16 pi$.]

#solution("7.5")[The bottom has $dif y=0$. On the returning arc $dif y=(2-2x) dif x$, giving
$ integral_2^0 x(2-2x) dif x=0-(4-16/3)=4/3. $
The parameter $x$ decreases throughout. The factor $2-2x$ in $dif y$ automatically accounts for the change in vertical direction.]

#solution("7.6")[Since $y'=2 cos t$, the integrand is $10 cos t+6 cos^2 t$. The first term integrates to zero over a full period. The mean of $cos^2 t$ is $1/2$, so the area is $6 pi$. Reversing the trip gives $-6 pi$.]

#solution("7.7")[Omitting the last term gives $(-4+11+9)/2=8$. Reversing the complete route negates each edge contribution, giving $-7$. Taking absolute values separately gives $(4+11+9+2)/2=13$, destroying the cancellation needed to obtain the area 7.]
