#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let ink = rgb("#583B83")
#let warm = rgb("#b14426")
#let grey = rgb("#a7a1b5")
#let arrow(p,q,col:ink) = {
  let dx = q.at(0) - p.at(0)
  let dy = q.at(1) - p.at(1)
  place(line(start:p,end:q,stroke:col+.85pt))
  place(dx:q.at(0),dy:q.at(1),rotate(calc.atan2(dx/1mm,dy/1mm),origin:top+left,
    polygon((-1.55mm,-.68mm),(0mm,0mm),(-1.55mm,.68mm),fill:col)))
}
#h1[Work along curves]

The inspection robot climbs from the bottom of the tank to the top and comes back down. The cable has the same mass whichever end you start from. Gravity, however, opposes the climb and helps the descent. How can an integral record that difference?

#h2[The tangential component of a force]

Imagine pushing a trolley along a straight ramp. A horizontal push helps it climb, even though the force points in a different direction from the motion. To measure the part that helps, project the force onto the direction of travel.

#align(center,block(width:126mm,height:50mm,{
  place(polygon((8mm,43mm),(60mm,43mm),(60mm,4mm),fill:rgb("#f1edf7"),stroke:grey+.6pt))
  arrow((8mm,43mm),(60mm,4mm))
  place(dx:30mm,dy:44mm,[$4$ m])
  place(dx:62mm,dy:22mm,[$3$ m])
  place(dx:22mm,dy:20mm,[$5$ m])
  place(line(start:(104mm,15mm),end:(113mm,27mm),stroke:(paint:grey,dash:"dashed")))
  arrow((88mm,27mm),(113mm,27mm),col:warm)
  arrow((88mm,27mm),(104mm,15mm))
  place(dx:97mm,dy:29mm,text(fill:warm)[$F$])
  place(dx:82mm,dy:10mm,text(fill:ink)[$(F dot T)T$])
  place(dx:79mm,dy:40mm,text(size:9pt)[Force and projection])
}))
Let $Delta r$ be a nonzero displacement along the ramp. Its unit direction is $T=(Delta r)/norm(Delta r)$. The *signed tangential component* of a constant force $F$ is the number $F dot T$. Multiplying by the distance gives the *work* done by that force,
$ W=(F dot T) norm(Delta r)=F dot Delta r. $
A newton acting along a displacement of one metre does one joule of work, written $1 " J"=1 " N" dot "m"$.

#example("2.1",title:"A horizontal push",solution:[
  The unit direction is $T=(4/5,3/5)$. The tangential component of $(20,0)$ is $20(4/5)=16$ N. Over 5 m the work is $16 times 5=80$ J. Directly, $(20,0) dot (4,3)=80$. The other component of the push is perpendicular to the motion and contributes zero work.
])[A trolley travels 4 m horizontally and rises 3 m. Find the work done by a constant horizontal push of 20 N to the right.]

#pagebreak(weak:true)
#activity("2.1")[On the same climb, replace the push by a vertical lift of 20 N. Calculate the tangential component and the work. What work would a force of 20 N directed along the ramp do?]

*Keeping track of the sign*

For a nonzero force making angle $theta$ with the motion,
$ W=norm(F) norm(Delta r) cos theta. $
A force with an acute angle to the motion does positive work. A perpendicular force does zero work. An obtuse angle gives negative work. A negative value means that this force opposes the motion, even if another force is doing more positive work.

Several forces may act at once. The dot product distributes over addition, so the work of the resultant equals the sum of the individual contributions. This lets us answer two different questions. How much work does one particular force do? How much work do all the forces together do?

#example("2.2",title:"Three forces on the ramp",solution:[
  The push contributes $+80$ J as before. The weight is $(0,-20)$ N and contributes $(0,-20) dot (4,3)=-60$ J. The support is normal to the ramp. Any multiple of $(-3,4)$ has dot product zero with $(4,3)$, so the support does no work. The net work is $80-60+0=20$ J.
])[During the climb of Example 2.1 the trolley weighs 20 N. Assume the ramp exerts only a normal support force. Find the work done by the push, the weight and the support, then find the net work.]

#activity("2.2")[Keep the weight and the smooth ramp. What constant horizontal push gives zero net work over the climb? Verify your answer by adding the signed tangential components.]

*Check the units* The tangential component is measured in newtons. Work is measured in joules. In particular, the value 16 in Example 2.1 is a force. Only after multiplication by the 5 m travelled does it give an energy transfer.

