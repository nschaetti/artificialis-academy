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

#pagebreak()
#h2(numbered:false,outlined:false)[Section 3]

#solution("3.1")[The change $(0,6)-(6,0)=(-6,6)$ over 3 seconds gives $(-2,2)$ m/s² with magnitude $2 sqrt(2)$ m/s². Zero acceleration throughout would imply constant velocity, contradicting the readings.]

#solution("3.2")[The velocity is $(8,12-10t)$ and the acceleration is $(0,-10)$. The height is maximal at $t=1.2$ s since the vertical velocity vanishes and the vertical acceleration is negative. There $v=(8,0)$, so $a_T=0$. The acceleration is entirely normal. The speed has zero instantaneous rate of change.]

#solution("3.3")[Two differentiations give $a=(2,0)$, so the required resultant is $(8,0)$ N. The other force is $(8,0)-(10,-3)=(-2,3)$ N. Adding the horizontal forces gives $(8,0)$ N. Dividing by 4 kg recovers the acceleration.]

#solution("3.4")[One turn takes 10 seconds, so $omega=2 pi/10=pi/5$ rad/s and $u=5 omega=pi$ m/s. The inward force has magnitude $2 pi^2/5$ N. Halving the period doubles the speed and quadruples the force to $8 pi^2/5$ N.]

#solution("3.5")[The speed is 3, so $T=(2,-1,2)/3$. Projection gives $a_T=(2-2+6)/3=2$. Subtracting $2T$ gives $a_"perp"=(-1,8,5)/3$, whose length is $sqrt(90)/3=sqrt(10)$. Check $2^2+10=14=norm(a)^2$.]

#solution("3.6")[At 1, $theta'=2$ and $theta''=-1$. The force is $2 dot 3(-4e_r-e_theta)=-24e_r-6e_theta$ N. At 3 the angular velocity vanishes. The position still fixes $e_theta$ and the acceleration is $-3e_theta$ m/s². The velocity is zero, so $T$ is undefined.]

#solution("3.7")[The velocity is $(-6 sin(2t),6 cos(2t),4)$, giving speed $sqrt(52)$ m/s. The force is $(-24 cos(2t),-24 sin(2t),0)$ N. Only the horizontal speed 6 m/s enters the circular formula. The vertical velocity is constant and adds no acceleration.]

#solution("3.8")[For helix $r$ and clock $phi$, the acceleration is $r''(phi)(phi')^2+r'(phi) phi''$. The first term is normal since $r''$ is radial and perpendicular to $r'$. Both rates are $4 pi$, so both normal magnitudes are $2(4 pi)^2=32 pi^2$ m/min². At angles $2 pi$ and $3 pi/2$ the inward directions are $(-1,0,0)$ and $(0,1,0)$, perpendicular. Divide $4 pi L$ by $60^2$ to obtain about $0.00718$ m/s².]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 4]

#solution("4.1")[The two chords each measure 5, giving 10 against an endpoint distance of 6. The new point replaces the first 5 by $sqrt(5)+sqrt(8)$. The increase is $sqrt(5)+sqrt(8)-5 approx 0.0645$. Different paths between samples give the same readings, so the exact length is undetermined.]

#solution("4.2")[Each angle is $pi/n$, so the sum is $6n sin(pi/(2n))$. Write this as $3 pi sin(x)/x$ with $x=pi/(2n)$. Its limit is $3 pi$. The curve $(3 cos t,3 sin t)$ on $[0,pi]$ has speed 3 and length $3 pi$.]

#solution("4.3")[The derivative is $(2,2t,t^2)$. Its squared length is $4+4t^2+t^4=(2+t^2)^2$, so the speed is $2+t^2$. Integrating from 0 to 2 gives $4+8/3=20/3$.]

#solution("4.4")[For $(x,2x^(3/2)/3)$ the derivative is $(1,sqrt(x))$. The length is $integral_0^3 sqrt(1+x) dif x=2(4^(3/2)-1)/3=14/3$. The endpoint distance is $sqrt(9+(2 sqrt(3))^2)=sqrt(21)$, slightly smaller.]

