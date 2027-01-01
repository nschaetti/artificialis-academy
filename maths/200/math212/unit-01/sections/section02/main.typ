#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let ink = rgb("#583B83")
#let warm = rgb("#ad412b")
#let grey = rgb("#aaa3b5")
#h1[Parametrised curves]

Two inspection robots follow the same spiral rail around a tank. Both leave the bottom at noon and arrive at the top one minute later. Must they pass the halfway mark together? A drawing of the rail cannot settle this question. We need a rule giving each robot's position at each instant.

#h2[The trace of a curve]

A *parametrised curve* in space is a continuous map from an interval $I$ of real numbers into $RR^3$. We write
$ r(t)=(x(t),y(t),z(t)), quad t in I. $
In the plane we use just two coordinates. The parameter might be time, an angle or simply a label. Its interval is part of the description.

The *trace* is the set of points visited, $ {r(t) mid t in I} $. Imagine leaving a trail of ink and then removing the pen. The ink shows where the pen has been. It may tell us very little about which way the pen moved or how often it visited a point.

#example("2.1",title:"How much of the parabola?",solution:[
  Since $x=2t-1$, we have $t=(x+1)/2$. Substitution gives $y=x^2$. Now recover the interval. As $t$ increases from 0 to 1, $x$ increases from $-1$ to 1. The pen travels from $(-1,1)$ through $(0,0)$ to $(1,1)$. The point $(2,4)$ satisfies the equation but would require $t=3/2$, outside our interval.
])[Describe and orient the trace of $r(t)=(2t-1,(2t-1)^2)$ for $0 <= t <= 1$. Does it contain $(2,4)$?]

#activity("2.1")[For $0 <= t <= 1$, take $q(t)=(1-2t,(1-2t)^2)$. Compare the traces, the starting points and the positions at $t=1/4$. At what instant do the two pens meet?]

When eliminating a parameter, check both directions. Every visited point must satisfy your conditions, and every point satisfying them must be reached for some allowed parameter.

#pagebreak(weak:true)
*Building a helix from two simpler motions*

Imagine looking down on the tank. A robot on the rail appears to move around a circle. From the side, you can also see its height increasing. Combine a circular motion of radius 2 with a rise of 3 units per turn.

#align(center,grid(columns:2,gutter:6mm,
  block(width:60mm,height:56mm,{
    let pt(a,h) = (28mm + 19mm*calc.cos(a),43mm - 5mm*calc.sin(a) - h*5.5mm)
    for h in (0,3,6) {
      place(polygon(..range(120).map(i=>pt(i*calc.pi/60,h)),stroke:grey+.45pt))
    }
    for a in (0,calc.pi) {place(line(start:pt(a,0),end:pt(a,6),stroke:grey+.45pt))}
    for i in range(240) {
      place(line(start:pt(i*calc.pi/60,i/40),end:pt((i+1)*calc.pi/60,(i+1)/40),
        stroke:(if calc.rem(i,120) < 60 {rgb("#9984b6")} else {ink})+1.45pt))
    }
    for (i,l) in ("A","B","C").enumerate() {
      place(dx:46mm,dy:42mm-i*16.5mm,circle(radius:1mm,fill:warm))
      place(dx:50mm,dy:41mm-i*16.5mm,text(size:9pt,l))
    }
    place(bottom+center,[Oblique view])
  }),
  block(width:60mm,height:56mm,{
    place(dx:11mm,dy:7mm,circle(radius:18mm,stroke:ink+1.3pt))
    place(line(start:(6mm,25mm),end:(52mm,25mm),stroke:grey+.5pt))
    place(line(start:(29mm,3mm),end:(29mm,47mm),stroke:grey+.5pt))
    place(dx:46mm,dy:24mm,circle(radius:1mm,fill:warm))
    place(dx:26mm,dy:7mm,polygon((0mm,0mm),(5mm,-1.2mm),(5mm,1.2mm),fill:warm))
    place(dx:48mm,dy:19mm,text(size:9pt)[A, B, C])
    place(dx:53mm,dy:24mm,[$x$])
    place(dx:31mm,dy:1mm,[$y$])
    place(bottom+center,[View from above])
  })
))
#example("2.2",title:"Two turns of the rail",solution:[
  Write $x=2 cos t$ and $y=2 sin t$. Each increase of $2 pi$ in $t$ must add 3 to $z$, so choose $z=3t/(2 pi)$. Two turns require $0 <= t <= 4 pi$. At $t=0,2 pi,4 pi$ we obtain $A=(2,0,0)$, $B=(2,0,3)$ and $C=(2,0,6)$. All three project to $(2,0)$.
])[Use the angle in radians as parameter. Start at $(2,0,0)$ and turn anticlockwise as seen from above. Find a parametrisation and identify the three marked points.]

#activity("2.2")[Find the position after a quarter turn and after one and a quarter turns. The top view repeats. Can the robot ever return to exactly the same point in space on this journey? Justify your answer.]