So far one direction has served for the entire journey. On a curved rail the direction changes from point to point. We can still use the dot product locally.

#pagebreak(weak:true)
#h2[Directed increments along a curve]

Let a continuous force field $F$ act along an oriented, piecewise smooth path $C$. Write $r(t)$ for position, $a <= t <= b$. Mark successive points in the order of travel. The displacement on piece $i$ is the vector
$ Delta r_i=r(t_i)-r(t_(i-1)). $
If the piece is short and the field changes little, its work is approximately $F(r(t_(i-1))) dot Delta r_i$. Add these products and let the largest parameter interval tend to zero. Since $Delta r_i approx r'(t_(i-1)) Delta t_i$, the limiting sum is the *work integral*
$ W=integral_C F dot dif r=integral_a^b F(r(t)) dot r'(t) dif t. $
The symbol $dif r$ represents a directed displacement. The dot product leaves a scalar, so we finish with an ordinary single-variable integral.

#example("2.3",title:"A motor whose pull varies with position",solution:[
  Along the ramp $F(r(t))=(12+3t,0)$ N and $r'(t)=(4,3)$. The dot product is $48+12t$, giving
  $ W=integral_0^1 (48+12t) dif t=48+6=54 " J". $
  The horizontal force increases linearly from 12 to 15 N. Its average over the 4 m horizontal span is 13.5 N, which checks the answer.
])[Use $r(t)=(4t,3t)$ for $0 <= t <= 1$. The horizontal force is $F(x,y)=(12+y,0)$, with numerical coordinates in metres and force components in newtons. Calculate the motor's work.]

#activity("2.3")[Divide the ramp into two equal pieces and use the force at the start of each piece. Find the approximate work. Repeat using the end of each piece. Explain why the exact answer lies between them.]

For a planar field $F=(P,Q)$ the same integral is often written
$ integral_C P dif x+Q dif y =
  integral_a^b (P(r(t))x'(t)+Q(r(t))y'(t)) dif t. $
In space, add $R dif z$ for the third component. Each force component is paired with the displacement along its own axis.

#pagebreak(weak:true)
*Where did the speed factor go?*

On a regular piece of the path, $T=r'/norm(r')$ and $dif s=norm(r') dif t$. Multiplying gives $T dif s=r'(t) dif t=dif r$. Consequently
$ integral_C F dot dif r=integral_C (F dot T) dif s. $
The right side accumulates the signed tangential component over distance. In the parameter formula the derivative $r'$ already contains the speed. Multiplying by speed again would count it twice.

#example("2.4",title:"Around a quarter circle",solution:[
  Here $r'=(-2 sin t,2 cos t)$ and $F(r(t))=(-2 sin t,2 cos t)$. Their dot product is 4. Thus
  $ W=integral_0^(pi/2) 4 dif t=2 pi " J". $
  Geometrically the force points along the motion with magnitude 2 N. The quarter circle has length $pi$ m, giving $2 pi$ J again. The two vectors have the same numerical components here but represent different physical quantities.
])[A carriage moves along $r(t)=(2 cos t,2 sin t)$ from $t=0$ to $pi/2$. The force is $F(x,y)=(-y,x)$. Find the work using both forms of the integral. Use metres and newtons.]

#activity("2.4")[On the same arc, change the force to $G(x,y)=(x,y)$. Compare its magnitude with that of $F$ at each point. Predict the work, then verify your prediction with a dot product.]

*When the parameter is time* The instantaneous rate of doing work is called *power*. For velocity $v$ this is $F dot v$, in joules per second, or watts. Integrating power over time gives work. If $t$ represents an angle, as in Example 2.4, the integrand measures work per radian. Always check what the parameter means before interpreting the integrand.

#pagebreak(weak:true)
*Does the route matter?*

Return to the ramp from $A=(0,0)$ to $B=(4,3)$. Compare the direct climb with a horizontal trip to $D=(4,0)$ followed by a vertical lift. A corner causes no difficulty. Calculate the work separately on each segment and add.

