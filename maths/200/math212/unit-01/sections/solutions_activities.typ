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

#pagebreak()
#h2(numbered:false,outlined:false)[Section 4]

#solution("4.1")[The angle is $(pi/2)/4=pi/8$ per chord. Each half-chord measures $2 sin(pi/16)$. Four complete chords give $16 sin(pi/16) approx 3.121445$. The shortfall is about $0.02015$, roughly a quarter of the previous error.]

#solution("4.2")[Each half turn takes the robot to the opposite side of the tank, 4 m away horizontally and 1.5 m higher. Each chord has length $sqrt(4^2+1.5^2)$ m. Four give $2 sqrt(73) approx 17.088$ m. This is a lower bound. A lower bound below 25.5 m cannot establish that the cable will reach.]

#solution("4.3")[The speed $1+t^2$ increases, so the second half must contribute more. The distance up to time $t$ is $t+t^3/3$. At $1/2$ this gives $1/2+1/24=13/24$. The remaining distance is $4/3-13/24=19/24$. The two distances add to the full length.]

#solution("4.4")[Set $2 epsilon times 5 <= 0.05$. Thus $epsilon <= 0.005$ m/s suffices. Speed alone misses turns. A particle completing one lap at constant speed has zero speed variation, yet a single chord joining its first and last positions has length zero and misses the entire lap.]

#solution("4.5")[The horizontal span grows while the total rise stays fixed. The longer diagonal measures $sqrt((12 pi)^2+6^2) approx 38.174$ m. Each turn now rises 2 m, so take $z=t/pi$ for $0 <= t <= 6 pi$. The speed per radian is $sqrt(4+1/pi^2)$. Multiplying by $6 pi$ gives the same result.]

#solution("4.6")[The speed is $2 pi K(1+2s)$. Integration gives accumulated distance $2 pi K(s+s^2)$, hence $4 pi K$ in total. At halfway the distance is $3 pi K/2$, or $3/8$ of the cable. For the descending robot it is $4 pi K(1/2)^2=pi K$, or $1/4$ of the cable, measured from the top.]

#solution("4.7")[The speed is $2 abs(t)$. Integrating separately on $[-1,0]$ and $[0,1]$ gives $1+1=2$. Both pens trace the same unit segment. The first goes from 1 to 0 and back to 1, whereas the second travels just once from 0 to 1. The clock $t^2$ changes direction and is not monotone on the full interval.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 5]

#solution("5.1")[At $(-2,1)$ draw $(-1,-2)$ for $F$ and $(-2,1)$ for $G$, both starting at the given point. The first points south-west and the second north-west. Everywhere, both squared lengths are $x^2+y^2$ and the dot product is $-y x+x y=0$. The zero vectors at the origin have no direction.]

#solution("5.2")[Exclude only the origin. On the positive horizontal axis $J(x,0)=(0,1/x)$. At $x=1/2$ it gives $(0,2)$ while $F$ gives $(0,1/2)$. At $x=2$ the lengths exchange places. Since $J$ is a positive multiple of $F$ at every point of its domain, their unit arrows agree throughout that domain.]

#solution("5.3")[The squared radius stays 4. We have $q'=(-6 sin(3t),6 cos(3t))=3F(q)$. Thus $q$ follows the same circle with the same orientation, but solves the equation for $3F$. One turn requires $3t=2 pi$, giving period $2 pi/3$.]

#solution("5.4")[Take $r(t)=(2e^(-t),e^(-t))$. Its derivative is $-r(t)$ and its starting point is $(2,1)$. The radius is $sqrt(5)e^(-t)$, which halves at $t=ln 2$. It remains positive at every finite time because the exponential never vanishes.]

#solution("5.5")[On the axis the path is $(0,0,5+b t)$ with speed $b=3/(2 pi)$. Both particles rise 3 units. The first travels exactly 3 units. The second also turns once, so its distance is $2 pi sqrt(4+b^2)=sqrt(16 pi^2+9)$, approximately 12.92 units.]

#solution("5.6")[The contour is $x^2+2y^2=3$. The gradient $(2x,4y)$ becomes $(2,4)$, so the unit direction is $(1,2)/sqrt(5)$ and the maximum rate is $2 sqrt(5)$. One tangent is $(-2,1)$ because $-4+4=0$.]

