#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let ink = rgb("#583B83")
#let warm = rgb("#b14426")
#let grey = rgb("#a7a1b5")
#let trace(f, col:grey, width:.55pt, steps:64) = {
  place(curve(curve.move(f(0)),..range(1,steps+1).map(i=>curve.line(f(i/steps))),stroke:col+width))
}
#let tau = 360deg
#let grid-pair = block(width:142mm,height:57mm,{
  let flat(u,v) = (6mm+51mm*u,43mm-32mm*v)
  let roll(u,v) = (109mm+23mm*calc.cos(tau*u),43mm-32mm*v - 8mm*calc.sin(tau*u))
  for f in (flat,roll) {
    for i in range(9) { trace(t=>f(i/8,t),steps:1) }
    for i in range(5) { trace(t=>f(t,i/4)) }
    trace(t=>f(t,.5),col:ink,width:1.3pt)
    trace(t=>f(.75,t),col:warm,width:1.3pt,steps:1)
    let p=f(.75,.5)
    place(dx:p.at(0)-1mm,dy:p.at(1)-1mm,circle(radius:1mm,fill:black))
  }
  place(dx:62mm,dy:23mm,[$arrow.r.long$])
  place(dx:1mm,dy:24mm,[$v$])
  place(dx:29mm,dy:45mm,[$u$])
  place(dx:9mm,dy:51mm,text(size:9pt)[Parameter rectangle])
  place(dx:92mm,dy:53mm,text(size:9pt)[Cylindrical wall])
})
#h1[Surface patches]

A nozzle can turn round a cylindrical tank and move vertically. What can it paint if the two motors run independently? What if they move together?

#h2[Two parameters]

A curve assigns one point in space to each value of a parameter. For a *parametrised surface* we give a rule and a two-dimensional domain $D$ of allowed pairs,
$ r(u,v)=(x(u,v),y(u,v),z(u,v)), quad (u,v) in D. $
The *image* is the set of points reached. We call a piece of surface described this way a *surface patch*.

#align(center,scale(x:85%,y:85%,reflow:true,grid-pair))

Fixing $v$ gives a circle (purple). Fixing $u$ gives a vertical line (orange). These *coordinate curves* meet at the black point. The back of the grid is shown too.

#example("1.1",title:"Two controls for one nozzle",solution:[
  In a horizontal slice the nozzle moves on $x^2+y^2=4$, so set $x=2 cos u$ and $y=2 sin u$. The lift sets $z=v$. Thus
  $ r(u,v)=(2 cos u,2 sin u,v), quad 0 <= u <= 2 pi, quad 0 <= v <= 3. $
  At the black point $u=3 pi/2$ and $v=3/2$, giving $(0,-2,3/2)$.
])[Model a cylindrical wall of radius 2 about the $z$-axis from $z=0$ to $z=3$. Locate the marked point.]

#activity("1.1")[Locate $(pi,1)$ and $(pi,3)$. Which coordinate curve joins them?]

#pagebreak(weak:true)
*What if both motors run together?*

Setting $u=t$ and $v=3t/(2 pi)$ for $0 <= t <= 2 pi$ selects a diagonal in the rectangle. The nozzle travels once round the tank as it rises. You met this curve in Unit 1. It is a helix.

At height $3/2$ this trip reaches just one point, $(-2,0,3/2)$. The full wall contains a whole circle at that height. The dependence between the settings has turned a surface problem into a path problem.

*Building a patch from a graph*

A second useful starting point is an equation $z=f(x,y)$. Choose $x$ and $y$ independently within the allowed base region and calculate the height. The rule becomes
$ r(u,v)=(u,v,f(u,v)). $
The first two coordinates tell us which pair produced a given point. This makes graphs particularly easy to check.

#example("1.2",title:"A panel with a triangular footprint",solution:[
  Use $r(u,v)=(u,v,4-u-2v)$. All three coordinates must be non-negative. Hence $u>=0$, $v>=0$ and $u+2v<=4$. One way to specify the domain is
  $ 0 <= u <= 4, quad 0 <= v <= (4-u)/2. $
  With $u=2$ the remaining parameter runs from 0 to 1. We obtain $(2,v,2-2v)$, the segment from $(2,0,2)$ to $(2,1,0)$.
])[Describe the part of $x+2y+z=4$ in the first octant, including the coordinate planes. What curve do we get by fixing $u=2$?]

#activity("1.2")[A bowl has $z=x^2+y^2$ with $0 <= z <= 4$. Give a graph parametrisation and its domain. Set $v=1$. What range of $u$ is allowed, and what shape is the resulting curve?]

