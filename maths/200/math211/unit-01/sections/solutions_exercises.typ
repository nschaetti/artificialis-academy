#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to exercises]
#h2(numbered:false)[Section 1]
#solution("1.1")[The difference is $(-6,8)$ km and its length is $sqrt(36+64)=10$ km. Dividing by 10 gives $(-3/5,4/5)$. Subtracting $(1,3)$ from each original position gives $(3,-5)$ and $(-3,3)$. Their difference is unchanged.]

#solution("1.2")[In metres the squared distances are $600^2+100^2=370000$ and $200^2+500^2=290000$. Station B is nearer. The raw sums are $10000.36$ and $250000.04$, which misleadingly favour A because a kilometre east has been counted like a metre north.]

#solution("1.3")[The difference is $(4,4,7)$. The straight path has length $sqrt(16+16+49)=9$ metres. The other route has length $4sqrt(2)+7$, about 12.66 metres. These are the hypotenuse and the sum of the two legs of a right triangle.]

#solution("1.4")[The test is $(x+1)^2+(y-2)^2<9$. At $y=4$ we require $(x+1)^2<5$, so $-1-sqrt(5)<x<-1+sqrt(5)$. At $y=5$ we would need $(x+1)^2<0$. The tangent point belongs only to the boundary.]

#solution("1.5")[The drone is 5 units from the origin, leaving a margin of 3. Any step shorter than 3 ends at distance less than $5+3=8$ by the triangle inequality. A step of exactly 3 along $(3/5,4/5)$ reaches the boundary. Every open ball of radius greater than 3 around the drone contains that boundary point.]

#solution("1.6")[The product is $2+2-4=0$. Each vector has norm 3. They form perpendicular legs from the origin, so the distance between their tips is $sqrt(9+9)=3sqrt(2)$. Check directly with $u-v=(-1,1,-4)$.]

#solution("1.7")[The sum of four squared errors is at most $4(0.1)^2$, so the norm is at most $0.2$. In general $norm(h)^2<=n epsilon^2$, giving $norm(h)<=sqrt(n) epsilon$. Equality holds when every component has magnitude $epsilon$, whatever the signs.]

#solution("1.8")[Write the change as $a dot h$ with $a=(2,-1,2)$. Since $norm(a)=3$, Cauchy–Schwarz gives $a dot h<=3(0.1)=0.3$. Choose $h=a/30$ to attain this bound. For zero change take $(0.02,0.04,0)$, which has squared length $0.002<0.01$ and product $0.04-0.04=0$.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 2]
#solution("2.1")[Let $D subset.eq RR^3$ be the region surveyed. Pressure $P:D -> RR$ is in hPa. Wind $W:D -> RR^3$ has three components in m/s. Speed $p arrow.r.bar norm(W(p))$ maps $D$ into $[0,infinity)$ in m/s. The combined record maps $D$ into $RR^4$ with pressure first and the three velocity components next. Keep the different units attached to their channels.]

#solution("2.2")[For $f$, shade $y>=x^2$ including the parabola. For $g$, shade $y>x^2$ excluding the parabola because division by zero is undefined. The point $(1,1)$ gives $f=0$ and no value of $g$.]

#solution("2.3")[Require $x+y>=0$ and $x-y>0$, or $-x<=y<x$. We have $F(2,1)=(sqrt(3),0)$ since $ln 1=0$. At $(1,1)$ the first component exists but the second would require $ln 0$. A partial reading does not define the pair.]

#solution("2.4")[The smallest possible difference is $0-1=-1$ and the largest is $1-0=1$. For $0<=t<=1$ choose $(t,0)$. For $-1<=t<0$ choose $(0,-t)$. Both give $t$. Achieving 1 requires $x=1$ and $y=0$ simultaneously.]

#solution("2.5")[Write the output as $(a,b,c)$. Then $c=(s+t)(s-t)=a b$. Conversely choose $s=(a+b)/2$ and $t=(a-b)/2$. This gives every triple $(a,b,a b)$. The first proposed triple comes from $(2,1)$ and the second is impossible.]

#solution("2.6")[The speed is $sqrt(x^2+y^2)$, so the circle $x^2+y^2=4$ gives speed 2. The equations $-y=0$ and $x=2$ leave a single point $(2,0)$. Specifying the full velocity fixes both components.]