#solution("5.7")[The chain rule gives $nabla f dot (-nabla f)=-norm(nabla f)^2$. Here $-nabla f=-G$. Substitution of the path from Activity 5.4 gives $f(r(t))=5e^(-2t)/2$. Its derivative is $-5e^(-2t)$, exactly the negative squared radius.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 6]

#solution("6.1")[At the left edge the outward normal points west, giving $-5 times 3=-15$ m²/s. At the right edge we get $+15$ m²/s. The sum is zero. In four seconds $15 times 4=60$ m² pass through the right gate. A zero balance is compatible with substantial flow.]

#solution("6.2")[The extra horizontal velocity adds $7k$ on the right and subtracts $7k$ on the left. The extra vertical velocity adds $4h$ at the top and subtracts $4h$ at the bottom. All four fluxes change, but the changes cancel in pairs. Equivalently, the derivatives of the added constants vanish.]

#solution("6.3")[The rows are the gradients of $-y$, $x$ and $b$, giving
$ J=mat(0,-1,0;1,0,0;0,0,0). $
The diagonal sums to zero. Replacing $b$ by $3z$ changes only the bottom right entry to 3, so the new divergence is 3. The horizontal rotation is unchanged.]

#solution("6.4")[The divergence is $2x-1$. It is positive for $x>1/2$, negative for $x < 1/2$ and zero on $x=1/2$. At $(1/2,1)$ the velocity is $(1/4,-1)$, even though the divergence vanishes. Stationarity concerns the velocity itself.]

#solution("6.5")[At $t=ln 2$ the factors are $e^t=2$ and $e^(-t)=1/2$. The width is 6, the height is 1 and the area remains 6. Horizontal edge lengths have doubled and vertical ones have halved. The diagonal has changed from $sqrt(13)$ to $sqrt(37)$.]

#solution("6.6")[At height 2 the velocity is $(2k,0)$. Over two seconds the horizontal displacement is $4k=-3$, so choose $F=(-3y/4,0)$. Both diagonal derivatives vanish. The new edges $(1,0)$ and $(-3,2)$ have determinant 2, so the area remains 2.]

#solution("6.7")[The computed velocity gives $Q(x,1)=-2x$, which is nonzero throughout $0 < x < 1$. The required difference $Q(x,1)-Q(x,0)=-2x$ is fixed by integrating $Q_y=-2x$ through the layer. No choice of the integration function can make both wall values zero.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 7]

#solution("7.1")[The lower and upper edges now lie at $y=5$ and $y=7$. The contributions are $5 times 3=15$ and $-7 times 3=-21$ m²/s. The difference stays $-6$ m²/s. Both speeds increased by the same amount, so their changes cancel around the circuit. Walking clockwise gives $+6$ m²/s.]

#solution("7.2")[Solve $2x-3=0$ to get $x=3/2$. To the left the curl is negative and to the right it is positive. At $(3/2,0)$ the velocity is $(0,9/4)$ even though the curl vanishes.]

#solution("7.3")[The angular velocity is $6/2=3$ rad/s anticlockwise. The period is $2 pi/3$ s and the speed at radius 2 m is $2 times 3=6$ m/s. With curl $-6$ the angular velocity is $-3$ rad/s. The motion is clockwise with unchanged period and speed.]

#solution("7.4")[The rates are 0 and $-1$ rad/s, giving mean $-1/2$ rad/s. This predicts a clockwise turn. The bottom point stays at the origin and the top moves to $(t,1)$. By $t=1$ the line has turned clockwise through $pi/4$ radians. Its instantaneous angular rate at the start does not persist as it tilts.]

#solution("7.5")[Dot $(2,0,2)$ with each normal in turn. The results are 0, $-2$ and $4/sqrt(2)=2 sqrt(2)$. The last is the length of the curl and hence the largest possible component along a unit vector.]

#solution("7.6")[With $R=2y$, the first component becomes $R_y-Q_z=2-1=1$. The other two remain zero. The nonzero curl rules out a twice continuously differentiable scalar potential.]

#solution("7.7")[Differentiating $psi=-(x^2+y^2)/2$ gives $V=(psi_y,-psi_x,0)=(-y,x,0)$. Its divergence is zero. The only nonzero curl component is $Q_x-P_y=1-(-1)=2$, so $nabla times V=(0,0,2)$. This is the rotating tank, extended unchanged in the vertical direction.]
