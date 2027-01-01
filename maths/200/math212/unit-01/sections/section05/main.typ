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
#let panel(rot,paths:false) = block(width:65mm,height:66mm,{
  let pt(x,y) = (32mm+9mm*x,30mm - 9mm*y)
  for (p,q) in ((pt(-3,0),pt(3,0)),(pt(0,-3),pt(0,3))) {
    place(line(start:p,end:q,stroke:grey+.45pt))
  }
  place(dx:61mm,dy:27mm,text(size:8pt)[$x$])
  place(dx:35mm,dy:0mm,text(size:8pt)[$y$])
  if paths {
    if rot {
      for r in (1,2,3) {
        place(dx:32mm - 9mm*r,dy:30mm - 9mm*r,circle(radius:9mm*r,stroke:ink+.85pt))
        for i in (0,1,2,3) {
          let t=i*calc.pi/2
          let p=pt(r*calc.cos(t),r*calc.sin(t))
          place(dx:p.at(0),dy:p.at(1),rotate(-90deg - i*90deg,origin:top+left,
            polygon((-1.3mm,-.9mm),(1.3mm,0mm),(-1.3mm,.9mm),fill:warm)))
        }
      }
    } else {
      for i in range(12) {
        let t=i*calc.pi/6
        let d(r)=pt(r*calc.cos(t),r*calc.sin(t))
        place(line(start:d(.14),end:d(3),stroke:ink+.85pt))
        arrow(d(1.55),d(1.96),col:warm)
      }
    }
  } else {
    for x in range(-2,3) {
      for y in range(-2,3) {
        if x != 0 or y != 0 {
          let (u,v) = if rot {(-y,x)} else {(x,y)}
          arrow(pt(x,y),pt(x+.39*u,y+.39*v))
          let p=pt(x,y)
          place(dx:p.at(0) - .35mm,dy:p.at(1) - .35mm,circle(radius:.35mm,fill:ink))
        }
      }
    }
  }
  place(dx:31.15mm,dy:29.15mm,circle(radius:.85mm,fill:warm))
  place(bottom+center,text(size:9pt,if rot [$F(x,y)=(-y,x)$] else [$G(x,y)=(x,y)$]))
})
#h1[Vector fields]

Two tanks have identical speed readings at every point in a horizontal slice. A floating bead in one tank circles the centre. In the other it moves straight outwards. What information did the speed readings leave out?

#h2[Reading a field plot]

A *vector field* assigns a vector to each point of a domain. In the plane we write $F(x,y)=(P(x,y),Q(x,y))$. For a velocity field, $P$ gives the eastward component and $Q$ the northward component. Negative values mean west and south. We take the positive $x$-axis to point east and the positive $y$-axis north.

#align(center,grid(columns:2,gutter:4mm,panel(true),panel(false)))
#align(center,text(size:9pt)[One grid step represents one unit. Both plots use the same arrow scale.])

Read an arrow at its *tail*. The tip shows the direction and the length represents the magnitude on the chosen scale. The orange dot marks a zero vector. At such a point the fluid is locally at rest.

#example("5.1",title:"Two readings at the same location",solution:[
  At $(2,1)$ we get $F=(-1,2)$ and $G=(2,1)$. The first points north-west and the second north-east. Both lengths are $sqrt(5)$ and their dot product is $-2+2=0$. The two velocities are perpendicular.
])[Compare the velocities at $(2,1)$. Can a meter reporting only speed distinguish the tanks there?]

#pagebreak(weak:true)
#activity("5.1")[Sketch both arrows at $(-2,1)$ with a common scale. Show algebraically that the speeds agree everywhere and the arrows are perpendicular wherever both are nonzero. Where does the comparison of directions fail?]

*Making a sketch from a formula*

Start with points on the axes and one point in each quadrant. Look for zeros, symmetries and points where a component vanishes. For $F=(-y,x)$ the horizontal component vanishes along the $x$-axis. On its positive half the field points up. On the positive $y$-axis it points left. Together these observations suggest anticlockwise rotation.

There are two distinct ways to shorten long arrows. Multiplying every arrow by one positive constant keeps all length ratios. Dividing each nonzero arrow by its own length produces a *direction field* of unit arrows and discards the speed information.

