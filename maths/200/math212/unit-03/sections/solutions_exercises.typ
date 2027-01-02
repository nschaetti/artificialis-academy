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