#solution("4.5")[Use $r(t)=(cos t,sin t,t/pi)$ on $[0,8 pi]$. Return along $q(t)=r(8 pi-t)$. Since $q'(t)=-r'(8 pi-t)$, both speeds equal $sqrt(1+1/pi^2)$. Both lengths are $8 pi sqrt(1+1/pi^2)=sqrt((8 pi)^2+8^2)$ m. The unrolled rectangle has width $8 pi$ m and height 8 m.]

#solution("4.6")[The trace is the same unit circle. The speed is 1, so the length is $4 pi$ and the displacement is $(0,0)$. A monotone clock covering one lap preserves its length $2 pi$ and therefore cannot produce the two laps.]

#solution("4.7")[Speed is $sqrt(36+16)=sqrt(52)$. Write $s=t sqrt(52)$. Then $q(s)=(3 cos(s/sqrt(13)),3 sin(s/sqrt(13)),2s/sqrt(13))$ for $0 <= s <= pi sqrt(52)$. The squared derivative length is $9/13+4/13=1$ by the sine and cosine identity.]

#solution("4.8")[Velocity is $(1,2t)$. Its change from the start of any interval of width $1/n$ has length at most $2/n$. The bound is $2(2/n)(1)=4/n$, so $n=400$ suffices. This upper bound may overestimate the error. It gives no proof that fewer intervals fail.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 5]

#solution("5.1")[Draw three rightward unit arrows on the top row and three leftward unit arrows on the bottom row. The entire line $y=0$ is stationary. Since $y'=0$, the particle keeps $y=-1$, hence $x'=-1$. Its path is $(2-t,-1)$.]

#solution("5.2")[On the horizontal axis arrows point away from the origin. On the vertical axis they point towards it. Differentiating gives $(2e^t,-3e^(-t))=W(r(t))$. The product $x y=6$ is constant. Draw the branch $y=6/x$ for $x>0$, moving down and to the right through $(2,3)$.]

#solution("5.3")[Take $r(t)=(-3 sin(2t),3 cos(2t))$. It starts at $(0,3)$ and $r'=(-6 cos(2t),-6 sin(2t))=(-2y,2x)$. Its speed is 6. The period is $2 pi/2=pi$. At radius 1 the speed is 2, but the circumference also falls by a factor of three, so the period is unchanged.]

#solution("5.4")[Along the positive axis $G$ gives $x'=x$, hence $x=e^t$ and arrival at $ln 3$. For $H$ we have $x'=1$, hence $x=1+t$ and arrival at 2. Both follow the same outward ray. The streamline alone omits the speed.]

#solution("5.5")[The path $(cos t,sin t,4-2t)$ has the required start and derivative. At $t=2$ it crosses $z=0$ at $(cos 2,sin 2,0)$. Its constant speed is $sqrt(1+4)=sqrt(5)$, so the distance is $2 sqrt(5)$.]

#solution("5.6")[The gradient $(y,x,2z)$ becomes $(2,1,-2)$. Its dot product with $(1,0,1)/sqrt(2)$ is zero. The gradient is normal to the surface, giving $2(x-1)+(y-2)-2(z+1)=0$, or $2x+y-2z=6$.]

#solution("5.7")[At time 1 the frozen velocity is $(1,1)$, so the requested line is $y=x$. The balloon obeys $x'=1$ and $y'=t$. Integration from the origin gives $(t,t^2/2)$. At time 1 it is at $(1,1/2)$, with tangent parallel to the snapshot line through the origin.]

#solution("5.8")[Since $nabla f(p)=p$, the new point is $(1-eta)p$. Its loss is $(1-eta)^2 f(p)$. Strict decrease requires $abs(1-eta) < 1$, or $0 < eta < 2$. At 1 the step reaches the origin. At 2 it reaches $-p$ with unchanged loss.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 6]

#solution("6.1")[Left and right contribute $-3 times 2=-6$ and $5 times 2=10$ m²/s. Bottom and top contribute $-1 times 4=-4$ and $(-1) times 4=-4$ m²/s. Both vertical velocities point into the rectangle. The total is $-4$ m²/s. Dividing by 8 m² gives $-0.5$ per second, a balance over the whole box.]

#solution("6.2")[The top and bottom fluxes cancel because the two values of $y^2$ agree. The vertical edges have length $h$. Dividing their combined flux by $h^2$ gives
$ ((1+h/2)^3-(1-h/2)^3)/h=3+h^2/4. $
The limit is 3. Direct differentiation gives $3x^2+2y$, also 3 at $(1,0)$.]