#example("5.2",title:"What a normalised plot hides",solution:[
  Put $rho=sqrt(x^2+y^2)$. For $rho>0$ the two fields have the same unit direction $(x,y)/rho$. On the positive $x$-axis the original vectors at $(1,0)$ and $(2,0)$ have lengths 1 and 2. The normalised vectors both equal $(1,0)$. At the origin $G$ is zero while the normalised formula divides by zero. Leave that point out of its domain.
])[Compare $G(x,y)=(x,y)$ with $H(x,y)=(x,y)/sqrt(x^2+y^2)$. Which observations could distinguish them?]

#activity("5.2")[Consider $J(x,y)=(-y,x)/(x^2+y^2)$. Give its domain. Compare $J$ with $F$ at $(1/2,0)$ and $(2,0)$. Would plots with unit arrows reveal the difference away from the origin?]

*From a map to a motion* A field takes a position as input. A parametrised path takes a parameter as input. To connect the two, imagine releasing a tiny bead that follows the fluid exactly. At every instant its velocity must agree with the field at its current position.

#pagebreak(weak:true)
#h2[Streamlines]

Freeze a flow at one instant. A *streamline* follows the local velocity direction at each of its points. For a steady field, which does not change with time, we can use the actual travel time to parametrise the path of a bead. Its position $r(t)$ satisfies
$ r'(t)=F(r(t)), quad r(0)=p. $
This is a differential equation with starting point $p$. A solution is called an *integral curve*. Where the velocity is nonzero its trace follows a streamline. A positive change of speed along the curve preserves tangency but need not preserve the equation with the original field.

To check a proposed solution, differentiate the curve, evaluate the field at the curve and compare. Finally check the starting point. You can do all three without knowing how the formula was found.

#example("5.3",title:"A bead in the rotating tank",solution:[
  We have $r(0)=(2,0)$. Differentiating gives
  $ r'(t)=(-2 sin t,2 cos t). $
  Substituting $x=2 cos t$ and $y=2 sin t$ into $(-y,x)$ gives exactly the same vector. The radius is 2 and the speed is 2. At $t=0$ the velocity is $(0,2)$, so the bead starts northwards and travels anticlockwise. It returns after $2 pi$ time units.
])[Check that $r(t)=(2 cos t,2 sin t)$ describes a bead released at $(2,0)$ in the field $F(x,y)=(-y,x)$. Find its direction of travel and period.]

#activity("5.3")[Set $q(t)=(2 cos(3t),2 sin(3t))$. Does it follow the same circle? Check whether $q'=F(q)$. Find a constant multiple of $F$ for which it is an integral curve and give its period.]

*Why every bead stays on its own circle* Write $r(t)=(x(t),y(t))$. The equations $x'=-y$ and $y'=x$ give
$ dif/(dif t) (x^2+y^2)=2x(-y)+2y x=0. $
The squared radius is constant. At the origin the constant path $r(t)=(0,0)$ solves the equation. It has no direction of travel.

#pagebreak(weak:true)
*From rotation to radial motion*

Now switch to the second tank. In $G(x,y)=(x,y)$ the arrow at each nonzero point is a copy of the position vector. The velocity points directly away from the centre and grows with distance.

#align(center,grid(columns:2,gutter:4mm,panel(true,paths:true),panel(false,paths:true)))
#align(center,text(size:9pt)[Selected streamlines. Arrowheads give orientation. The central dot is stationary.])

#example("5.4",title:"How long until the radius doubles?",solution:[
  The equations are $x'=x$ and $y'=y$. Recall that $dif/(dif t) e^t=e^t$. Multiplying by the initial coordinates gives $r(t)=(2e^t,e^t)$. Its derivative is itself and $r(0)=(2,1)$. The ratio $y/x=1/2$ stays fixed. The radius is $sqrt(5)e^t$, so it doubles when $e^t=2$, at $t=ln 2$.
])[Release a bead at $(2,1)$ in $G$. Find its position at time $t$ and the time at which its distance from the centre doubles.]

#activity("5.4")[Reverse the field to $-G$. Starting at $(2,1)$, write and verify a path. How long does it take to halve the radius? Does the bead reach the centre in finite time?]

The full curve $e^t p$ for a nonzero starting vector $p$ covers an open ray as $t$ ranges over the real numbers. The opposite ray is a different streamline. Joining them across the stationary point would invent a crossing that the solution never makes.

