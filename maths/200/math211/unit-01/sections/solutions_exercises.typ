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
