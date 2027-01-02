#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let ink = rgb("#583B83")
#let warm = rgb("#b14426")
#let grey = rgb("#a7a1b5")
#let arrow(p,q,col:ink) = {
  let dx = q.at(0) - p.at(0)
  let dy = q.at(1) - p.at(1)
  place(line(start:p,end:q,stroke:col+.85pt))
  place(dx:p.at(0)+.62*dx,dy:p.at(1)+.62*dy,rotate(calc.atan2(dx/1mm,dy/1mm),origin:top+left,
    polygon((-2.4mm,-1.1mm),(0mm,0mm),(-2.4mm,1.1mm),fill:col)))
}
#h1[Path independence]

A surveyor uses a map of slopes to reconstruct elevations. Starting at the same benchmark, two teams reach the same summit by different routes. If the readings are exact derivatives of a single height function, the teams must agree. Could every small patch of the map look consistent while the two teams disagree?

#h2[Comparing paths by closing a loop]

Let $F$ be a continuous vector field on an open region $D$. Assume any two points in $D$ can be joined by a piecewise smooth path in $D$. We call the integral *path independent* on $D$ if, for every pair of endpoints, all such paths between them give the same integral.

#align(center,block(width:128mm,height:39mm,{
  let a=(7mm,21mm)
  let b=(76mm,21mm)
  let d=(36mm,4mm)
  let e=(51mm,35mm)
  arrow(a,d)
  arrow(d,b)
  arrow(a,e,col:warm)
  arrow(e,b,col:warm)
  place(dx:1mm,dy:19mm,[$A$])
  place(dx:78mm,dy:19mm,[$B$])
  place(dx:37mm,dy:9mm,text(fill:ink)[$C_1$])
  place(dx:46mm,dy:27mm,text(fill:warm)[$C_2$])
  place(dx:88mm,dy:11mm,text(size:9pt)[Out along $C_1$])
  place(dx:88mm,dy:21mm,text(size:9pt)[Back along $-C_2$])
}))
Both arrows in the diagram lead from $A$ to $B$. To compare the integrals, reverse the second route. By additivity the resulting loop gives
$ integral.cont_(C_1+(-C_2)) F dot dif r
  =integral_(C_1) F dot dif r - integral_(C_2) F dot dif r. $

#example("5.1",title:"One disagreement settles the question",solution:[
  The loop using the first route out and the second back gives $7-7=0$. The loop using the first out and the third back gives $7-4=3$. The latter disproves path independence. The first calculation tells us only that two particular readings agree.
])[Three routes between the same points give integrals 7, 7 and 4 for the same field. Which comparison decides whether the integral is path independent?]

#activity("5.1")[Two routes from $A$ to $B$ form a loop when the second is reversed. The loop integral is $-3$ and the first route gives 5. Find the second forward integral. What if the loop is traversed backwards?]

#pagebreak(weak:true)
*From a loop test to a potential*

If the integral is path independent, compare any closed path with the constant path at its starting point. The latter has zero velocity, so its integral vanishes. Conversely, if *every* closed path gives zero, the difference formula on the previous page shows that any two routes with the same endpoints agree.

Now assume path independence. Choose a base point $O$ in $D$. Assign each point $X$ the number
$ f(X)=integral_O^X F dot dif r. $
We have left out the route because all allowed routes give the same value. Why should this $f$ have gradient $F$?

Write $X=(x,y)$ and $F=(P,Q)$. Since $D$ is open, a sufficiently short horizontal segment from $X$ stays in $D$. Take the old route to $X$ and append that segment. Subtracting the old integral leaves
$ f(x+h,y)-f(x,y)=integral_x^(x+h) P(u,y) dif u. $
Divide by $h$ and let $h$ tend to zero. Continuity of $P$ gives $f_x=P(x,y)$. A short vertical segment gives $f_y=Q(x,y)$. In space use a third segment in the $z$ direction. Thus $nabla f=F$.

#example("5.2",title:"Building a height scale",solution:[
  Use $(0,0)$ as the base and go first to $(x,0)$, then to $(x,y)$. The two pieces give
  $ f(x,y)=integral_0^x 0 dif u+integral_0^y x dif v=x y. $
  Differentiating gives $(y,x)$, so the candidate works on the whole plane. This last check matters because we used just one chosen route to construct it.
])[Use horizontal and vertical segments to construct a candidate potential for $F=(y,x)$ on the plane. Verify the candidate before concluding path independence.]