#align(center,block(width:124mm,height:50mm,{
  let a=(9mm,42mm)
  let b=(61mm,3mm)
  let d=(61mm,42mm)
  arrow(a,b)
  arrow(a,d,col:warm)
  arrow(d,b,col:warm)
  place(dx:3mm,dy:42mm,[$A$])
  place(dx:63mm,dy:1mm,[$B$])
  place(dx:63mm,dy:42mm,[$D$])
  for i in range(4) {
    let y=40mm - 11mm*i
    arrow((81mm,y),(105mm+i*2mm,y))
  }
  place(dx:78mm,dy:44mm,text(size:9pt)[Pull increases with height])
}))
#example("2.5",title:"The same motor on two routes",solution:[
  Along $A D$ the height is zero, so the force is $(12,0)$ and the displacement is $(4,0)$. This gives 48 J. Along $D B$ the force grows, but the motion is vertical. Its work is zero. The broken route therefore gives 48 J compared with 54 J on the ramp. On the ramp some horizontal motion occurs at greater heights where the pull is stronger.
])[For the field $F=(12+y,0)$ of Example 2.3, calculate the work along $A D B$. Explain the difference from the direct climb.]

#activity("2.5")[Go vertically first, via $E=(0,3)$, and then horizontally to $B$. Find the motor's work. Compare the lengths and work values of $A E B$ and $A D B$.]

For contrast, take the constant weight $(0,-20)$. Its work is $-20$ times the total signed vertical displacement. Each of the three routes rises by 3 m, so the weight does $-60$ J on each. The answer to the route question depends on the force field.

#pagebreak(weak:true)
*Back to the tank*

The robot's rail is much longer than its vertical rise. Suppose the robot weighs 20 N. Would gravity do more work if we added another turn while keeping the endpoints fixed?

#example("2.6",title:"Gravity on a helical rail",solution:[
  Use $b=3/(2 pi)$ and the ascending rail from Section 1,
  $ r(t)=(2 cos t,2 sin t,b t), quad 0 <= t <= 4 pi. $
  The tangent vector is $r'=(-2 sin t,2 cos t,b)$. Dotting it with the weight $G=(0,0,-20)$ removes both horizontal components. Hence
  $ W_G=integral_0^(4 pi) (-20b) dif t=-20b(4 pi)=-120 " J". $
  The helix rises 6 m. A vertical lift through the same height gives exactly the same result. With more turns the component of gravity along the upward tangent is smaller in magnitude, but acts over a longer distance.
])[Calculate the work of gravity over the two-turn climb. Check your result by imagining a vertical lift.]

#activity("2.6")[Use the three-turn rail $q(u)=(2 cos u,2 sin u,u/pi)$ for $0 <= u <= 6 pi$. Verify the work of gravity by integration. If the robot travels at constant speed and the only other forces are the drive and a normal reaction, how much work does the drive do?]

*Energy as a check* For a constant mass $m$ and time parameter $t$, Newton's second law from Unit 1 gives
$ F_"net" dot v = m v' dot v = dif/(dif t) (1/2 m norm(v)^2). $
Integrating shows that net work equals the change in kinetic energy. At constant speed the net work is zero even when a force is needed to turn the robot. This check concerns the sum of the works of all forces. Gravity and the motor can each do substantial work on the same trip.

#pagebreak(weak:true)
#h2[Reversing the path]

Write $-C$ for the same path traversed in the opposite direction. As in Section 1 take $q(u)=r(a+b-u)$ for $a <= u <= b$. Now the derivative appears directly in a dot product,
$ F(q(u)) dot q'(u)=-F(r(a+b-u)) dot r'(a+b-u). $
Substituting $t=a+b-u$ gives
$ integral_(-C) F dot dif r
  =integral_b^a F(r(t)) dot r'(t) dif t
  =-integral_C F dot dif r. $
For a scalar path integral the speed is a length and survives reversal unchanged. In a work integral the tangent reverses. The rule assumes that the same force acts at each position on both trips.

#example("2.7",title:"Returning down the ramp",solution:[
  On the return use $q(u)=(4-4u,3-3u)$ for $0 <= u <= 1$. The motor field at that point is $(15-3u,0)$. Its work is
  $ integral_0^1 (15-3u)(-4) dif u=-60+6=-54 " J". $
  The field still points to the right while the trolley moves to the left. The weight contributes $+60$ J. Both signs reverse relative to the upward trip.
])[Repeat Example 2.3 from $B$ to $A$ with the same horizontal force field. Find the work of this field and of the 20 N weight.]

#activity("2.7")[The trolley climbs the direct ramp and comes down via $D$. For $F=(12+y,0)$ calculate the total work around this closed trip. What would the total be if the trolley returned along the ramp instead?]

A change of speed alone preserves work for a fixed position-dependent field. Indeed, if $q(u)=r(phi(u))$, then $q'(u)=r'(phi(u)) phi'(u)$. For an increasing clock covering the full interval, the substitution $t=phi(u)$ restores the original integral. For a decreasing clock the limits exchange places.

