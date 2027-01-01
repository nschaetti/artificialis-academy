#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let ink = rgb("#583B83")
#let warm = rgb("#ae4027")
#let grey = rgb("#a59ab2")
#h1[Motion and force]

The two robots from Section 2 have identical speed readings after 30 seconds. One has been travelling at constant speed, the other is speeding up. Could we tell which is which from a single measurement of acceleration? First we need to decide what an acceleration vector tells us.

#h2[Acceleration]

Imagine taking two photographs a short time apart. Draw a velocity arrow at each position. Slide the arrows until their tails coincide, keeping their lengths and directions unchanged. The arrow from the tip of the first to the tip of the second is the change in velocity.

#let arrow(p,q,col) = {
  let dx = q.at(0) - p.at(0)
  let dy = q.at(1) - p.at(1)
  place(line(start:p,end:q,stroke:col+1.1pt))
  place(dx:q.at(0),dy:q.at(1),rotate(calc.atan2(dx/1mm,dy/1mm),origin:top+left,
    polygon((-2.6mm,-1.1mm),(0mm,0mm),(-2.6mm,1.1mm),fill:col)))
}
#align(center,grid(columns:2,gutter:5mm,..(false,true).map(turn=>block(width:60mm,height:39mm,{
  let p=(10mm,28mm)
  let q=(40mm,28mm)
  let s=if turn {(28mm,4mm)} else {(28mm,28mm)}
  if turn {
    arrow(p,q,ink)
    arrow(p,s,ink)
    arrow(q,s,warm)
    place(dx:38mm,dy:12mm,text(fill:warm)[$Delta v$])
    place(dx:14mm,dy:11mm,[$v_2$])
    place(dx:24mm,dy:29mm,[$v_1$])
  } else {
    arrow((10mm,8mm),(40mm,8mm),ink)
    arrow((10mm,18mm),(28mm,18mm),ink)
    arrow(q,s,warm)
    place(dx:43mm,dy:6mm,[$v_1$])
    place(dx:31mm,dy:16mm,[$v_2$])
    place(dx:43mm,dy:26mm,text(fill:warm)[$Delta v$])
    for x in (28mm,40mm) {place(line(start:(x,20mm),end:(x,27mm),stroke:(paint:grey,dash:"dotted")))}
  }
  place(bottom+center,text(size:9pt,if turn [Turning at constant speed] else [Slowing down on a straight track]))
}))))
The left diagram separates the arrows for clarity. On the right the velocities have equal lengths, yet the change $Delta v=v_2-v_1$ is substantial.

Over a time interval $h>0$ the *average acceleration* is $Delta v/h$. Taking the limit gives the *instantaneous acceleration*
$ a(t)=lim_(h -> 0) (v(t+h)-v(t))/h = v'(t)=r''(t). $
We assume the position is twice continuously differentiable. If position is in metres and time in seconds, acceleration is in metres per second per second, written $"m"/"s"^2$.

#example("3.1",title:"A turn measured twice",solution:[
  Both speeds are 5 m/s. The change in velocity is $(3,4)-(5,0)=(-2,4)$ m/s, so the average acceleration is $(-1,2)$ m/s². We know the two endpoint speeds. We cannot tell whether the speed stayed constant in between.
])[A tracker reports velocities $(5,0)$ and $(3,4)$ m/s two seconds apart. Find the average acceleration. What can you infer about speed?]

#pagebreak(weak:true)
#activity("3.1")[Swap the two readings in Example 3.1, keeping the elapsed time positive. Find the new average acceleration and its magnitude. How would the orange arrow on the right change?]

*When the speedometer stays still*

For the sensor in Example 2.4, put $b=3/(2 pi)$. With time in seconds, the position and velocity are
$ r(t)=(2 cos t,2 sin t,b t), quad v(t)=(-2 sin t,2 cos t,b). $
The speed is $sqrt(4+b^2)$ at all times. Differentiate once more to find
$ a(t)=(-2 cos t,-2 sin t,0). $
This arrow points horizontally towards the axis of the tank. The upward velocity stays constant. All the change in velocity comes from turning in the horizontal plane.