#solution("2.7")[The last channel requires $0<=x+y<=1$, leaving the closed triangle with vertices $(0,0),(1,0),(0,1)$. The outputs are precisely the nonnegative triples with sum 1. For any such triple $(r,g,b)$ choose $(r,g)$ and get $1-r-g=b$. The point $(1/3,1/3)$ gives three equal channels.]

#solution("2.8")[Substitute to obtain $4t^2+4(1-t)^2=8(t-1/2)^2+2$. The minimum 2 occurs at $t=1/2$. The greatest distance from $1/2$ on this interval is $1/2$, so the maximum 4 occurs at both endpoints. In general $t$ and $1-t$ give the same reading.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 3]
#solution("3.1")[(a) Each input gives exactly one real value. (b) If $x+y<0$ there is no real height. If $x+y=0$ only zero works. If $x+y>0$ there are two heights $plus.minus sqrt(x+y)$. (c) Every real number has exactly one real cube root, so $z=root(3,x-y)$ is defined on the whole plane.]

#solution("3.2")[The profiles are $4-x^2$, $2-x^2$ and $4-2y^2$. All open downwards. The first and third reach 4 at the origin. Since $x^2+2y^2>=0$, the height cannot exceed 4. Equality requires both coordinates to vanish. The highest graph point is $(0,0,4)$.]

#solution("3.3")[The zero level is the origin. Levels 1 and 4 are first-quadrant quarter circles of radii 1 and 2, including their endpoints. The horizontal trace is $ { (x,y,4) : x^2+y^2=4, x>=0, y>=0 } $.]

#solution("3.4")[The positive level $y=1/x$ lies in quadrants I and III, where the factors have the same sign. The negative level $y=-1/x$ lies in II and IV. At zero either factor can vanish, giving the coordinate axes. The saddle in the text has the diagonals as its zero level.]

#solution("3.5")[For levels 18, 20 and 22 draw the parallel lines $y=2x+2$, $y=2x$ and $y=2x-2$. Going east gives $2x=2$, a distance of 1 km. Going south gives $-y=2$, a distance of 2 km. Any step proportional to $(1,2)$ preserves $2x-y$.]

#solution("3.6")[The gaps are both 1 km. The rises are 300 m and 500 m, giving 300 and 500 metres per kilometre. With $x,y$ measured from the common centre in kilometres, $100(x^2+y^2)$ gives heights in metres and matches all three labels.]

#solution("3.7")[Take $f(x,y)=2(((x+2)/3)^2+(y-1)^2)$. At height $c$ the semiaxes are $3sqrt(c/2)$ and $sqrt(c/2)$. Level 8 gives 6 and 2 as required. Level 18 gives 9 and 3, with the same centre and directions.]

#solution("3.8")[The maximum is zero throughout $x^2+y^2<=1$. For $c>0$ the level is a circle of radius $sqrt(1+c)$. Along $y=0$ draw a flat segment of height zero for $abs(x)<=1$ and the two outer pieces of $z=x^2-1$ elsewhere. The circle alone omits every interior point of the flat disc.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 4]
#solution("4.1")[Take $delta=min(0.2,sqrt(epsilon/5))$. Then $0<r<delta$ keeps the estimate valid and gives $5r^2<epsilon$. The two radii are $0.1$ and $0.2$ respectively. For the second tolerance, a larger radius would need more information about the model.]

#solution("4.2")[The values on $(t,0)$ and $(0,t)$ are 2 and 3 for $t!=0$. The path limits disagree. The value at the origin is irrelevant, so assigning $2.5$ cannot produce a limit.]

#solution("4.3")[Both axes give zero. Along $y=2x$ the ratio is $4x^4/(17x^4)=4/17$ for $x!=0$. This rules out a common limit. Both $y=x$ and $y=-x$ give $x^4/(2x^4)=1/2$.]

#solution("4.4")[For fixed $m$, substituting $(t,m t)$ gives $m^2 t/(1+m^4 t^2)$, which tends to zero. The vertical line also gives zero. Balancing $x^2$ and $y^4$ suggests $x=y^2$. At $(t^2,t)$ the quotient is $t^4/(2t^4)=1/2$. There is no limit.]