#activity("5.2")[Use $(1,2)$ as the base point in Example 5.2. Travel horizontally first. What function do you obtain? Explain why the gradient is unchanged.]

Together with Section 4 we now have three equivalent statements on $D$. A potential exists, the integral is path independent, and all closed paths have zero circulation.

#pagebreak(weak:true)
#h2[Why the domain matters]

For the rest of this section take $F=(P,Q)$ with continuous first derivatives on an open, path-connected region $D$ in the plane. If a potential exists, equality of the mixed derivatives gives
$ P_y=Q_x, quad "or equivalently" quad Q_x-P_y=0. $
This is a *necessary* condition. To use it as a sufficient condition we need to know more about the domain.

A region is *simply connected* if it is path connected and every closed loop in it can be continuously shrunk to a point while staying in the region. A disc has this property. In a disc with its centre removed, a loop going once round the missing point cannot shrink past it.

#let disc(hole) = block(width:60mm,height:49mm,{
  place(dx:11mm,dy:2mm,circle(radius:19mm,fill:rgb("#f1edf8"),stroke:grey+.5pt))
  for r in (14mm,9mm,4mm) {
    place(dx:30mm - r,dy:21mm - r,circle(radius:r,stroke:ink+.75pt))
  }
  place(dx:29mm,dy:20mm,circle(radius:1mm,fill:if hole {white} else {ink},stroke:if hole {warm+1pt} else {none}))
  place(bottom+center,text(size:9pt,if hole [Centre excluded] else [Centre included]))
})
#align(center,grid(columns:2,gutter:5mm,disc(false),disc(true)))
#align(center,text(size:9pt)[Successive concentric loops. The open marker on the right excludes a single point.])

*Planar curl test.* On a simply connected open region, a continuously differentiable field with $Q_x=P_y$ has a potential. We will justify the test on a rectangle next. Section 6 will explain the link with circulation around more general boundaries.

#example("5.3",title:"Where can we apply the test?",solution:[
  The domain $x>0$ is a half-plane. Every segment between two of its points stays inside, so a loop can contract to any fixed point there along straight segments. Both cross derivatives equal $1/x$. The test applies. Indeed $f=y ln x$ has the required gradient.
])[Decide whether $F=(y/x,ln x)$ is conservative on $x>0$.]

#activity("5.3")[Consider $D$ given by $1 < x^2+y^2 < 9$. Give a circle in $D$ that cannot shrink to a point there. Does the shape of $D$ alone rule out a potential for every field?]

#pagebreak(weak:true)
*Why a rectangle is enough for a local test*

Choose $(a,b)$ in an open rectangle and suppose $P_y=Q_x$ throughout it. For any $(x,y)$ in the rectangle, both legs of the following route stay inside. Move horizontally to $(x,b)$, then vertically to $(x,y)$. Define
$ f(x,y)=integral_a^x P(u,b) dif u+integral_b^y Q(x,v) dif v. $
Differentiating in $y$ gives $f_y=Q(x,y)$ immediately. For the other derivative, the second integral also depends on $x$. Since $Q_x$ is continuous, we can differentiate under the integral sign.
$ f_x(x,y) &= P(x,b)+integral_b^y Q_x(x,v) dif v \
 &= P(x,b)+integral_b^y P_y(x,v) dif v \
 &= P(x,b)+P(x,y)-P(x,b)=P(x,y). $
The equality of cross derivatives made the middle step possible. The candidate is a potential on the rectangle.

#example("5.4",title:"A route that leaves the domain",solution:[
  The proposed corner is $(0,0)$. It is excluded, although both endpoints are allowed. Taking the vertical leg first goes through $(1,1)$ and avoids the origin. This repairs that one journey. It does not make the horizontal-first formula valid for every endpoint in the punctured plane.
])[In the plane with $(0,0)$ removed, try to go from $(1,0)$ to $(0,1)$ by moving horizontally first and vertically second. What fails? Find an allowed route.]

#activity("5.4")[Use the rectangle construction for $P=2x+y^2$, $Q=2x y+1$ with base $(0,0)$. Check the cross derivatives and recover a potential. Which term would be lost if the second integral were treated as independent of $x$ when computing $f_x$?]

Every point of an open region lies in a small rectangle contained in that region. Thus zero curl gives a potential *locally* around every point. The remaining question is whether a single potential can work on the entire domain.

#pagebreak(weak:true)
#h2[A vortex on the punctured plane]