#pagebreak(weak:true)
*Following a flow in three dimensions*

A three-dimensional field assigns three components to each point. The third component can change the shape of a trajectory even when the top view is unchanged. Consider
$ V(x,y,z)=(-y,x,b), quad b=3/(2 pi). $
The first two components give exactly the rotating tank. The third adds a constant upward velocity. In particular the axis is no longer stationary. At $(0,0,z)$ the vector is $(0,0,b)$.

#example("5.5",title:"The inspection rail as a streamline",solution:[
  The rail is $r(t)=(2 cos t,2 sin t,b t)$, $0 <= t <= 4 pi$. Direct calculation gives
  $ r'(t)=(-2 sin t,2 cos t,b)=V(r(t)). $
  The horizontal radius remains 2 and each turn raises the particle by $2 pi b=3$. Thus the rail matches a segment of an integral curve. The field also tells us what happens away from the rail. For example, a particle released at $(1,0,5)$ follows $(cos t,sin t,5+b t)$.
])[Does a particle carried by $V$ from $(2,0,0)$ follow the helical rail of Section 4? Give a second trajectory with a different radius and initial height.]

#activity("5.5")[Release a particle at $(0,0,5)$. Find its trajectory and speed. Compare its vertical rise and total distance after $2 pi$ time units with those of a particle starting at $(2,0,0)$.]

*When the map changes with time*

A streamline belongs to one snapshot. A particle path records positions at successive instants. In a steady flow the two descriptions agree along a moving particle's path. In a changing flow they can differ. Imagine a uniform wind blowing east at first and gradually turning north. Each snapshot contains parallel straight lines. A balloon carried by the wind can trace a bend. Exercise 5.7 makes this distinction precise.

#pagebreak(weak:true)
#h2[Gradient fields]

A map may give one number at each point, such as the height of a landscape. From MATH211, the *gradient* of a differentiable scalar function $f$ in the plane is
$ nabla f=((partial f)/(partial x),(partial f)/(partial y)). $
A field of the form $F=nabla f$ is called a *gradient field*. We call $f$ a potential for $F$. Adding a constant to $f$ leaves its gradient unchanged.

Why do gradient arrows point uphill? The rate of change in a unit direction $u$ is $nabla f dot u=norm(nabla f) cos theta$, where $theta$ is the angle to the nonzero gradient. This is largest when $u$ points along the gradient. At a zero of the gradient all first directional derivatives vanish.

#example("5.6",title:"A landscape with circular contours",solution:[
  Differentiate to get $nabla f=(x,y)=G$. The contour $f=2$ is the circle $x^2+y^2=4$. At $(0,2)$ the gradient is $(0,2)$ and the rotating field gives $(-2,0)$. The first points outwards across the contour. The second runs along it. A unit step direction north gives rate 2 and a unit step direction west gives rate 0 at this point.
])[Take $f(x,y)=(x^2+y^2)/2$. Identify its gradient among the two tank fields. Compare the arrows at $(0,2)$ with the contour through that point.]

#align(center,block(width:111mm,height:37mm,{
  for r in (7mm,12mm,16mm) {
    place(dx:21mm - r,dy:19mm - r,circle(radius:r,stroke:grey+.65pt))
  }
  arrow((33mm,19mm),(46mm,19mm))
  arrow((33mm,19mm),(33mm,6mm),col:warm)
  place(dx:32.35mm,dy:18.35mm,circle(radius:.65mm,fill:black))
  place(dx:34mm,dy:21mm,text(size:9pt)[$(2,0)$])
  place(dx:52mm,dy:6mm,text(size:10pt,fill:warm)[$F(2,0)=(0,2)$])
  place(dx:52mm,dy:11mm,text(size:9pt)[Tangent to the contour])
  place(dx:52mm,dy:20mm,text(size:10pt,fill:ink)[$nabla f(2,0)=(2,0)$])
  place(dx:52mm,dy:25mm,text(size:9pt)[Normal to the contour])
}))

#activity("5.6")[For $h(x,y)=x^2+2y^2$ find the contour through $(1,1)$, the unit direction of steepest increase and the rate in that direction. Find a nonzero vector tangent to the contour there.]