#solution("4.5")[Since $(x^2+y^2)^2=x^4+2x^2 y^2+y^4$, the numerator is at most $r^4$. The quotient lies between zero and $r^2$ for $r>0$. Taking $delta=sqrt(epsilon)$ ensures an error strictly below $epsilon$.]

#solution("4.6")[Write $u=x-1$ and $v=y+2$. Then the expression is $u v/(u^2+v^2)$. The path $(1+t,-2)$ gives zero and $(1+t,-2+t)$ gives $1/2$ for $t!=0$. Both approach $(1,-2)$, so the limit fails.]

#solution("4.7")[On the narrow region $0<=y/x<=x<=sqrt(x^2+y^2)$. Hence the limit is zero. In the larger region $(t,0)$ and $(t,t)$ with $t>0$ are both allowed. They yield 0 and 1 respectively, so the limit no longer exists.]

#solution("4.8")[Only the sine term has a factor of $r$. Its magnitude is at most $r$. Along $theta=0$ the remaining term is 1 and along $theta=pi/2$ it is $-1$. The expression therefore has no limit. For $r(sin(1/r)+cos(2theta))$ the magnitude is at most $2r$ and $delta=epsilon/2$ proves a zero limit.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 5]
#solution("5.1")[The limit is 12, so choose $b=12$. Then the error is $2r^2$ for $r=sqrt(x^2+y^2)$. Setting $delta=sqrt(epsilon/2)$ gives $2r^2<epsilon$ whenever $r<delta$.]

#solution("5.2")[Put $s=x^2+y^2$. The one-variable limit of $(sin s)/s$ at zero is 1, with angles in radians. If the one-variable tolerance requires $0<s<eta$, use $0<norm((x,y))<sqrt(eta)$. This works in every direction. Set $f(0,0)=1$.]

#solution("5.3")[The square root requires $x^2+y^2<=1$. Here $2+x>=1$, so the logarithm exists. It vanishes at $x=-1$, which on the disc means only $(-1,0)$. Remove that point. The quotient is continuous on the remaining domain, including $(0,0)$ and $(0,1)$. At $(0,1)$ the numerator is zero and the denominator is $ln 2$.]

#solution("5.4")[The first component tends to zero. The second gives zero at $(t,0)$ and $1/2$ at $(t,t)$ for $t!=0$. It has no limit at the origin. Any continuous vector extension would give a continuous second component, so no pair works.]

#solution("5.5")[The display reads $sqrt((2x-y)^2+(x+y)^2)$. The inner polynomial is nonnegative everywhere and the square root is continuous on its range. For zero output both squares must vanish. Thus $y=2x$ and $y=-x$, giving only $(0,0)$.]

#solution("5.6")[(a) The rectangle is nonempty, closed and bounded, so both extrema are guaranteed. (b) The right edge is missing. The continuous function $f(x,y)=x$ approaches 1 but never reaches it. (c) The line is closed and unbounded. The same function grows without bound.]

#solution("5.7")[By Cauchy–Schwarz, $abs(3x+4y)<=5sqrt(x^2+y^2)<=5$. The points $(3/5,4/5)$ and $(-3/5,-4/5)$ attain 5 and $-5$. On the open disc the bound is strict. Multiplying both points by $1-1/n$ approaches the two extreme values without reaching them. Neither is attained.]

#solution("5.8")[The range is $[0,1)$ because $(sqrt(t),0)$ gives every $0<=t<1$ and the rim contributes only zero. The minimum is zero at the centre and on the rim. There is no maximum. At any rim point $p$, the interior sequence $(1-1/n)p$ gives values approaching 1, while $f(p)=0$. Continuity fails on the boundary.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 6]
#solution("6.1")[The starting value is $-7$. At $(2+h,-1)$ the change is $-4h-h^2$. Dividing by $h$ gives $-4-h$, which tends to $-4$. At $(2,-1+h)$ the change is $7h$, giving a rate of 7. In general $f_x=2x y$ and $f_y=x^2+3$, confirming both answers.]

#solution("6.2")[Keeping $y=2$ gives $(1+h,2,-1+4h)$. Keeping $x=1$ gives $(1,2+h,-1-3h)$. Both pass through $(1,2,-1)$ at $h=0$. Their direction vectors are $(1,0,4)$ and $(0,1,-3)$.]

