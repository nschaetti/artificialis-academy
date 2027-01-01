#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to activities]
#h2(numbered:false,outlined:false)[Section 1]
#solution("1.1")[The new point is below the directed horizontal edge, so the turn is clockwise. The determinant is $4(-2.4)-0(1)=-9.6$. For $C=(x,y)$ it is $4y$. Any point on the entire line $y=0$ works, including points beyond the segment.]

#solution("1.2")[Expansion along the bottom row gives $D=t(2 dot 3-0 dot 1)=6t$. Thus $t<0$ gives a left-handed triple. At zero all three edges lie in the floor. The solid has lost its height.]

#solution("1.3")[Dot $(-2,-2,4)$ with each vector. The results are $-2-2+4=0$ and $-2-2+0=-4$. In the first case $(1,1,1)=(u+v)/2$ lies in the base plane. Lowering its last coordinate by one subtracts 4 from the determinant.]

#solution("1.4")[Multiply 6 by the sine of each angle. The areas are 3, 6 and 3 square metres. The angles of $30 degree$ and $150 degree$ give the same perpendicular height, so the area does not usually determine the angle.]

#solution("1.5")[The reversed order gives $(0,2,1) times (2,0,1)=(2,2,-4)$. The unit normal is $(1,1,-2)/sqrt(6)$. The area remains $sqrt(6)$ square metres. The negative last component puts the source behind the face. Starting at $B$ instead gives $(-2,2,0) times (-2,0,-1)=(-2,-2,4)$, restoring the original front.]

#solution("1.6")[We have $Q-A=(1,1,0)$ and $n dot (Q-A)=-4$. The order $(A,B,C)$ already points outwards. For $R$ the displacement $(1,1,1)$ gives zero. This point lies in the face plane, in fact halfway between $B$ and $C$, so the tetrahedron would have zero volume.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 2]

#solution("2.1")[The new horizontal coordinate decreases from 1 to $-1$, so the same arc of $y=x^2$ is traced from $(1,1)$ towards $(-1,1)$. At $t=1/4$ the original pen is at $(-1/2,1/4)$ and the new one at $(1/2,1/4)$. For them to meet we need $2t-1=1-2t$. This gives $t=1/2$, when both are at the origin.]

#solution("2.2")[A quarter turn corresponds to $t=pi/2$, giving $(0,2,3/4)$. Add $2 pi$ to get $(0,2,15/4)$. Only the height has changed. Since $3t/(2 pi)$ increases strictly, two different parameter values cannot give the same height and hence cannot give the same point.]

#solution("2.3")[The forward displacement is $(0.2,1.44-1)$. Dividing by 0.2 gives $(1,2.2)$. The earlier interval gives $(0.2,1-0.64)/0.2=(1,1.8)$. Their mean is $(1,2)$. In the difference quotient $(1,2+h)$ the errors for $h$ and $-h$ cancel exactly. For a general curve such a symmetric estimate may still have an error.]

#solution("2.4")[Set $b=3/(2 pi)$. At $pi/2$ the velocity is $(-2,0,b)$, so the unit tangent is $(-2,0,b)/sqrt(4+b^2)$. The radius is $(0,2,0)$, giving dot product zero. At any angle the dot product is $-4 sin t cos t + 4 cos t sin t=0$. The velocity has no component towards or away from the axis.]

#solution("2.5")[The pen starts at $(1,0)$, reaches $(0,0)$ at zero and returns to $(1,0)$. The trace is the segment $0 <= x <= 1$, $y=0$. The velocity $(2t,0)$ changes sign in its first coordinate. The unit tangent changes from $(-1,0)$ to $(1,0)$. For the cubic pen it is $(1,0)$ on both sides. Neither unit tangent is defined by normalising the velocity at zero.]

#solution("2.6")[At height 3 the angle is $2 pi$, so $s^2+s-1=0$. Only $(sqrt(5)-1)/2$ is in the interval. This gives $30(sqrt(5)-1) approx 37.1$ seconds. Use $4 pi(1-s)$ for the return. Its derivative is $-4 pi$, so the unit tangent at each point is the negative of the first robot's tangent there.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 3]

#solution("3.1")[The new change is $(5,0)-(3,4)=(2,-4)$ m/s. Divide by 2 seconds to get $(1,-2)$ m/s². Its magnitude is $sqrt(5)$ m/s², unchanged. The arrow between the tips now points in the opposite direction.]

#solution("3.2")[At $t=pi$, the position is $(-2,0,3/2)$, the velocity is $(0,-2,b)$ and the acceleration is $(2,0,0)$. The velocity and acceleration have zero dot product. The point on the axis is $(0,0,3/2)$. The displacement $(2,0,0)$ m points along the acceleration. The numerical agreement occurs because the angular speed is 1 rad/s. Acceleration carries an extra factor of angular speed squared.]

#solution("3.3")[The required net force is unchanged. Subtract the fan force from the previous contact force to obtain $(-1,-8,29.4)$ N. Adding $(1,2,0)$ and $(0,0,-29.4)$ gives $(0,-6,0)$ N, as required.]

#solution("3.4")[(a) With $u=3$, the tension is $0.5 times 9/4=1.125$ N. Doubling the radius halves the force at fixed speed. (b) The original angular speed is $3/2$ rad/s. The new speed is $4 times 3/2=6$ m/s. The tension is $0.5 times 36/4=4.5$ N. At fixed angular speed $m R omega^2$ grows in proportion to the radius.]

#solution("3.5")[Projection gives $(-3+28)/5=5$. Subtract $(3,4)$ from $(-1,7)$ to get $(-4,3)$ again. Only the tangential component changes. Both total magnitudes are $sqrt(50)$ m/s². The magnitude alone cannot distinguish braking from speeding up.]

#solution("3.6")[The velocity $(3t^2,0)$ points right on both sides of zero. The speed $3t^2$ has derivative $6t$, including at zero. The projection formula still fails at zero because the velocity cannot be normalised there.]

#solution("3.7")[At 1 the angle is again zero, but the angular velocity and its derivative are both $-2$ in their respective units. The radial term is unchanged. The force is $(-24,-12)$ N. Since $T=(0,-1)$, the projection of $(-8,-4)$ onto $T$ is $+4$ m/s². The object speeds up clockwise.]