*Choosing the free coordinates* A vertical wall can have several heights above the same point of the floor. The cylinder in Example 1.1 has an entire vertical segment above $(2,0)$. Writing it as one graph $z=f(x,y)$ would force us to discard almost all that segment. Angle and height avoid this difficulty.

#pagebreak(weak:true)
#h2[Coverage]

A proposed parametrisation can satisfy the surface equation at every pair and still miss part of the surface. To check *coverage*, ask two questions in opposite directions.

+ Start with an allowed pair. Does its image satisfy every equation and restriction of the target?
+ Start with an arbitrary target point. Can you find an allowed pair that produces it?

A third question matters when we count material. How many different pairs produce that same point? This number is its *multiplicity*.

#example("1.3",title:"Does the nozzle reach the whole wall?",solution:[
  For every allowed pair, $x^2+y^2=4(cos^2 u+sin^2 u)=4$ and $0 <= z <= 3$. Conversely, suppose $(x,y,z)$ lies on the wall. Choose $v=z$. Since $(x/2,y/2)$ lies on the unit circle, it has an angle $u$ in $[0,2 pi)$. This gives the required pair.

  The angle is unique in that half-open interval. Including $2 pi$ as well gives $(2,0,v)$ twice, once at each vertical edge of the rectangle. This vertical line on the wall is the *seam*.
])[Check both directions for Example 1.1. Locate all the points with more than one address.]

#activity("1.3")[Change the allowed angles to $-pi <= u <= pi$. Where is the new seam? Give every address of $(-2,0,1)$ and $(0,-2,1)$. Which endpoint could you omit without losing any wall?]

*What about the ends?* The circles at $v=0$ and $v=3$ belong to the wall. Their interiors do not. For example, the centre $(0,0,3)$ of the lid fails the equation $x^2+y^2=4$. To include the lid, add a patch
$ s(u,v)=(u,v,3), quad u^2+v^2<=4. $
The wall and lid share a rim. If you were buying fabric, the rim alone would add no area. If you were buying sealing tape, its length would matter.

#pagebreak(weak:true)
*Changing speed or covering twice?*

The number of turns depends on the angle inside the trigonometric functions as well as the interval outside them. The three strips below represent increasing angle from left to right. Equal colours indicate visits to the same part of the wall.

#align(center,block(width:134mm,height:44mm,{
  for (i,n) in (2,4,8).enumerate() {
    let y=3mm+i*13mm
    place(dx:0mm,dy:y+1mm,([Half turn],[One turn],[Two turns]).at(i))
    for j in range(n) {
      place(dx:30mm+12mm*j,dy:y,rect(width:12mm,height:8mm,stroke:white+.6pt,
        fill:(rgb("#e2d9f1"),rgb("#bba5dd"),rgb("#8766ae"),ink).at(calc.rem(j,4))))
    }
  }
}))

Each block represents a quarter of a revolution over the full height. The third strip gives the same set of positions as the second. A sprayer operating at the same rate and speed on each pass would deposit twice as much paint.

#example("1.4",title:"A motor with a new gear ratio",solution:[
  The physical angle is $2u$. On $0 <= u < pi$ it runs from 0 up to, but excluding, $2 pi$. This covers the whole wall once. On $0 <= u < 2 pi$ the angle reaches nearly $4 pi$. Each point has two addresses. For instance $(0,2,1)$ occurs at $(pi/4,1)$ and $(5 pi/4,1)$.
])[Keep $0 <= v <= 3$ and use $s(u,v)=(2 cos(2u),2 sin(2u),v)$. Compare the two domains $0 <= u < pi$ and $0 <= u < 2 pi$.]

#activity("1.4")[For $q(u,v)=(2 cos(3u),2 sin(3u),v)$ and the same height range, choose an interval starting at zero that covers the wall exactly once. What is missed if $0 <= u <= pi/3$? What happens on $0 <= u < 2 pi$?]

*Why the distinction matters* A duplicated seam is a curve and contributes zero surface area. A repeated revolution duplicates a region of positive area. In Section 3 we will integrate over the parameter domain. Unless we adjust that domain, the integral will include every visit.

#pagebreak(weak:true)
#h2[Coordinate singularities]

A weather station on a sphere of radius $R>0$ can be located by two angles. Let $u$ be longitude, measured around the vertical axis from the positive $x$-axis. Let $v$ be the angle down from the positive $z$-axis, called *colatitude*. At the equator $v=pi/2$.