Remove the origin and consider the velocity field
$ V(x,y)=(-y/(x^2+y^2),x/(x^2+y^2)), quad (x,y) != (0,0). $
At a point a distance $rho$ from the origin, the vector $(-y,x)$ points anticlockwise along the circle and has length $rho$. Dividing it by $rho^2$ leaves speed $1/rho$. Near the missing point the speed grows without bound.

#align(center,block(width:125mm,height:57mm,{
  for r in (12mm,24mm) {
    place(dx:32mm - r,dy:27mm - r,circle(radius:r,stroke:grey+.7pt))
    for i in range(8) {
      let a=i*calc.pi/4
      let x=32mm+r*calc.cos(a)
      let y=27mm - r*calc.sin(a)
      let l=if r==12mm {8mm} else {4mm}
      arrow((x,y),(x - l*calc.sin(a),y - l*calc.cos(a)))
    }
  }
  place(dx:31mm,dy:26mm,circle(radius:1mm,fill:white,stroke:warm+1pt))
  place(dx:66mm,dy:9mm,text(size:10pt)[Inner radius 1 · speed 1])
  place(dx:66mm,dy:21mm,text(size:10pt)[Outer radius 2 · speed $1/2$])
  place(dx:66mm,dy:34mm,text(size:9pt,fill:warm)[The centre is outside the domain.])
}))
#example("5.5",title:"Testing the vortex locally",solution:[
  Differentiate $Q=x/(x^2+y^2)$ in $x$ and $P=-y/(x^2+y^2)$ in $y$. The quotient rule gives
  $ Q_x &= (x^2+y^2-2x^2)/(x^2+y^2)^2=(y^2-x^2)/(x^2+y^2)^2, \
    P_y &= (-(x^2+y^2)+2y^2)/(x^2+y^2)^2=(y^2-x^2)/(x^2+y^2)^2. $
  The difference is zero wherever $V$ is defined. At the origin neither component is defined, so there is no curl value to report there.
])[Find the scalar curl of $V$ throughout its domain.]

#activity("5.5")[Compare $V$ with the rigid rotation $R=(-y,x)$ of Unit 1. Find both speeds at radii 1 and 2. Compute the curl of $R$. Can a picture of circular streamlines alone distinguish the fields?]

#pagebreak(weak:true)
*One lap settles the global question*

As the radius increases, a lap gets longer but the vortex becomes slower. Predict which effect wins before reading the calculation.

#example("5.6",title:"A circulation that survives every change of radius",solution:[
  Use $r(t)=(R cos t,R sin t)$ for $0 <= t <= 2 pi$. Then
  $ V(r(t)) &= (-sin(t)/R,cos(t)/R), \
    r'(t) &= (-R sin t,R cos t). $
  Their dot product is $sin^2 t+cos^2 t=1$. Hence
  $ integral.cont_C V dot dif r=integral_0^(2 pi) 1 dif t=2 pi. $
  Doubling the radius doubles the distance and halves the speed. The two effects cancel exactly.
])[Find the anticlockwise circulation of $V$ around a circle of any radius $R>0$ centred at the origin.]

The loop lies entirely in the domain and has nonzero circulation. Therefore $V$ has no global potential on the punctured plane. The fact that the *interior* contains the missing point does not invalidate the line integral. It prevents us from treating the enclosed disc as a region on which the field is smooth.

#align(center,block(width:110mm,height:33mm,{
  let pt(i)=(27mm+14mm*calc.cos(i*calc.pi/40),16mm - 14mm*calc.sin(i*calc.pi/40))
  for i in range(-40,40) {
    place(line(start:pt(i),end:pt(i+1),stroke:(if i < 0 {warm} else {ink})+1.1pt))
  }
  for y in (2mm,30mm) {
    place(dx:27mm,dy:y,polygon((1.5mm,-1mm),(-1.5mm,0mm),(1.5mm,1mm),fill:if y==2mm {ink} else {warm}))
  }
  place(dx:26mm,dy:15mm,circle(radius:1mm,stroke:grey+.8pt))
  place(dx:43mm,dy:14mm,[$A$])
  place(dx:7mm,dy:14mm,[$B$])
  place(dx:54mm,dy:7mm,text(size:9pt,fill:ink)[Upper route from $A$ to $B$])
  place(dx:54mm,dy:21mm,text(size:9pt,fill:warm)[Lower route from $A$ to $B$])
}))

#activity("5.6")[From $A=(1,0)$ to $B=(-1,0)$ follow the upper unit semicircle, then compare with a separate journey from $A$ to $B$ along the lower semicircle. Compute each integral. Which closed loop measures their difference?]