#example("3.2",title:"Where does the arrow point?",solution:[
  At $t=pi/2$ the sensor is at $(0,2,3/4)$. Its velocity is $(-2,0,b)$ and its acceleration is $(0,-2,0)$. The dot product is zero. At this instant the sensor travels towards decreasing $x$ and increasing $z$, while its velocity is changing towards decreasing $y$.
])[Find the position, velocity and acceleration after a quarter turn. Check that the last two vectors are perpendicular.]

#activity("3.2")[Repeat the calculation after half a turn. Find the point on the tank axis at the sensor's current height. Compare the displacement to that point with the acceleration, paying attention to units.]

There is a general reason for the right angle. The square of the speed is $v dot v$. The product rule gives
$ dif/(dif t) (v dot v)=a dot v+v dot a=2 v dot a. $
At constant speed the left side vanishes. Wherever the velocity and acceleration are both nonzero, they must then be perpendicular. Conversely, if $v dot a=0$ throughout an interval, the speed is constant there. A single zero dot product cannot establish constancy over an interval.

#pagebreak(weak:true)
#h2[Newton's second law]

A light trolley and a loaded trolley can follow exactly the same motion. The heavier trolley requires a larger force to produce the same acceleration. In an inertial frame, for a particle of constant mass $m>0$, Newton's second law states that
$ F_"net" = sum_i F_i = m a. $
An inertial frame is one in which a free particle moves with constant velocity. For our examples we treat a laboratory fixed to the ground as approximately inertial. We model each moving object by a point and consider its translational motion.

Forces add as vectors. A force of one newton, written 1 N, gives a mass of 1 kg an acceleration of 1 m/s² when it acts alone. Keep the units in view when you differentiate. A velocity measured per minute and a velocity measured per second have different numerical values.

#example("3.3",title:"What does the rail supply?",solution:[
  Take $z$ upwards and use the acceleration $(0,-2,0)$ m/s² from Example 3.2. The required net force is
  $ F_"net"=3(0,-2,0)=(0,-6,0) " N". $
  The weight is $W=(0,0,-29.4)$ N. Write $F_"rail"+W=F_"net"$ and subtract the weight. This gives
  $ F_"rail"=(0,-6,29.4) " N". $
  The upward component balances the weight. The horizontal component turns the sensor. The vertical velocity can remain positive even though the net vertical force is zero.
])[The 3 kg sensor has two external forces, its weight and the total contact force from the powered rail. Find the contact force after a quarter turn. Take gravitational acceleration as 9.8 m/s².]

#activity("3.3")[At the same instant a fan adds a force $(1,2,0)$ N. What contact force is required to keep the prescribed motion? Check by adding all three forces.]

If the motion is given, differentiation determines the net force. Finding the individual forces requires further information about what is acting on the object.

#pagebreak(weak:true)
*Uniform circular motion*

Consider a horizontal circle of radius $R>0$. Let $omega$ be a constant angular velocity in radians per second. Start at $(R,0)$ and write
$ r(t) &= R(cos(omega t),sin(omega t)), \
  v(t) &= R omega(-sin(omega t),cos(omega t)), \
  a(t) &= -R omega^2(cos(omega t),sin(omega t)). $
Each differentiation contributes a factor of $omega$. Since the speed is $u=R abs(omega)$ and $e_r=r/R$ points radially outwards, we have
$ a= -u^2/R e_r, quad F_"net"= - (m u^2)/R e_r. $
The minus sign means inwards. The name *centripetal force* describes this inward resultant. In a diagram of the actual forces, identify which interactions supply it. Counting it again as an extra interaction would double the inward force.

#example("3.4",title:"A puck on a string",solution:[
  The weight and the upward support cancel. The horizontal string supplies the inward force, so its tension is
  $ (0.5 times 3^2)/2 = 2.25 " N". $
  At $(0,2)$ the outward unit vector is $(0,1)$, so the force vector is $(0,-2.25)$ N. Doubling the speed multiplies the tension by four, giving 9 N.
])[A 0.5 kg puck slides at 3 m/s on a smooth horizontal table. A taut horizontal string holds it on a circle of radius 2 m. Find the tension and the force vector at the top of the plan view. What if the speed doubles?]

#activity("3.4")[Repeat the original experiment with a radius of 4 m. Find the tension (a) at the same speed and (b) at the same angular velocity. Explain why the answers change in opposite directions.]