#align(center,block(width:145mm,height:57mm,{
  let globe(u,v) = (31mm+24mm*calc.sin(v)*calc.cos(u),28mm-24mm*(.96*calc.cos(v)+.28*calc.sin(v)*calc.sin(u)))
  place(dx:7mm,dy:4mm,circle(radius:24mm,stroke:ink+.8pt))
  for i in range(1,6) {trace(t=>globe(tau*t,i*30deg),col:if i==2 {warm} else {grey})}
  for i in range(12) {trace(t=>globe(i*30deg,t*180deg),col:if i==9 {ink} else {grey})}
  place(dx:29mm,dy:-1mm,text(size:8pt)[$N$])
  place(dx:29mm,dy:53mm,text(size:8pt)[$S$])
  let side(v)=(94mm+24mm*calc.sin(v),28mm-24mm*calc.cos(v))
  trace(t=>side(180deg*t),col:ink,width:.9pt)
  trace(t=>(94mm,4mm+t*48mm),steps:1)
  trace(t=>(94mm+t*26mm,28mm),steps:1)
  trace(t=>(94mm+t*20.785mm,28mm-t*12mm),col:ink,width:.9pt,steps:1)
  trace(t=>(94mm+t*20.785mm,16mm),col:warm,width:1pt,steps:1)
  trace(t=>(114.785mm,16mm+t*12mm),steps:1)
  trace(t=>(94mm+7mm*calc.sin(t*60deg),28mm-7mm*calc.cos(t*60deg)),col:ink)
  place(dx:98mm,dy:17mm,[$v$])
  place(dx:95mm,dy:10mm,text(fill:warm)[$R sin v$])
  place(dx:121mm,dy:20mm,[$R cos v$])
  place(dx:106mm,dy:22mm,[$R$])
  place(dx:89mm,dy:26mm,[$O$])
  place(dx:84mm,dy:52mm,text(size:9pt)[Meridian section])
}))

In the vertical section on the right, the radius makes angle $v$ with the upward axis. Its vertical component is $R cos v$. Its horizontal projection has length $R sin v$. Rotate that projection through longitude $u$ to obtain
$ r(u,v)=(R sin v cos u,R sin v sin u,R cos v), $
$ 0 <= u < 2 pi, quad 0 <= v <= pi. $
As $v$ increases, the height falls from $R$ to $-R$. At each height the horizontal circle has radius $sqrt(R^2-z^2)$. This accounts for the entire sphere.

#example("1.5",title:"Reading a parallel",solution:[
  The height is $2 cos(pi/3)=1$ and the radius is $2 sin(pi/3)=sqrt(3)$. Thus the parallel satisfies $z=1$ and $x^2+y^2=3$. At $u=pi/2$ the station is at $(0,sqrt(3),1)$.
])[On a sphere of radius 2, describe the curve $v=pi/3$. Locate the station at longitude $pi/2$ on it.]

#activity("1.5")[On the same sphere take $v=2 pi/3$. Find the height and radius of this parallel. Which longitude gives $(-sqrt(3),0,-1)$? Compare the result with Example 1.5.]

#pagebreak(weak:true)
*When an entire edge becomes a point*

At the north pole the formula gives $r(u,0)=(0,0,R)$ for every longitude. At the south pole $r(u,pi)=(0,0,-R)$ for every longitude. Removing the duplicate longitude $2 pi$ still leaves infinitely many addresses for each pole.

Compare this with the seam of the cylinder. Starting at the seam and increasing the angle moves the nozzle immediately. Starting at the north pole and increasing longitude leaves the station exactly where it was.

#example("1.6",title:"What does a step in longitude achieve?",solution:[
  Fix $v$ and differentiate with respect to $u$. This gives the velocity along a parallel,
  $ r_u=(-R sin v sin u,R sin v cos u,0). $
  Its length is $R sin v$. For $R=2$ this is 2 at the equator, 1 at $v=pi/6$ and 0 at the pole. A change of one radian along these parallels gives arc lengths 2, 1 and 0 respectively.
])[Find the distance travelled per radian of longitude on a sphere of radius 2 at the equator, at $v=pi/6$ and at the north pole.]

#activity("1.6")[Hold longitude fixed instead. Differentiate with respect to $v$ and find the length of $r_v$. At $v=0$ compare the directions obtained for $u=0$ and $u=pi/2$. Interpret them as departures from the pole.]

*What has failed?* Near the equator we can use a small change of longitude or a small change of colatitude to move in two independent directions. At the pole one of these controls has no effect. We have found a *coordinate singularity*. To decide whether the sphere itself has a defect, we need to examine the same neighbourhood using different coordinates.

