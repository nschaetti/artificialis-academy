#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to exercises]
#h2(numbered:false,outlined:false)[Section 1]

#solution("1.1")[Take $r(u,v)=(v,3 cos u,3 sin u)$ for $0<=u<2 pi$ and $-1<=v<=5$. The last two coordinates trace a circle in the $y z$-plane at each axial position. The requested address is $(3 pi/2,2)$.]

#solution("1.2")[Use $u>=0$, $v>=0$ and $2u+3v<=6$. The edge $u=0$ joins $(0,0,6)$ to $(0,2,0)$. The edge $v=0$ joins $(0,0,6)$ to $(3,0,0)$. The sloping edge joins $(3,0,0)$ to $(0,2,0)$ in the plane $z=0$.]

#solution("1.3")[The angle increases by $4 pi$, giving two turns. Since $z=3t$ increases strictly, no point is visited twice. At any chosen height only one point is reached, so this helix does not cover the wall.]

#solution("1.4")[The angles are $pi/2$ and $5 pi/2$ for the first point, $3 pi/2$ for the second, and 0 and $2 pi$ for the third. Each has $v=1/2$. The extra half-turn covers the half with $y>=0$, including both bounding vertical lines.]

#solution("1.5")[The height condition gives $-1/2<=cos v<=1/2$. Cosine decreases on $[0,pi]$, so $pi/3<=v<=2 pi/3$. Here $sin v>0$ and $y>=0$ requires $0<=u<=pi$ in the usual longitude range. Neither pole occurs.]

#solution("1.6")[The parallel has radius $6 sin(pi/6)=3$. Its shorter arc has length $3(pi/3)=pi$. Bisecting the triangle formed with the centre of the parallel gives chord length $2 dot 3 sin(pi/6)=3$.]

#solution("1.7")[Set $r(u,v)=(sqrt(9-u^2-v^2),u,v)$. Requiring the root to be at least 2 gives $u^2+v^2<=5$. At $(u,v)=(0,0)$ both derivatives of the root vanish. The velocities are $(0,1,0)$ and $(0,0,1)$.]

#solution("1.8")[We have $x^2+y^2=v^2=z<=1$. Every radius up to 1 is attained with $v>=0$. The stated point has addresses $(0,1/2)$ and $(pi,-1/2)$. At the origin $v=0$ and every allowed angle works. The graph $(p,q,p^2+q^2)$ on $p^2+q^2<=1$ gives each point exactly once.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 2]

#solution("2.1")[The cross product $(1,2,0) times (1,-1,3)=(6,-3,-3)$ gives rank 2 everywhere. The point is $(3,0,6)$. The velocity is $2(1,2,0)-(1,-1,3)=(1,5,-3)$. The dot product is $6-15+9=0$.]

#solution("2.2")[The columns $(2u,0,v)$ and $(0,2v,u)$ have cross product $(-2v^2,-2u^2,4u v)$. It vanishes only at the origin, where both columns vanish and the rank is 0. Everywhere else the rank is 2, including both addresses of $(1,4,2)$.]

#solution("2.3")[The slopes are $2x-y=1$ and $-x+4y=3$ at the point. Thus $z=2+(x-1)+3(y-1)$ and the upward unit normal is $(-1,-3,1)/sqrt(11)$. The estimated height is $2+0.02-0.03=1.99$.]

#solution("2.4")[The derivatives are $(cos v,sin v,0)$ and $(-u sin v,u cos v,1)$. Their cross product $(sin v,-cos v,u)$ has length $sqrt(1+u^2)$, even on the axis where it equals 1. At $(0,0,pi/2)$ the normal is $(1,0,0)$, giving $x=0$.]

#solution("2.5")[The graph slopes are $-x/z$ and $-y/z$, giving normal $(1/2,1,1)$. Dividing by $3/2$ gives $(1,2,2)/3$, the radius vector divided by 3. At the equator $z=0$ makes the slope formulas undefined. The sphere still has outward normal $(1,0,0)$ at the stated point.]

#solution("2.6")[The first cross product is $(-1,-2,1)$. The second is $(1,1,3) times (1,-1,-1)=(2,4,-2)$. The negative factor reverses orientation. Both give the plane $z=x+2y$.]

#solution("2.7")[The end normals are $(-1,0,0)$ at $x=-1$ and $(1,0,0)$ at $x=5$. The wall normal $(0,y/3,z/3)$ gives $(0,0,-1)$ at the test point. A step down increases the distance from the axis.]

#solution("2.8")[Write $X=(x,y,z)$. Use $X/3$ on the outer sphere and $-X$ on the inner sphere. At $(0,0,1)$ the plane is $z=1$. A short upward step enters the material, whereas a downward step enters the cavity.]