*Why the right angle is general* If a differentiable curve $r(t)$ lies on a level set $f=c$, the chain rule gives
$ 0=dif/(dif t) f(r(t))=nabla f(r(t)) dot r'(t). $
At points where both vectors are nonzero, the gradient is perpendicular to the tangent. At a stationary point of $f$ this equation alone cannot identify the tangent.

#pagebreak(weak:true)
*Can the rotating field come from a potential?*

Suppose a bead obeys $r'=nabla f(r)$. Apply the same chain rule, now following the gradient instead of a contour.
$ dif/(dif t) f(r(t))=nabla f(r(t)) dot r'(t)
  =norm(nabla f(r(t)))^2. $
The right side is nonnegative. Whenever the bead moves, the potential increases. This observation lets us rule out a proposed potential without trying to find its formula.

#example("5.7",title:"Returning to the same height",solution:[
  Use the unit circle $r(t)=(cos t,sin t)$, which satisfies $r'=F(r)$. If $F=nabla f$, then along this path
  $ dif/(dif t) f(r(t))=norm(F(r(t)))^2=1. $
  The potential would rise by $2 pi$ in one lap. Yet $r(2 pi)=r(0)$, so a single function must assign the same value at both ends. The contradiction rules out such a potential on the plane.
])[Could there be a differentiable function on the whole plane whose gradient is $F(x,y)=(-y,x)$?]

#activity("5.7")[Suppose a particle follows $r'=-nabla f(r)$. Find the derivative of $f(r(t))$. Apply the result to $f=(x^2+y^2)/2$ and $r(0)=(2,1)$. Check using your explicit path from Activity 5.4.]

*Connection with optimisation* If $f$ measures a prediction error, the differential equation in Activity 5.7 describes continuous gradient descent. A numerical algorithm might take a finite step from $p$ to $p-eta nabla f(p)$ for a positive step size $eta$. The derivative argument describes instantaneous change. It gives no guarantee for an arbitrarily large step. Exercise 5.8 asks you to find the exact range of useful step sizes for one simple loss.

*Looking ahead* Our two tanks have identical speed maps. One carries neighbours apart and the other rotates them together. In Sections 6 and 7 we will measure local expansion and rotation using derivatives of the field.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- A field attaches a vector to each point in its domain. A common plotting scale preserves relative magnitudes. Unit arrows show direction alone.
- A steady velocity field carries a particle along a solution of $r'=F(r)$. Check both the equation and the initial position.
- Where the gradient is nonzero it points in the direction of steepest increase, perpendicular to regular level curves. Along a gradient trajectory the potential increases wherever the particle moves.

#h2(numbered:false)[Exercises]

#prompt("5.1")[Sketch $U(x,y)=(y,0)$ on the nine points with $x,y in {-1,0,1}$. Mark all stationary points in the plane. Describe the motion of a particle starting at $(2,-1)$.]

#prompt("5.2")[For $W(x,y)=(x,-y)$, classify the arrows on both axes as inward or outward away from the origin. Check that $(2e^t,3e^(-t))$ is an integral curve. Find a quantity that stays constant and sketch the part of the curve in the first quadrant.]

#prompt("5.3")[A rotating fluid has field $(-2y,2x)$. Find a trajectory beginning at $(0,3)$, its speed and the time for one turn. Compare the period with that of a particle at radius 1.]

#prompt("5.4")[Compare $G=(x,y)$ and $H=(x,y)/sqrt(x^2+y^2)$ from $(1,0)$. Find the time each takes to reach $(3,0)$. Explain why a sketch of the streamlines alone cannot give the answer.]

#prompt("5.5")[For $V=(-y,x,-2)$ in space, find the path starting at $(1,0,4)$. When does it cross the plane $z=0$? How far has it travelled by then?]

#prompt("5.6")[Let $f=x y+z^2$. At $(1,2,-1)$ compute the gradient and the rate of change along the unit direction parallel to $(1,0,1)$. Give an equation of the tangent plane to the level surface there.]

#prompt("5.7")[At time $t$ the wind is $U(x,y,t)=(1,t)$ everywhere. Sketch the streamline through the origin in the snapshot at $t=1$. Find the path of a balloon released at the origin at time 0. Where is it at time 1?]

#prompt("5.8")[For $f(p)=norm(p)^2/2$ and $p != 0$, find every positive $eta$ for which one step $p-eta nabla f(p)$ strictly decreases $f$. What happens at $eta=1$ and $eta=2$?]