*Shrinking towards a point* The circumference $2 pi R$ tends to zero as $R$ decreases. For a field bounded in magnitude by $M$ near the origin, the absolute circulation would be at most $2 pi R M$ and would also tend to zero. Here the bound required on the circle grows like $1/R$. The missing point cannot be filled by assigning an arbitrary finite velocity there.

#pagebreak(weak:true)
*Recovering an angle on a smaller domain*

Restrict the vortex to $x>0$. Every point there has a unique angle between $-pi/2$ and $pi/2$ measured from the positive $x$-axis. Try that angle as a potential.

#example("5.7",title:"A potential that works on the right half-plane",solution:[
  Write $u=y/x$. The derivative of $arctan u$ is $1/(1+u^2)$. The chain rule gives
  $ f_x &= 1/(1+(y/x)^2) (-y/x^2) = -y/(x^2+y^2), \
    f_y &= 1/(1+(y/x)^2) 1/x = x/(x^2+y^2). $
  Thus $nabla f=V$. The integral from $(1,0)$ to $(1,1)$ along any path in this half-plane is $arctan(1)-arctan(0)=pi/4$.
])[Verify $f(x,y)=arctan(y/x)$ on $x>0$ and evaluate the integral of the vortex from $(1,0)$ to $(1,1)$ there.]

#activity("5.7")[Check the value directly along the vertical segment $r(t)=(1,t)$ for $0 <= t <= 1$. Now allow the whole punctured plane. Make one anticlockwise unit lap before taking that segment. What is the new integral?]

Why does an angle fail globally? Follow a continuous angle reading from zero around the unit circle. On returning to $(1,0)$ the accumulated angle is $2 pi$. A single-valued potential would have to return to its starting value. Any attempt to reset the angle by a full turn introduces a jump somewhere.

*Choosing a test* Start with the domain. If you can exhibit a differentiable potential on all of it, verify the gradient and use the endpoint formula. A nonzero curl rules out a smooth potential. With zero curl, check simple connectivity before using the planar theorem. When the theorem does not apply, look for an explicit potential or test a loop around the missing set.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- On an open path-connected region, a continuous field has a potential exactly when its integral is path independent, equivalently when every closed path gives zero.
- For a continuously differentiable planar field, zero curl suffices on a simply connected open region. It always gives local potentials on small rectangles inside the domain.
- The vortex has zero curl on the punctured plane but circulation $2 pi$ on an anticlockwise circle about the origin. A hole permits this failure. It does not force every field to fail.

#h2(numbered:false)[Exercises]

#prompt("5.1")[Three forward routes $U,V,W$ connect the same endpoints. Their integrals satisfy $I(U)-I(V)=0$, $I(V)-I(W)=4$ and $I(W)=2$. Find all three integrals and give a loop disproving path independence.]

#prompt("5.2")[Let $F=(2x+y,x+2y)$. Construct a potential from the base $(0,0)$ using horizontal and vertical segments. Find the integral from $(1,-1)$ to $(2,1)$ and check using the route via $(2,-1)$.]

#prompt("5.3")[For the open unit disc, the punctured unit disc and the half-plane $y>0$, decide whether the planar curl test alone guarantees a potential for every continuously differentiable field of zero curl. Explain each answer.]

#prompt("5.4")[On the punctured plane consider $H=1/(x^2+y^2) (x,y)$. Verify that $f=ln(x^2+y^2)/2$ is a global potential. Find the integral from $(1,0)$ to $(-2,0)$. Why would the direct segment be invalid?]

#prompt("5.5")[For the vortex $V$, follow $r(t)=(3 cos t,3 sin t)$ first from $t=0$ to $5 pi/2$ and then, in a separate trip, from 0 to $-3 pi/2$. Compare the endpoints and the integrals.]

#prompt("5.6")[For $F=V+(2x,2y)$ compute the anticlockwise circulation on the unit circle. Does adding this gradient restore path independence?]

#prompt("5.7")[On $y>0$ verify that $g=-arctan(x/y)$ is a potential for $V$. On the first quadrant compare it with $f=arctan(y/x)$. Why can they differ even though their gradients agree?]

#prompt("5.8")[For $F=(-y,x)$ the circulation around a circle of radius $R$ is $2 pi R^2$. Compare with $V$ after dividing each circulation by the area of the disc. Why does the second ratio give no contradiction with the local curl calculation?]
