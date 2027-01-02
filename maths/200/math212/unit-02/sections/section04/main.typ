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
#h1[Potential functions]

The robot on the tank can report its height at the start and finish of a trip, but its record of the route has been lost. We can still calculate the work of gravity. Could we do the same for a force that changes direction from place to place?

#h2[The chain rule along a path]

Imagine walking across a landscape with height $f(x,y)$. A map gives one height for each location. A recording of your walk gives one height for each instant. To pass from the map to the recording, insert your position $r(t)=(x(t),y(t))$ into the height function,
$ h(t)=f(r(t))=f(x(t),y(t)). $
The chain rule from MATH211 gives
$ h'(t) &= f_x(r(t)) x'(t)+f_y(r(t)) y'(t) \
  &= nabla f(r(t)) dot r'(t). $
The two terms account for changes in height caused by motion along the two coordinate directions. In space there is a third term $f_z(r(t)) z'(t)$. The dot product already includes it when the vectors have three components.

#example("4.1",title:"Two ways to read a climb",solution:[
  Substitution first gives $h(t)=t^2+2(1-t)$ and $h'(t)=2t-2$. Alternatively, $nabla f=(2x,2)$ and $r'=(1,-1)$. Their dot product along the path is $(2t,2) dot (1,-1)=2t-2$.

  At $t=1$ the rate is zero even though the walker is moving. The two coordinate contributions cancel at that instant.
])[Let $f(x,y)=x^2+2y$ and $r(t)=(t,1-t)$ on $[0,2]$. Differentiate the recorded height directly and check using the gradient.]

#activity("4.1")[Find the heights at $t=0,1,2$ in Example 4.1. On which part of the walk does the height decrease? What is the total signed change? How much height is gained during the uphill part alone?]

#pagebreak(weak:true)
*Reading a rate from a contour map*

At a point where the gradient and velocity are nonzero, their dot product is positive when the walker heads partly uphill and negative when the walker heads partly downhill. A path tangent to a contour has zero instantaneous rate of change of height.

#align(center,block(width:130mm,height:58mm,{
  for r in (8mm,16mm,24mm) {
    place(dx:30mm - r,dy:28mm - r,circle(radius:r,stroke:grey+.65pt))
  }
  arrow((5mm,20mm),(55mm,20mm))
  for x in (14mm,30mm,46mm) {
    place(dx:x - .8mm,dy:19.2mm,circle(radius:.8mm,fill:ink))
    arrow((x,20mm),(x+(x - 30mm)*.65,14.8mm),col:warm)
  }
  place(dx:8mm,dy:23mm,[$A$])
  place(dx:29mm,dy:23mm,[$B$])
  place(dx:48mm,dy:23mm,[$C$])
  place(dx:63mm,dy:8mm,text(fill:ink)[Walk from left to right])
  place(dx:63mm,dy:17mm,text(fill:warm)[Gradients at the marked points])
  place(dx:63mm,dy:30mm,[$A=(-2,1)$])
  place(dx:63mm,dy:37mm,[$B=(0,1)$])
  place(dx:63mm,dy:44mm,[$C=(2,1)$])
}))
#align(center,text(size:9pt)[Contours of $f=x^2+y^2$ at heights 1, 4 and 9. The path touches the inner circle.])

#example("4.2",title:"A tangent at the lowest point",solution:[
  For $r(t)=(t,1)$ the velocity is $(1,0)$. The gradient along the walk is $(2t,2)$, so the rate is $2t$. The readings at $A,B,C$ are $-4,0,4$. At $B$ the gradient points straight up the page while the walker moves to the right. The height $t^2+1$ is smallest there along this path.
])[Use the diagram to predict the signs of the height rates at the three marks. Check them for $r(t)=(t,1)$, $-2 <= t <= 2$.]

#activity("4.2")[Walk along the same line using $q(u)=(2u,1)$ for $-1 <= u <= 1$. Calculate the rate at $C$ and the total height change from $B$ to $C$. Which quantity has doubled?]

#pagebreak(weak:true)
#h2[The endpoint formula]

In Unit 1 we called $f$ a *potential* for a vector field $F$ when $F=nabla f$. Such a field is also called *conservative*. The chain rule reveals what happens when we integrate it.

Let $f$ have continuous first derivatives on an open region containing the whole piecewise smooth path $C$ from $A$ to $B$. On a smooth piece parametrised from $a$ to $b$, the fundamental theorem of calculus gives
$ integral_C nabla f dot dif r
  &= integral_a^b nabla f(r(t)) dot r'(t) dif t \
  &= integral_a^b dif/(dif t) f(r(t)) dif t \
  &= f(r(b))-f(r(a)). $
For a path with a corner at $D$, the changes on its two pieces add to
$ (f(D)-f(A))+(f(B)-f(D))=f(B)-f(A). $
Every intermediate value cancels in the same way. The *fundamental theorem for line integrals* therefore gives
$ integral_C F dot dif r=f(B)-f(A) quad "when" quad F=nabla f. $

