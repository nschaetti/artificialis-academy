#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to exercises]
#h2(numbered:false,outlined:false)[Section 1]
#solution("1.1")[The incoming displacement is $(3,2)$ and the outgoing one is $(-1,3)$. The determinant is $9+2=11$, so the robot turns left. The area is $11/2$. Using $C-A$ gives the same result since it adds the first column to the second. The replacement makes both displacements $(3,2)$. The robot continues straight and the area is zero.]

#solution("1.2")[Expansion along the first row gives $1(1 dot 1-0 dot 2)+2(2 dot 2-1 dot 0)=9$. Swapping two columns gives $-9$. Adding a multiple of the first to the third gives $9+3D(u,v,u)=9$ since the repeated columns contribute zero.]

#solution("1.3")[The proposed vector has dot product $4+4=8$ with $u$. The middle entry should be $0 dot 0-1 dot 2=-2$. The corrected vector $(4,-2,1)$ gives dot products $4-4=0$ and $-2+2=0$ with the edges. Its dot product with $w$ is $8+1=9$.]

#solution("1.4")[The edges $(3,0,0)$ and $(0,4,3)$ give $(0,-9,12)$. Halving gives $(0,-9/2,6)$ square metres. Its length is $15/2$ square metres. The listed order gives $(0,-3/5,4/5)$. The opposite choice $(0,3/5,-4/5)$ points towards positive $y$.]

#solution("1.5")[The edges $(2,1,1)$ and $(6,3,3)$ are proportional. The cross product vanishes and normalisation would divide by zero. Every ordering gives three collinear points. The mesh needs a nondegenerate face.]

#solution("1.6")[The edges $(-2,3,0)$ and $(-2,0,6)$ give $(18,12,6)$. Its dot product with $-A$ is $-36$, so it points out. Normalise to get $(3,2,1)/sqrt(14)$. The face has $3x+2y+z=6$ and the origin gives 0. The gradient $(3,2,1)$ points towards increasing values, away from the interior.]

#solution("1.7")[Both lists close with $C$ to $A$. Replace the second by $(A,C,D)$. It traverses the diagonal from $A$ to $C$, so the shared edge is now followed in opposite directions. Both walks appear anticlockwise from above.]

#solution("1.8")[The new edges are $v-u$ and $-u$. Distributing the cross product, which follows from its component formula, gives $(v-u) times (-u)=-v times u+u times u=u times v$. A common translation cancels in each difference, for example $(B+t)-(A+t)=B-A$.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 2]

#solution("2.1")[From $t=(3-x)/2$ we get $y=7-2x$ with $-1 <= x <= 3$. The plotter moves from $(3,1)$ to $(-1,9)$. At $x=2$ the parameter is $1/2$, which gives $y=3$, so the point is visited.]

#solution("2.2")[Both trace the unit circle anticlockwise. The angles increase by $2 pi$ and $4 pi$, respectively. The derivatives $(-sin t,cos t)$ and $(-2 sin 2t,2 cos 2t)$ have lengths 1 and 2. The top occurs at angle $pi/2$ modulo $2 pi$. The first reaches it at $pi/2$, the second at $pi/4$ and $5 pi/4$.]

#solution("2.3")[Use $(3 cos t,-3 sin t,5-t/pi)$ on $[0,6 pi]$. The negative sine starts the motion towards negative $y$. Each increase of $2 pi$ lowers the height by 2, giving the endpoint $(3,0,-1)$.]

#solution("2.4")[The derivative is $(2t,2,-1)$, so at 1 the velocity is $(2,2,-1)$ m/s and the speed is 3 m/s. The tangent line is $(1,2,3)+s(2,2,-1)$. Taking $s=0.1$ gives $(1.2,2.2,2.9)$. The exact position is $(1.21,2.2,2.9)$. Only the quadratic coordinate contributes an error, of 0.01 m.]

#solution("2.5")[The derivative $(cos t,2 cos 2t)$ gives $(1,2)$ and $(-1,2)$ at the two visits. The first component vanishes only at $pi/2$ and $3 pi/2$, where the second is $-2$. Thus the curve is regular. The two tangent lines at the crossing have slopes 2 and $-2$.]

#solution("2.6")[Put $u=t^3$. This covers $[-1,1]$ and gives $(u,u^2)$. The first derivative vector $(3t^2,6t^5)$ vanishes at zero. The second parametrisation has derivative $(1,2t)$, always nonzero. At the origin it gives direction $(1,0)$, so the tangent line is $y=0$.]

#solution("2.7")[Both cover $[0,4 pi]$. The first clock increases with derivative $8 pi s$, zero at the start, so it fails regularity there. The second is regular and runs backwards with derivative $-4 pi$. At halfway both speeds are $4 pi sqrt(4+9/(4 pi^2))$, although the angles are $pi$ and $2 pi$.]

#solution("2.8")[The endpoints are fixed at 0 and $4 pi$. The derivative $4 pi+2 pi k cos(2 pi s)$ has minimum $4 pi-2 pi abs(k)$. This is positive exactly for $-2 < k < 2$. At $k=2$ the robot stops momentarily at $s=1/2$. At $k=-2$ the derivative vanishes at both endpoints. Both limiting clocks still increase, but fail regularity.]
