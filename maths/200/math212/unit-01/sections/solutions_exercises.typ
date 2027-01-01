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