#example("4.3",title:"A route with a missing record",solution:[
  Differentiating $f=x^2+2y$ gives exactly $F=(2x,2)$ throughout the plane. At $A$ the value is $1+6=7$ and at $B$ it is $9-2=7$. The integral is $7-7=0$. The points are different but lie on the same level curve. A zero answer does not require a closed trip.
])[For $F=(2x,2)$ calculate the integral along any piecewise smooth path from $A=(-1,3)$ to $B=(3,-1)$.]

#activity("4.3")[Insert $D=(0,0)$ between $A$ and $B$. Calculate the integral on each piece by the endpoint formula. Would the answer change if the potential were $x^2+2y+50$?]

A closed path always gives zero for a gradient field because $B=A$. A single closed path with nonzero circulation therefore rules out a potential on any region containing that path.

#pagebreak(weak:true)
*Gravity and the choice of sign*

In mathematics we have chosen $F=nabla f$. In mechanics a force is often described using a *potential energy* $U$ with $F=-nabla U$. These conventions agree when $f=-U$. The work done by the force is
$ W=f(B)-f(A)=U(A)-U(B). $
An increase in potential energy corresponds to negative work by that force.

#align(center,block(width:124mm,height:46mm,{
  for (y,z,u) in ((5,6,120),(21,3,60),(37,0,0)) {
    place(line(start:(15mm,y*1mm),end:(72mm,y*1mm),stroke:grey+.6pt))
    place(dx:0mm,dy:y*1mm - 2mm,text(size:9pt)[#z m])
    place(dx:76mm,dy:y*1mm - 2mm,text(size:9pt)[$U=#u$ J])
  }
  arrow((26mm,37mm),(26mm,5mm))
  arrow((56mm,5mm),(56mm,37mm),col:warm)
  place(dx:17mm,dy:40mm,text(size:9pt,fill:ink)[$W=-120$ J])
  place(dx:46mm,dy:40mm,text(size:9pt,fill:warm)[$W=+120$ J])
}))
#example("4.4",title:"The robot's height log",solution:[
  Take $U=20z$ joules with zero at ground level. Then $-nabla U=(0,0,-20)$ N, the weight. The work is $20(2)-20(5)=-60$ J. On the way to the highest point gravity does $40-120=-80$ J. Coming down it does $120-100=20$ J. Their sum is $-60$ J, independent of the horizontal motion.
])[A robot of weight 20 N starts at height 2 m, reaches 6 m and finishes at 5 m. Find the work of gravity using the endpoints and check by splitting the trip.]

#activity("4.4")[Use the same trip but take zero potential energy at height 3 m. Write $U$ and a mathematical potential $f$ for the weight. Find both endpoint differences and check their signs.]

The formula applies to the work of gravity alone. The robot's battery use can still depend on the route, for instance through friction or time spent operating the motor.

#pagebreak(weak:true)
#h2[Reconstructing a potential]

Suppose we are given the components $F=(P,Q)$ and want to use the endpoint formula. We need a single function $f$ satisfying *both* $f_x=P$ and $f_y=Q$.

On a rectangle, integrate $P$ with respect to $x$, holding $y$ fixed. Anything depending only on $y$ disappears on differentiation with respect to $x$. We must therefore keep an unknown function $g(y)$ where a one-variable calculation would leave a constant.

#example("4.5",title:"Recovering the missing function",solution:[
  Integrating $f_x=2x y+3$ in $x$ gives
  $ f(x,y)=x^2 y+3x+g(y). $
  Differentiate this candidate in $y$ and compare it with the second component,
  $ x^2+g'(y)=x^2+4y. $
  This leaves $g'(y)=4y$, so $g(y)=2y^2+c$. A potential is
  $ f(x,y)=x^2 y+3x+2y^2. $
  Differentiate it again in both variables. We recover $2x y+3$ and $x^2+4y$. Thus the formula works everywhere in the plane.
])[Find a potential for $F=(2x y+3,x^2+4y)$. Check both components.]

#activity("4.5")[Start instead from $f_y=x^2+4y$. Integrate with respect to $y$, keep the missing function of $x$ and recover it from $f_x$. Choose the additive constant so that $f(1,1)=0$.]

*Why the check matters* The expression $x^2 y+3x$ alone would pass the first test. Its $y$ derivative is only $x^2$, so it would miss the work contributed by $4y$ along vertical motion. Equally, adding the two separate antiderivatives would count the shared term $x^2 y$ twice.

#pagebreak(weak:true)
*Checking a second route*

A direct calculation is a useful check on a reconstructed potential. Choose a route with simple components and compare its integral with the endpoint difference. Agreement on that route checks the arithmetic. The gradient calculation is what establishes the result for all routes in the region.