#solution("6.3")[The logarithm requires $x+2y>0$. By the chain rule $F_x=y e^(x y)+1/(x+2y)$ and $F_y=x e^(x y)+2/(x+2y)$. Substitution gives 1 and 3 respectively.]

#solution("6.4")[At fixed height $V_r=2pi r h=60pi$ square centimetres. The estimate is $6pi$ cubic centimetres. Direct calculation gives $10pi(3.1^2-3^2)=6.1pi$ cubic centimetres. The missing term $pi h (0.1)^2=0.1pi$ is positive, so the tangent underestimates the increase.]

#solution("6.5")[The residual is $2 times 3+1-8=-1$. Thus $E_a=2x(a x+b-t)=-6$ and $E_b=2(a x+b-t)=-2$. Increase $b$ slightly at fixed $a$. For instance $b=1.1$ gives squared error $0.81$ instead of 1.]

#solution("6.6")[The centred estimate is $(999-1003)/4=-1$ hPa/km. The middle reading gives $c=1000$. The other two give $4a-2b=3$ and $4a+2b=-1$. Addition gives $a=1/4$ and subtraction gives $b=-1$. Hence $P'(x)=x/2-1$, agreeing at zero. The even quadratic terms cancel in the centred difference.]

#solution("6.7")[Symmetry gives $f(h,0)-f(-h,0)=0$. The defining quotient instead compares to the centre and equals $abs(h)/h$. Its two one-sided limits are 1 and $-1$. The centred difference hides the corner by averaging slopes of opposite signs.]

#solution("6.8")[Both axis profiles are identically zero, so both partial derivatives equal zero. For $y=m x$ with fixed $m!=0$, the output is $m x/(x^2+m^2)$ away from zero and tends to zero. The horizontal and vertical axes are already covered. Each line restriction is continuous at zero. On $y=x^2$ the output is $1/2$ for $x!=0$. The full function is discontinuous at the origin.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 7]
#solution("7.1")[The displacement $(-3,4)$ has length 5. The direction is $(-3/5,4/5)$ and the position after two units is $(4/5,3/5)$. The rate per unit distance is $(2,-1) dot (-3/5,4/5)=-2$. Substitution in the given path yields $5-10t$, giving $-10$ per unit parameter because the speed is 5.]

#solution("7.2")[Expand $(2+3s/5)(3-4s/5)=6+s/5-12s^2/25$. Subtract 6 and divide by $s$ to get $1/5-12s/25$, with limit $1/5$. The gradient $(3,2)$ gives $(9-8)/5=1/5$.]

#solution("7.3")[The gradient $(2x-2y,-2x)$ becomes $(2,-4)$. Its norm is $2sqrt(5)$, the steepest rate. Divide by this norm to get $(1,-2)/sqrt(5)$. The two zero-rate unit directions are $plus.minus (2,1)/sqrt(5)$.]

#solution("7.4")[Let $Y$ denote the second coordinate in kilometres. Since $y=1000Y$, the height is $100+30x+40Y$. The gradient now has comparable components. Its norm is 50 m/km and the unit direction is $(3/5,4/5)$ in the common kilometre scale.]

#solution("7.5")[The gradient $(4,8)$ is orthogonal to $u=(-2,1)/sqrt(5)$. Substitution gives $(2-2s/sqrt(5))^2+4(1+s/sqrt(5))^2=8+8s^2/5$. Subtract the starting value 8 to get $8s^2/5$. The opposite tangent gives the same result.]

#solution("7.6")[The gradients are $(2x,2y)$, $(-2x,-2y)$ and $(2x,-2y)$. All vanish at the origin. Every directional derivative there is zero. The signs of the functions show a strict minimum, a strict maximum and a saddle respectively. First-order rates alone cannot distinguish them.]

#solution("7.7")[The residual is $-1$ and the gradient is $(-6,-2)$. The unit descent direction is $(3,1)/sqrt(10)$. Along that ray the residual is $-1+sqrt(10)s$, so the loss vanishes at $s=1/sqrt(10)$. Doubling the step gives residual 1 and loss 1, back to the starting loss.]

#solution("7.8")[The actual change is $t/2$, while the vector of partial derivatives predicts $t$. The absolute error is $t/2$. Dividing by $sqrt(2)t$ gives $1/(2sqrt(2))$ for every $t>0$. This fixed positive ratio rules out differentiability.]