#solution("6.3")[The three derivatives are $y$, $z$ and $x$. Their sum vanishes on the plane $x+y+z=0$. At $(1,-1,0)$ the velocity is $(-1,0,0)$, which is nonzero.]

#solution("6.4")[The Jacobian is $mat(2,3;4,-1)$. Its diagonal gives $2-1=1$. The fractional growth rate is the same everywhere, so the initial area growth rate is $1 times 5=5$ area units per unit time. The entries 3 and 4 affect the motion but contribute nothing to the trace.]

#solution("6.5")[Horizontal lengths scale by $e^(2t)$ and vertical lengths by $e^(-3t)$. Thus $A(t)=A_0 e^(-t)$. Solving $e^(-t)=1/2$ gives $t=ln 2$. The horizontal sides grow even while the area shrinks.]

#solution("6.6")[A path starting at $(x_0,y_0)$ is $(x_0,y_0+t Q(x_0))$. We need $Q(0)=0$ and $Q(2)=2$. Both $Q=x$ and $Q=x^2/2$ work. In each case the displacement at $x=2$ is $3 times 2=6$ and the divergence is zero because $Q$ is independent of $y$.]

#solution("6.7")[We need $Q_y=-cos(x) cos(y)$. Integrating gives $Q=-cos(x) sin(y)+g(x)$. At $y=0$ this reduces to $g(x)=x$. Differentiating $x-cos(x) sin(y)$ in $y$ cancels $P_x$, as required.]

#solution("6.8")[The outer vertical edges contribute $-2$ and $+2$. The horizontal edges contribute zero. Yet the divergence $2x$ is nonzero off the central line. On the right half the left edge has zero velocity and the right flux is 2. Dividing by area 2 gives 1. The left half gives the opposite balance.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 7]

#solution("7.1")[Start at the lower left. The bottom contributes 0. The right contributes $6 times 3=18$, the top $-(-6) times 2=12$ and the left 0. The sum is 30 and the area is 6. The ratio 5 agrees with $Q_x-P_y=3-(-2)$.]

#solution("7.2")[The horizontal edges contribute zero. The two vertical edges give $h((a+h/2)^3-(a-h/2)^3)$. Divide by $h^2$ and expand the cubes to obtain $3a^2+h^2/4$. The limit is $3a^2$, independent of $b$.]

#solution("7.3")[A clockwise turn means $omega=-2 pi/4=-pi/2$ rad/s. Thus $F=(pi y/2,-pi x/2)$ and the curl is $-pi$ per second. Speed is nonnegative, giving $3 pi/2$ m/s.]

#solution("7.4")[The shear has curl $-k$ and the rotation has curl 4, hence $k=-4$. In the shear $(1,0)$ stays fixed. In the rotation its path is $(cos(2t),sin(2t))$. The shear gives initial angular rates 0 and 4, the rotation 2 and 2. Both means equal 2.]

#solution("7.5")[The cyclic differences give $(1,1,1)$. The unit normal $1/sqrt(3) (1,1,1)$ gives maximum component $sqrt(3)$. For zero use $1/sqrt(2) (1,-1,0)$, perpendicular to the curl. All diagonal derivatives vanish, so the field is divergence-free.]

#solution("7.6")[The curl is $(2y-2y,0-0,2x-2x)=bold(0)$. Integrating in $x$ gives $f=x^2 y+g(y,z)$. Matching $f_y$ requires $g_y=2y z$, hence $g=y^2 z+h(z)$. Matching $f_z=y^2$ gives $h'=0$. Therefore $f=x^2 y+y^2 z+C$.]

#solution("7.7")[We have $V=(x^2,-2x y,0)$. Its divergence is $2x-2x=0$. Its curl is $(0,0,-2y)$, nonzero for $y != 0$. This excludes a scalar potential on all of space.]

#solution("7.8")[Write $b=3/(2 pi)$. The path $(2 cos t,2 sin t,b t)$ reaches $(2,0,3)$ at $2 pi$. Its speed is $sqrt(4+b^2)$, so the length is $sqrt(16 pi^2+9)$. Doubling $b$ gives $(2,0,6)$ and length $sqrt(16 pi^2+36)$. Both fields have zero divergence and curl $(0,0,2)$ because the added vertical velocity is constant.]
