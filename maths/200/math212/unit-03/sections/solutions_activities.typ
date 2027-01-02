#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to activities]
#h2(numbered:false,outlined:false)[Section 1]

#solution("1.1")[Since $cos pi=-1$ and $sin pi=0$, the images are $(-2,0,1)$ and $(-2,0,3)$. Both are on the vertical line given by $u=pi$. Holding height fixed instead would give a circle and could never connect the two points.]

#solution("1.2")[Use $r(u,v)=(u,v,u^2+v^2)$ on $u^2+v^2<=4$. Setting $v=1$ gives $u^2<=3$, hence $-sqrt(3)<=u<=sqrt(3)$. The curve is a piece of the parabola $z=x^2+1$ in the plane $y=1$, with its lowest point at $(0,1,1)$.]

#solution("1.3")[The seam is the line $(-2,0,v)$ for $0<=v<=3$. The first point has addresses $(-pi,1)$ and $(pi,1)$. The second has only $(-pi/2,1)$. Omit either endpoint, retaining the other to keep the seam.]

#solution("1.4")[For one turn require $0<=3u<2 pi$, giving $0<=u<2 pi/3$. Stopping at $pi/3$ gives angles from 0 to $pi$ and misses the part with $y<0$. On $0<=u<2 pi$ the angle sweeps three full turns. Every point has three addresses.]

#solution("1.5")[The height is $2 cos(2 pi/3)=-1$ and the radius is $2 sin(2 pi/3)=sqrt(3)$. Longitude $pi$ puts the station on the negative $x$ side. The two parallels are reflections of one another in the equatorial plane.]

#solution("1.6")[The velocity is
$ r_v=(R cos v cos u,R cos v sin u,-R sin v). $
Its squared length is $R^2(cos^2 v+sin^2 v)=R^2$. At the north pole the two departures have velocities $(R,0,0)$ and $(0,R,0)$. Each follows a different meridian from the same point.]

#solution("1.7")[Take $s(p,q)=(p,q,-sqrt(4-p^2-q^2))$ on $p^2+q^2<=3$. The centre of the domain gives $(0,0,-2)$. The height derivatives are $p/sqrt(4-p^2-q^2)$ and $q/sqrt(4-p^2-q^2)$, both zero there. The velocities are $(1,0,0)$ and $(0,1,0)$. A positive root would put the whole cap above the equator.]