The equation $x^2+y^2=4$ alone describes the entire cylindrical surface. Even adding $0 <= z <= 6$ leaves a choice of heights at each angle. The formula for $z(t)$ ties the height to the accumulated angle.

#pagebreak(weak:true)
#h2[Velocity and speed]

Suppose $t$ now measures seconds and the coordinates measure metres. Over a short time $h>0$, the displacement is the vector from $r(t)$ to $r(t+h)$. Divide it by the elapsed time and let the interval shrink. When the limit exists, the *velocity* is
$ v(t)=r'(t)=lim_(h -> 0) (r(t+h)-r(t))/h. $
Taking a limit of vectors in Euclidean space amounts to taking each coordinate limit. Thus $v(t)=(x'(t),y'(t),z'(t))$. Its length is the *speed*,
$ norm(v(t))=sqrt(x'(t)^2+y'(t)^2+z'(t)^2). $
Velocity gives a direction of travel whenever it is nonzero. Speed is a nonnegative number. Both use metres per second in this example.

#example("2.3",title:"Reading a tracking record",solution:[
  Subtract $(1,1)$ from $(1+h,(1+h)^2)$ and divide by $h$. This gives $(1,2+h)$. As $h$ tends to zero the average velocity tends to $(1,2)$, just as differentiating $(t,t^2)$ predicts. The instantaneous speed is $sqrt(5)$ m/s. During a very short interval the vertical displacement is approximately twice the horizontal displacement.
])[A camera tracks a point with $r(t)=(t,t^2)$. Find the average velocity between 1 and $1+h$ seconds. Deduce the velocity and speed at 1 second.]

#activity("2.3")[For the same motion, calculate the average velocity from 1 to 1.2 seconds and from 0.8 to 1 second. Why is their mean exactly the instantaneous velocity at 1 in this example?]

*One more distinction* A runner who completes a lap returns to the starting point. The displacement and hence the average velocity over the lap are zero. The average speed is positive because the runner has covered a positive distance. Section 4 will give us a way to calculate that distance from the velocity.

#pagebreak(weak:true)
*Following the tangent*

At a time $t_0$ with nonzero velocity, the local linear approximation from differential calculus gives
$ r(t_0+h) approx r(t_0)+h r'(t_0). $
Allowing the multiplier to take all real values gives the *tangent line*. Dividing the velocity by its length gives the *unit tangent* in the direction of travel,
$ T(t_0)=r'(t_0)/norm(r'(t_0)). $
The line extends both ways. The unit tangent singles out one of them.

#example("2.4",title:"A sensor on the rail",solution:[
  One revolution every $2 pi$ seconds gives the position
  $ r(t)=(2 cos t,2 sin t,3t/(2 pi)). $
  Differentiating gives $v(t)=(-2 sin t,2 cos t,3/(2 pi))$. The first two components change but their squares add to 4. The speed is therefore the constant $sqrt(4+9/(4 pi^2))$ m/s.
  
  At $B$ we have $t=2 pi$. The tangent line is
  $ (2,0,3)+s(0,2,3/(2 pi)), quad s in RR. $
  The sensor is moving towards increasing $y$ and upwards. The zero first component says that its $x$ coordinate is momentarily stationary.
])[The sensor travels along the helix of Example 2.2 at one radian per second. Coordinates are in metres. Find the speed and the tangent line at $B$.]

#activity("2.4")[Find the velocity and unit tangent at $t=pi/2$. Check that the velocity is perpendicular to the horizontal radius $(x(t),y(t),0)$. Does this perpendicularity hold throughout the journey?]

The sensor changes direction even though its speed remains constant. Section 3 will explore this change of velocity through acceleration.

#pagebreak(weak:true)
#h2[Regular parametrisations]

A parametrisation is *regular* if it is continuously differentiable and its derivative never vanishes. On a closed interval we use one-sided derivatives at the endpoints, continuous up to those endpoints. Regularity ensures that the unit tangent is defined everywhere.

Consider three pens moving along a horizontal line. Each dot below records a position at one of nine equally spaced values of $t$ from $-1$ to 1. Read each row from the starting position given by its formula.

#align(center,block(width:124mm,height:43mm,{
  for (i,f) in ([$x=t$],[$x=t^3$],[$x=-t$]).enumerate() {
    let y = 6mm+12mm*i
    place(dx:0mm,dy:y - 2mm,f)
    place(line(start:(22mm,y),end:(118mm,y),stroke:grey+.7pt))
    for j in range(-4,5) {
      let t = j/4
      let x = (t,t*t*t,-t).at(i)
      place(dx:70mm+48mm*x - .65mm,dy:y - .65mm,circle(radius:.65mm,fill:if j == -4 {warm} else {ink}))
    }
  }
  for (x,l) in ((20mm,[$-1$]),(69mm,[$0$]),(117mm,[$1$])) {place(dx:x,dy:35mm,l)}
}))
#align(center,text(size:9pt)[The orange dot marks the start. The middle three dots in row two are closely spaced.])