*An observation for map readers* A strip one degree wide in longitude becomes narrower as we approach a pole. At colatitude $v$ its width along a parallel is $R sin v dot pi/180$. Equal-sized boxes on a longitude–latitude map can therefore correspond to very different distances on the ground.

#pagebreak(weak:true)
*A second description near the pole*

Imagine looking down on the north pole from above. A point on the upper hemisphere projects vertically to $(x,y)$ in the equatorial plane. Close to the pole it is easy to recover the missing coordinate. Solve the sphere equation for the positive height,
$ z=sqrt(R^2-x^2-y^2). $
We can now use two horizontal displacements as the controls. Neither requires us to choose a longitude at the centre.

#example("1.7",title:"Changing coordinates without moving the station",solution:[
  Since the cap lies above the equator, set
  $ s(p,q)=(p,q,sqrt(4-p^2-q^2)). $
  The condition $sqrt(4-p^2-q^2)>=1$ gives $p^2+q^2<=3$. The north pole has just one address, $(0,0)$. The station $(0,sqrt(3),1)$ has address $(0,sqrt(3))$.

  Move along $s(t,0)$ and $s(0,t)$ through the pole. In each case the height is $sqrt(4-t^2)$, with derivative $-t/sqrt(4-t^2)$, zero at $t=0$. The velocities there are $(1,0,0)$ and $(0,1,0)$. We can move independently in two directions again.
])[Describe the cap $z>=1$ on the sphere of radius 2. Locate the north pole and the station of Example 1.5. Check the two controls at the pole.]

#activity("1.7")[Build a patch for the cap $z<=-1$ of the same sphere. Give its domain, locate the south pole and check both coordinate velocities there. Why would using the positive square root give the wrong patch?]

*Choosing a patch for a task* Longitude and colatitude make it easy to trace complete parallels. A graph makes the pole easy to handle, but near the equator the derivative of the square root becomes unbounded. A patch that works well in one place may be inconvenient elsewhere.

*Before moving on* We detected a failure when one coordinate velocity vanished. Could both velocities be nonzero and still give only one direction of motion? Try $r(u,v)=(u+v,u+v,0)$. Section 2 develops a test for exactly this problem.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- Specify both a rule $r(u,v)$ and a domain. Fixing one parameter gives a coordinate curve. Linking the two parameters can restrict motion to a path.
- Check that every output belongs to the target, then that every target point is reached. Count the addresses of typical points and inspect the edges separately.
- A seam can duplicate a curve. Extra turns can duplicate a whole surface. At a spherical pole an entire edge of the parameter rectangle collapses to one point.
- Try a second description before concluding that a defect in the coordinates is a defect in the surface.

#h2(numbered:false)[Exercises]

#prompt("1.1")[A pipe of radius 3 runs along the $x$-axis from $x=-1$ to $x=5$. Parametrise its curved wall once. Give the address of $(2,0,-3)$ in your coordinates.]

#prompt("1.2")[For $r(u,v)=(u,v,6-2u-3v)$ choose the domain giving the part of the plane in the first octant. Identify the image of each edge of the domain.]

#prompt("1.3")[On the cylinder of Example 1.1 follow $u=4 pi t$, $v=3t$ for $0 <= t <= 1$, allowing angles beyond one turn. How many turns are made? Does the path visit any point twice? Does it cover the wall?]

#prompt("1.4")[For $r(u,v)=(cos u,sin u,v)$ take $0 <= u <= 3 pi$ and $0 <= v <= 1$. Count the addresses of $(0,1,1/2)$, $(0,-1,1/2)$ and $(1,0,1/2)$. Which half of the wall is repeated?]

#prompt("1.5")[Give a domain in longitude and colatitude for the part of the sphere of radius 4 with $-2 <= z <= 2$ and $y>=0$. Does this patch contain a pole?]

#prompt("1.6")[A sphere of radius 6 carries two stations at colatitude $pi/6$ with longitudes 0 and $pi/3$. Find the shorter arc length along their parallel and the straight-line distance between them.]

#prompt("1.7")[Describe the part of $x^2+y^2+z^2=9$ with $x>=2$ as a graph over the $y z$-plane. Find the coordinate velocities at $(3,0,0)$.]

#prompt("1.8")[For $s(u,v)=(v cos u,v sin u,v^2)$ take $0 <= u < 2 pi$ and $-1 <= v <= 1$. Identify the image. Count the addresses of $(1/2,0,1/4)$ and of the origin. Give a graph patch covering the same image exactly once.]