#align(center,block(width:127mm,height:41mm,{
  let a=(9mm,33mm)
  let b=(61mm,7mm)
  let d=(61mm,33mm)
  arrow(a,b)
  arrow(a,d,col:warm)
  arrow(d,b,col:warm)
  place(dx:2mm,dy:33mm,[$A$])
  place(dx:63mm,dy:4mm,[$B$])
  place(dx:63mm,dy:32mm,[$D$])
  place(dx:76mm,dy:10mm,text(fill:ink)[Direct route $A B$])
  place(dx:76mm,dy:22mm,text(fill:warm)[Broken route $A D B$])
}))
#example("4.6",title:"One answer, two calculations",solution:[
  The potential from Example 4.5 gives
  $ f(2,1)-f(0,0)=4+6+2=12. $
  Along the first leg $y=0$ and $dif y=0$, so only the constant horizontal component 3 contributes. The integral is $integral_0^2 3 dif x=6$.

  Along the second leg $x=2$ and $dif x=0$. The vertical component is $4+4y$, so the integral is $integral_0^1 (4+4y) dif y=6$. The two pieces give $6+6=12$, as predicted.
])[For $F=(2x y+3,x^2+4y)$ go from $A=(0,0)$ to $B=(2,1)$. Use the potential first. Then integrate directly via $D=(2,0)$.]

#activity("4.6")[Verify the result on the direct segment $r(t)=(2t,t)$ for $0 <= t <= 1$. Write out the dot product before integrating. What is the circulation if you return via $D$?]

#pagebreak(weak:true)
*Reconstruction in three dimensions*

For $F=(P,Q,R)$, integrating $P$ with respect to $x$ leaves a function of *two* variables, $g(y,z)$. Matching the second component determines its $y$ dependence. The third component then determines the remaining function of $z$.

#example("4.7",title:"Following the variables",solution:[
  Integrate $f_x=y z+2x$ to get $f=x y z+x^2+g(y,z)$. Differentiate in $y$. Matching $Q$ gives
  $ x z+g_y=x z+2y, quad "so" quad g=y^2+h(z). $
  Finally $f_z=x y+h'(z)$ must equal $x y+3z^2$. Hence $h(z)=z^3+c$. We obtain
  $ f=x y z+x^2+y^2+z^3+c. $
  Its gradient gives the specified field. With $c=0$, the values at $(0,0,0)$ and $(1,2,1)$ are 0 and $2+1+4+1=8$. The integral is 8.
])[Recover a potential for $F=(y z+2x,x z+2y,x y+3z^2)$ and integrate from the origin to $(1,2,1)$.]

#activity("4.7")[Replace the third component by $x y+3z^2+x$. Try to complete the reconstruction. Explain precisely where it fails. Check your conclusion by comparing $P_z$ and $R_x$.]

*Recognising an obstruction* If the first two components leave only $h(z)$, its derivative cannot depend on $x$ or $y$. An impossible equation at this step is useful evidence. For a continuously differentiable field, a nonzero curl anywhere rules out a potential on the whole region. The reverse implication needs care. In Section 5 we will see why the shape of the domain matters.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- If $F=nabla f$, the chain rule gives $F(r(t)) dot r'(t)=dif/(dif t) f(r(t))$.
- On a piecewise smooth path in the potential's domain, the integral equals $f(B)-f(A)$. For a force $F=-nabla U$ the work is $U(A)-U(B)$.
- Reconstruct a potential one component at a time. Retain functions of the other variables and verify the complete gradient.
- A closed path with nonzero circulation rules out a potential on a region containing that path.

#h2(numbered:false)[Exercises]

#prompt("4.1")[Let $f=x y+y^2$ and $r(t)=(t^2,1-t)$ on $[0,1]$. Compute the derivative of $f(r(t))$ directly and by the chain rule. Integrate the result and check the endpoint difference.]

#prompt("4.2")[A field has potential $f=x^2-y^2$. Find its integral from $(1,0)$ to $(0,2)$ along any smooth path. Check directly using the two segments through the origin.]

#prompt("4.3")[A probe of weight 12 N moves from height 4 m to 9 m and then to 1 m. Calculate the work of gravity on each leg and the change in potential energy over the full trip.]

#prompt("4.4")[Recover a potential for $(3x^2+2y,2x+cos y)$ with $f(0,0)=5$. Find the integral from $(0,0)$ to $(1,pi/2)$.]

#prompt("4.5")[For $F=(2x y+y^2,x^2+2x y)$ find a potential. Check the integral from $(0,0)$ to $(1,1)$ by direct integration along $r(t)=(t,t^2)$.]

#prompt("4.6")[Find a potential for $(y z,x z+1,x y+2z)$. Use it to integrate along $r(t)=(cos t,sin t,t)$ for $0 <= t <= 2 pi$. Is this path closed?]

#prompt("4.7")[For which real $k$ can $(k y+2x,3x+4y)$ have a potential on the plane? Construct one when possible. For other values compute the anticlockwise circulation around the unit square.]

#prompt("4.8")[For $f=x^2+y^2$, compare the integral of $nabla f dot dif r$ with the integral of $norm(nabla f) dif s$ along the upper unit semicircle from $(1,0)$ to $(-1,0)$. Explain which integral the endpoint formula evaluates.]