#example("2.5",title:"A pause on a straight line",solution:[
  The derivatives are $(1,0)$, $(3t^2,0)$ and $(-1,0)$. Only the middle pen has zero velocity, at $t=0$. It keeps moving to the right on both sides of zero. The third pen moves to the left throughout. All three traces are the same segment.
])[Each pen has $y=0$. Which parametrisations are regular? Does a pen reverse direction at the centre?]

#activity("2.5")[A fourth pen follows $(t^2,0)$ on $[-1,1]$. Identify the trace and the starting point. At which instant does it turn back? Compare the unit tangents on either side with those of the second pen.]

A zero derivative makes the formula for $T$ unusable at that parameter. The trace may still have a perfectly good tangent line, as the second pen demonstrates.

#pagebreak(weak:true)
*Changing the clock*

Let $r$ be regular on $[a,b]$. Suppose $phi$ maps a new interval $[c,d]$ onto $[a,b]$ and is continuously differentiable. Set $q(s)=r(phi(s))$. Every point of the old trace is reached because every old parameter value occurs. Applying the chain rule to each coordinate gives
$ q'(s)=r'(phi(s)) phi'(s), quad
  norm(q'(s))=norm(r'(phi(s))) abs(phi'(s)). $
A positive derivative preserves direction. A negative derivative reverses it. If $phi'$ never vanishes, its sign is constant by continuity and the new parametrisation is regular. A zero of $phi'$ gives a stop, even when the original motion was regular.

#example("2.6",title:"Two robots, one minute",solution:[
  The first robot uses $phi_1(s)=4 pi s$. For the second take
  $ phi_2(s)=2 pi(s+s^2). $
  Both clocks run from 0 to $4 pi$ and both have positive derivatives. The second rate $2 pi(1+2s)$ rises from half the first rate to one and a half times that rate. Both robots follow the entire rail once.
  
  After 30 seconds $s=1/2$. The first angle is $2 pi$, giving height 3. The second is $3 pi/2$, giving height $9/4$. At that very instant their angular rates are equal. Equal speeds now do not erase the earlier gap.
])[Return to the opening question. Write $s$ for elapsed time in minutes, $0 <= s <= 1$. Use the helix of Example 2.2. Give one robot constant speed and the other a steadily increasing speed. Compare their heights at 30 seconds.]

#activity("2.6")[When does the second robot reach height 3? Give your answer in seconds. Find a clock that takes a third robot from the top to the bottom in one minute at constant speed. What happens to its unit tangent compared with the first robot at the same point?]

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- A trace records the set of visited points. The parametrisation also records order and repeated visits. When the parameter is time, it specifies the timing of the motion.
- Differentiate coordinates to obtain velocity. Its length gives speed and its direction gives the unit tangent wherever the velocity is nonzero.
- A regular parametrisation is continuously differentiable with nonzero derivative. Under a change of parameter, the sign of the clock derivative controls direction and its absolute value scales speed.

#h2(numbered:false)[Exercises]

#prompt("2.1")[A plotter follows $(3-2t,1+4t)$ for $0 <= t <= 2$. Give a Cartesian equation with the necessary restriction, mark the start and finish, and decide whether $(2,3)$ is visited.]

#prompt("2.2")[Compare $(cos t,sin t)$ and $(cos 2t,sin 2t)$ for $0 <= t <= 2 pi$. Describe their traces, directions and speeds. List all parameter values at which each reaches $(0,1)$.]

#prompt("2.3")[Design a helix of radius 3 about the $z$-axis starting at $(3,0,5)$. It must turn clockwise as seen from above and descend 2 units per turn for three turns. Give the interval and final point.]

#prompt("2.4")[A drone follows $r(t)=(t^2,2t,4-t)$ in metres, with time in seconds. At $t=1$ find its velocity, speed and tangent line. Estimate its position at $1.1$ seconds and compare with the exact answer.]

#prompt("2.5")[For $r(t)=(sin t,sin 2t)$ on $[0,2 pi]$, find the tangent directions at $t=0$ and $t=pi$. Does the crossing at the origin prevent regularity? Check the derivative on the whole interval.]

#prompt("2.6")[On $[-1,1]$ compare $(t^3,t^6)$ with $(t,t^2)$. Prove that their traces agree. Which parametrisation is regular? Find the tangent line at the origin using the regular one.]

#prompt("2.7")[Let $r$ be the helix of Example 2.2. Compare the clocks $4 pi s^2$ and $4 pi(1-s)$ for $0 <= s <= 1$. Check trace, direction, regularity and speed at $s=1/2$.]

#prompt("2.8")[For $phi(s)=4 pi s+k sin(2 pi s)$ on $[0,1]$, find all real $k$ giving a regular forward traversal of the same helix. What happens at the limiting values?]