If the string breaks, the horizontal force disappears. The puck initially continues along the tangent. At the top of the circle that tangent is horizontal in the plan view. The direction along it depends on the sense of rotation.

#pagebreak(weak:true)
#h2[Tangential and normal components]

How can we tell whether an object is speeding up, slowing down or simply turning? At any instant with speed $u=norm(v)>0$, write $v=u T$, where $T$ is the unit tangent from Section 2. The product rule separates the two changes.
$ a = u' T + u T'. $
Since $T dot T=1$, differentiation gives $2 T dot T'=0$. Thus $T'$ is perpendicular to $T$. Taking a dot product with $T$ now isolates the *signed tangential component*
$ a_T=a dot T=(v dot a)/norm(v)=u'. $
The remaining *normal acceleration vector* is $a_"perp"=a-a_T T$. Its length $a_N=norm(a_"perp")$ is nonnegative. When $a_N>0$, the *principal unit normal* is $N=a_"perp"/a_N$ and $a=a_T T+a_N N$. In space, the direction of turning selects one of the many directions perpendicular to $T$.

#example("3.5",title:"Braking into a bend",solution:[
  The speed is 5, so $T=(3/5,4/5)$. Project the acceleration onto this direction.
  $ a_T=(-7, -1) dot (3/5,4/5)=-5. $
  Subtract the tangential vector $-5T=(-3,-4)$ to get
  $ a_"perp"=(-7,-1)-(-3,-4)=(-4,3). $
  Hence $a_N=5$ and $N=(-4/5,3/5)$. The speed is decreasing at 5 m/s each second while the direction is changing. As a check, $(-4,3) dot (3,4)=0$.
])[A vehicle has velocity $(3,4)$ m/s and acceleration $(-7,-1)$ m/s². Find the tangential and normal components. Interpret their signs.]

#activity("3.5")[Keep the velocity but replace the acceleration by $(-1,7)$ m/s². Which component changes? Compare the magnitudes of the two total accelerations. Could an instrument measuring only that magnitude tell the two motions apart?]

#pagebreak(weak:true)
*What the two components look like*

Rotate the page in your mind so that the vehicle in Example 3.5 is moving to the right. The normal component points up the page in both cases. The tangential component changes sign.

#let diagram(sign) = block(width:65mm,height:44mm,{
  let x = 32mm + sign*22mm
  let p = (32mm,27mm)
  let q = (x,27mm)
  let s = (x,5mm)
  place(line(start:(4mm,27mm),end:(60mm,27mm),stroke:grey+.5pt))
  arrow(p,q,ink)
  arrow(q,s,warm)
  arrow(p,s,black)
  place(dx:32mm+sign*11mm - 4mm,dy:29mm,text(fill:ink)[$a_T T$])
  place(dx:if sign < 0 {0mm} else {56mm},dy:14mm,text(fill:warm)[$a_"perp"$])
  place(dx:32mm+sign*7mm - 1mm,dy:11mm,[$a$])
  place(bottom+center,text(size:9pt,if sign < 0 [Braking · $a_T=-5$] else [Speeding up · $a_T=5$]))
})
#align(center,grid(columns:2,gutter:4mm,diagram(-1),diagram(1)))

The arrows form a right triangle, so by Pythagoras
$ norm(a)^2=a_T^2+a_N^2. $
In both diagrams the black arrow has length $5 sqrt(2)$ in acceleration units. A projection onto the travel direction distinguishes the motions.

#example("3.6",title:"A stop and a reversal",solution:[
  We have $v=(2t,0)$ and $a=(2,0)$. Before zero, $T=(-1,0)$ and $a_T=-2$. After zero, $T=(1,0)$ and $a_T=2$. On either side $a_N=0$, so there is no principal normal. At zero even $T$ is undefined. The speed $2 abs(t)$ has a corner there, although the acceleration vector exists throughout.
])[A carriage follows $r(t)=(t^2,0)$ for $-1 <= t <= 1$. Describe its tangential and normal acceleration before, at and after the stop.]

#activity("3.6")[Compare the carriage with $r(t)=(t^3,0)$ on the same interval. Does the direction reverse? Is the speed differentiable at zero? Can you use the projection formula at zero?]