#pagebreak(weak:true)
*Which force is being reversed?*

A common objection is that sliding friction opposes motion in both directions. Should its work really change sign? Draw the force on the same small piece of rail during each journey.

#align(center,grid(columns:2,gutter:5mm,..(1,-1).map(d=>block(width:60mm,height:37mm,{
  place(line(start:(3mm,23mm),end:(57mm,23mm),stroke:grey+.7pt))
  place(dx:24mm,dy:16mm,rect(width:12mm,height:7mm,fill:rgb("#eeeaf6"),stroke:ink+.65pt))
  arrow((30mm,10mm),(30mm+19mm*d,10mm))
  arrow((30mm,19.5mm),(30mm - 19mm*d,19.5mm),col:warm)
  place(dx:26mm,dy:2mm,text(size:9pt,fill:ink)[Motion])
  place(bottom+center,text(size:9pt,if d==1 [Outward journey] else [Return journey]))
}))))
#align(center,text(size:9pt)[The orange friction arrow reverses along with the motion.])

#example("2.8",title:"A round trip with a resisting force",solution:[
  If $T$ is the current unit tangent, the resisting force is $-3T$. Its tangential component is $-3 T dot T=-3$ N. On the 5 m climb the work is $-15$ J. On the descent both $T$ and the force reverse, leaving their dot product unchanged. The work is another $-15$ J, making $-30$ J in total.
])[Assume a constant resistance of magnitude 3 N opposing motion on the ramp of Example 2.1. Calculate its work for a climb followed by a descent along the same ramp.]

#activity("2.8")[Replace resistance by a fixed horizontal force $(3,0)$ N. Calculate the outward and return work on the same ramp. Explain why the two round-trip totals differ even though both force magnitudes are 3 N.]

The distinction is in the input to the force law. Sliding resistance in this model depends on the direction of travel. A single position on the rail therefore has two possible force vectors. The reversal rule for one fixed field $F(r)$ still holds.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- The signed component $F dot T$ measures how strongly a force helps or opposes motion. Work is its integral with respect to length.
- Compute $integral_C F dot dif r$ by integrating $F(r(t)) dot r'(t)$ over the parameter interval. Add the contributions of successive smooth pieces.
- For a fixed position-dependent field, reversing the path reverses the sign. Returning by another route can leave a nonzero total.
- Net work equals the change in kinetic energy. The work of an individual force can be nonzero at constant speed.

#h2(numbered:false)[Exercises]

#prompt("2.1")[A crate moves from $(1,2)$ to $(7,10)$ along a straight line under a constant force $(5,-2)$. Find the unit tangent, signed tangential force and work. Use metres and newtons throughout the exercises unless otherwise stated.]

#prompt("2.2")[A load weighing 50 N moves up a straight ramp with horizontal run 12 m and rise 5 m. A cable pulls parallel to the ramp with force 25 N. The surface gives only a normal reaction. Find the work of each force and the change in kinetic energy.]

#prompt("2.3")[For $F=(y,2x)$ and $r(t)=(t,t^2)$ on $[0,1]$, calculate the work. Check it using $q(u)=(u^2,u^4)$ on the same interval.]

#prompt("2.4")[For the same field as in Exercise 2.3, travel from $(0,0)$ to $(1,1)$ by the direct segment, then compare with separate trips via $(1,0)$ and via $(0,1)$. Rank all four routes including the parabola.]

#prompt("2.5")[On the upper unit semicircle from $(1,0)$ to $(-1,0)$, take $F=(-y,x)$. Calculate $integral_C F dot dif r$ and $integral_C norm(F) dif s$. Repeat in reverse.]

#prompt("2.6")[Let $r(t)=(2 cos t,2 sin t,t)$ for $0 <= t <= 2 pi$ and $F=(-y,x,-3)$. Find the horizontal and vertical contributions to work. What happens if the same climb makes one clockwise turn?]

#prompt("2.7")[A 2 kg particle follows $r(t)=(t^2,3t)$ for $0 <= t <= 2$ seconds. Find the net force and instantaneous power. Integrate the power and check using kinetic energy.]

#prompt("2.8")[A trolley goes from $A$ to $B$ on the ramp of Example 2.5 and returns via $D$. Find the separate round-trip contributions of the field $(12+y,0)$, a 20 N weight and a resistance of 2 N opposing motion on every piece.]