#pagebreak(weak:true)
*When the angular velocity changes*

To allow a variable angle $theta(t)$, introduce two moving unit vectors
$ e_r=(cos theta,sin theta), quad e_theta=(-sin theta,cos theta). $
The second points in the direction of increasing angle. Differentiate each coordinate with respect to time. The chain rule gives $e_r'=theta' e_theta$ and $e_theta'=-theta' e_r$. For fixed radius $R$, apply the product rule to the velocity.
$ r=R e_r, quad v=R theta' e_theta, quad
  a=R theta'' e_theta - R(theta')^2 e_r. $
The inward term is present whenever the object moves. The other term changes angular velocity. When $theta'>0$, $T=e_theta$. For clockwise motion $T=-e_theta$, so the signed component along $T$ is then $-R theta''$.

#example("3.7",title:"A motor changes the rotation rate",solution:[
  At $t=1$ we have $theta=0$, $theta'=2$ and $theta''=2$. The radial and angular directions are $(1,0)$ and $(0,1)$. Thus
  $ a=2(2)(0,1)-2(2^2)(1,0)=(-8,4) " m/s²". $
  Multiplication by the mass gives $F_"net"=(-24,12)$ N. The component of 24 N towards the centre turns the object. The 12 N component along its motion increases its speed.
])[A 3 kg object moves on a circle of radius 2 m with $theta(t)=t^2-1$ radians and $t$ in seconds. Find the net force at $t=1$.]

#activity("3.7")[Replace the angle by $theta(t)=1-t^2$. At $t=1$, predict which force component changes direction. Compute the new force and the signed tangential acceleration. Is the object slowing down?]

*Back to the robots* Write $L=sqrt(4+(3/(2 pi))^2)$ for the length of the derivative of the helix with respect to angle. Both clocks in Example 2.6 run forwards, so speed is $L phi'(s)$ and $a_T=L phi''(s)$. At half a minute the first robot has $a_T=0$ and the second has $a_T=4 pi L$ in metres per minute squared. Measuring acceleration along the direction of travel settles the opening question.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- Acceleration $a=r''$ measures change in velocity. Even at constant speed, turning requires acceleration.
- For constant mass in an inertial frame, add all external forces to obtain $m a$. On a circle the inward component has magnitude $m u^2/R$.
- Where $u>0$, $a_T=a dot T$ gives the rate of change of speed. The perpendicular remainder $a-a_T T$ accounts for turning. Its length is $a_N$.

#h2(numbered:false)[Exercises]

Use metres, seconds and kilograms unless stated otherwise.

#prompt("3.1")[A cyclist has velocity $(6,0)$ at time 0 and $(0,6)$ at time 3. Find the average acceleration and its magnitude. Can the instantaneous acceleration have been zero throughout?]

#prompt("3.2")[A ball follows $r(t)=(8t,12t-5t^2)$. Find the time of maximum height. Calculate velocity and acceleration there. Which component of acceleration changes the speed at that instant?]

#prompt("3.3")[A 4 kg cart follows $r(t)=(t^2,3t)$ on a horizontal floor. One horizontal force is $(10,-3)$ N. Find the other horizontal force, assuming there are exactly two. Check the result.]

#prompt("3.4")[A 2 kg instrument travels around a circle of radius 5 m once every 10 seconds at constant speed. Find its angular speed, speed and inward force. How does the force change if the period halves?]

#prompt("3.5")[At an instant $v=(2,-1,2)$ and $a=(1,2,3)$. Find $T$, $a_T$, the normal acceleration vector and $a_N$. Check by Pythagoras.]

#prompt("3.6")[A particle of mass 2 moves on a circle of radius 3 with $theta(t)=3t-t^2/2$. At $t=1$ find the force in the moving basis. At $t=3$ which quantities remain defined among $a$, $T$ and $e_theta$?]

#prompt("3.7")[A 2 kg sensor follows $r(t)=(3 cos(2t),3 sin(2t),4t)$. Find its speed and net force. Explain why using the full speed in the circular formula with radius 3 gives an incorrect answer.]

#prompt("3.8")[In Example 2.6, show that the robots have equal normal acceleration magnitudes at half a minute. Are their normal vectors parallel? Convert the second robot's tangential acceleration to m/s².]
