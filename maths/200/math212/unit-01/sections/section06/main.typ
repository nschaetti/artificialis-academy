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
#h1[Divergence]

Release four beads at the corners of a tiny square in each tank from Section 5. In the rotating tank the square turns. In the radial flow it grows. How could a set of fixed sensors detect that difference without following the beads?

#h2[Local flux balance]

Draw a rectangle on a transparent sheet and hold it still above the flow. Imagine counting how much fluid crosses each edge per second. We first work in a two-dimensional model, so we measure area per second. Multiplying by a constant layer thickness gives volume per second if the same motion occurs throughout that thickness.

At a straight edge let $n$ be the outward unit normal. For velocity $F$ the *outward normal component* is $F dot n$. It is positive for outflow and negative for inflow. Motion along the edge contributes zero.

#align(center,block(width:122mm,height:44mm,{
  place(dx:37mm,dy:10mm,rect(width:48mm,height:23mm,fill:rgb("#f2eef8"),stroke:ink+.8pt))
  for y in (15mm,21.5mm,28mm) {
    arrow((31mm,y),(43mm,y))
    arrow((73mm,y),(97mm,y))
  }
  arrow((37mm,18mm),(23mm,18mm),col:warm)
  arrow((85mm,18mm),(99mm,18mm),col:warm)
  arrow((61mm,10mm),(61mm,2mm),col:warm)
  arrow((61mm,33mm),(61mm,41mm),col:warm)
  place(dx:8mm,dy:16mm,text(size:9pt)[$(-1,0)$])
  place(dx:101mm,dy:16mm,text(size:9pt)[$(1,0)$])
  place(dx:64mm,dy:1mm,text(size:9pt)[$(0,1)$])
  place(dx:64mm,dy:37mm,text(size:9pt)[$(0,-1)$])
  place(dx:50mm,dy:19mm,text(size:9pt)[Fixed box])
}))
#align(center,text(size:9pt)[Purple arrows show velocity. Orange arrows mark outward normals.])

When the normal component is constant on an edge of length $ell$, its *outward flux* is $(F dot n) ell$. In a short time $Delta t$ the fluid sweeps out a strip of signed width approximately $(F dot n) Delta t$. Multiplying by the edge length and dividing by $Delta t$ explains the formula.

#example("6.1",title:"Two gates",solution:[
  The left normal points west, so the left flux is $-1 times 3=-3$ m²/s. The right flux is $2 times 3=6$ m²/s. No fluid crosses the horizontal edges. The net outward flux is $-3+6=3$ m²/s.
])[Both vertical edges are 3 m long. Water flows east at 1 m/s on the left and 2 m/s on the right. The flow is horizontal throughout. Find the total signed outward flux.]

#pagebreak(weak:true)
#activity("6.1")[Suppose instead that both gates carry water east at 5 m/s. Find the two signed fluxes and their sum. How much area passes through the right gate in four seconds?]

*From four measurements to a derivative*

Let $F=(P,Q)$ have continuous first derivatives near $(x,y)$. Centre a rectangle of width $h$ and height $k$ there. If the velocity varies along an edge, add the contributions of short pieces. In the limit this gives an ordinary integral along that edge.

At height $v$, the outward contributions on the right and left have opposite signs. Their combined flux is
$ Phi_x=integral_(y-k/2)^(y+k/2) (P(x+h/2,v)-P(x-h/2,v)) dif v. $
Divide by the area $h k$. We now have the average over the height of a difference quotient in $x$. By the mean value theorem the quotient equals $P_x$ somewhere between the two sides at that height. As both dimensions shrink, continuity forces these values towards $P_x(x,y)$.

The top and bottom give $Q_y(x,y)$ in the same way. Writing $Phi$ for the net outward flux across all four edges, we obtain the *divergence*
$ "div" F(x,y) = lim_((h,k) -> (0,0)) Phi/(h k)
 = (partial P)/(partial x)+(partial Q)/(partial y). $
We also write $nabla dot F$. For a velocity in metres per second, dividing m²/s by m² leaves inverse seconds. Divergence measures a local rate per unit area.

#example("6.2",title:"A box of any size",solution:[
  The horizontal velocity increases by $2h$ from left to right. The two vertical sides contribute $2h k$. The vertical velocity drops by $k$ from bottom to top, contributing $-k h$. The total is $h k$, so the rate per unit area is 1. Differentiation gives $2-1=1$ as well.
])[For $F(x,y)=(2x,-y)$ calculate the outward flux for a rectangle of width $h$ and height $k$ centred at any point. Check the result using derivatives.]

#activity("6.2")[Replace $F$ by $(2x+7,-y+4)$. Which individual fluxes change? Explain why the total stays the same.]

#pagebreak(weak:true)
*Adding a third pair of faces*

In three dimensions the fluid crosses faces. A flat face of area $A$ with constant normal velocity contributes $(F dot n)A$ in volume per unit time. Divide the net outward flux by the box volume. A pair of faces perpendicular to the $z$-axis now contributes a third derivative. For $F=(P,Q,R)$,
$ nabla dot F=(partial P)/(partial x)+(partial Q)/(partial y)+(partial R)/(partial z). $
Each component is differentiated along its own axis. For instance, if the eastward velocity varies with height, that variation alone does not create an imbalance between the east and west faces at a given height.

Recall the Jacobian from MATH211. Its rows are the gradients of the components of $F$. Divergence is the sum of its diagonal entries, called the *trace* of the matrix. Here the word trace has a different meaning from the set of points visited by a curve.

#example("6.3",title:"What a horizontal slice misses",solution:[
  The horizontal terms give $1+1=2$. The vertical term gives $-2$, so the full divergence is zero. To check, consider a cube of side $h$ centred at the origin. The two $x$ faces together contribute $h^3$, as do the two $y$ faces. The flow enters through both horizontal faces, contributing $-2h^3$ in total. The six contributions balance.
])[A three-dimensional flow is $F=(x,y,-2z)$. A camera sees only the horizontal components. Compare the divergence calculated from its two-dimensional picture with the full result.]

#activity("6.3")[A second flow is $V=(-y,x,b)$, where $b$ is constant, as in the helical motion of Section 5. Write its Jacobian and find its divergence. What changes if $b$ is replaced by $3z$?]

A horizontal image can show particles spreading apart even in an incompressible three-dimensional flow. To interpret the image we need to know what the fluid is doing above and below the observed plane.

#pagebreak(weak:true)
#h2[Sources, sinks and local expansion]

A positive divergence means a small box has more outward than inward flux per unit area in the limit. We say the field is locally *source-like*. Negative divergence indicates *sink-like* behaviour. Zero divergence means these contributions balance to first order.

#let patch(kind,title) = block(width:43mm,height:45mm,{
  let p(x,y)=(21mm+7mm*x,20mm - 7mm*y)
  place(dx:14mm,dy:13mm,rect(width:14mm,height:14mm,fill:rgb("#f1edf7"),stroke:grey+.5pt))
  for (x,y) in ((1,0),(0,1),(-1,0),(0,-1),(1,1),(-1,1),(1,-1),(-1,-1)) {
    let (u,v)=if kind==0 {(-y,x)} else {(kind*x,kind*y)}
    arrow(p(x,y),p(x+.75*u,y+.75*v),col:if kind==0 {ink} else {warm})
  }
  place(dx:20.4mm,dy:19.4mm,circle(radius:.6mm,fill:ink))
  place(bottom+center,text(size:9pt,title))
})
#align(center,grid(columns:3,gutter:2mm,patch(1,[$(x,y)$]),patch(-1,[$(-x,-y)$]),patch(0,[$(-y,x)$])))
#align(center,text(size:9pt)[The three velocities vanish at the centre. Their spatial derivatives differ.])

#example("6.4",title:"Three stationary centres",solution:[
  For $G=(x,y)$ the divergence is $1+1=2$. For $-G$ it is $-1-1=-2$. For $F=(-y,x)$ the result is $0+0=0$. All three velocities are zero at the origin, yet nearby beads move apart, move together or rotate. A single velocity reading cannot measure divergence.
])[Find the divergence at the centre of each plot. Would a bead released exactly at the centre distinguish the three flows?]

#activity("6.4")[For $W=(x^2,-y)$ find the regions of positive, negative and zero divergence. At $(1/2,1)$ calculate both velocity and divergence. Must a point of zero divergence be stationary?]

*Interpreting the word source* The meaning depends on the field. For a velocity field, positive divergence describes expansion of a small moving parcel. The same mass can occupy a larger volume at lower density. We would need information about density and mass transport to conclude that matter was being added.

#pagebreak(weak:true)
*From a fixed box to moving beads*

So far our sensors have stayed in place. Follow a small patch of fluid instead. For the linear expansion $F=(a x,b y)$, a particle starting at $(x_0,y_0)$ has position
$ r(t)=(x_0 e^(a t),y_0 e^(b t)). $
Differentiate to verify $r'=F(r)$. Every horizontal separation is multiplied by $e^(a t)$ and every vertical separation by $e^(b t)$. A rectangle with sides parallel to the axes and initial area $A_0$ therefore has
$ A(t)=A_0 e^((a+b)t), quad A'(t)/A(t)=a+b=nabla dot F. $
The divergence gives the instantaneous fractional rate of change. The actual area change per second also depends on the current area.

#example("6.5",title:"An expanding patch",solution:[
  The area is $A(t)=6e^(0.3t)$ m². Initially $A'(0)=0.3 times 6=1.8$ m²/s. After one second the area is $6e^0.3 approx 8.10$ m². Multiplying 6 by 1.3 would give 7.8 m². That linear estimate keeps the initial rate fixed while the patch grows.
])[A patch of area 6 m² moves in $F=(0.2x,0.1y)$ with time in seconds. Find its initial area growth rate and its area one second later. Why does the area increase by more than 30 percent?]

#activity("6.5")[A rectangle of width 3 and height 2 moves in $F=(x,-y)$ with sides parallel to the axes. Find its width, height and area at $t=ln 2$. Which distances have changed?]

*Why the same idea works locally* Near a particle the Jacobian $J$ describes relative velocities. Over a short time $h$ two tiny edge vectors are transformed, to first order, by $I+h J$. In two dimensions,
$ det mat(1+h P_x,h P_y;h Q_x,1+h Q_y)
=1+h(P_x+Q_y)+h^2 det J. $
The coefficient of $h$ is the divergence. This explains why it measures the local fractional change of area even when the edges tilt. In three dimensions the same argument uses the volume of a tiny parallelepiped.

#pagebreak(weak:true)
#h2[Incompressible flow]

A smooth velocity field is *incompressible* when fluid parcels preserve volume, or area in our two-dimensional model. The local condition is $nabla dot F=0$ throughout the domain. For time-dependent motion the condition must hold at each instant.

Consider a horizontal flow whose upper layers move faster than its lower layers. We can build this *shear flow* by taking $F(x,y)=(k y,0)$. Since $P$ depends only on $y$ and $Q$ is zero, both terms in the divergence vanish.

#let shear(t) = block(width:65mm,height:48mm,{
  let p(x,y)=(24mm - 17mm*t + 17mm*(x+t*y),37mm - 17mm*y)
  for y in (0,.5,1,1.5,2) {
    place(line(start:p(0,y),end:p(1,y),stroke:grey+.5pt))
  }
  for x in (0,.5,1) {
    place(line(start:p(x,0),end:p(x,2),stroke:grey+.5pt))
  }
  place(polygon(p(0,0),p(1,0),p(1,2),p(0,2),stroke:ink+1pt,fill:none))
  for y in (0,1,2) {
    let q=p(.5,y)
    place(dx:q.at(0) - .8mm,dy:q.at(1) - .8mm,circle(radius:.8mm,fill:warm))
  }
  place(bottom+center,text(size:9pt)[$t=#t$])
})
#align(center,grid(columns:2,shear(0),shear(1)))
#align(center,text(size:9pt)[A material grid in $F=(y,0)$. Orange dots follow three marked particles.])

#example("6.6",title:"A right angle disappears",solution:[
  Since $y'=0$, a particle keeps its initial height $y_0$. Thus $x'=y_0$ and $x=x_0+t y_0$. After one second the lower edge is unchanged and the upper edge has shifted 2 units to the right. The two edges from the lower left corner are $(1,0)$ and $(2,2)$. Their determinant is 2, the original area. Their dot product is 2, so the original right angle has gone.
])[Follow the rectangle $0 <= x <= 1$, $0 <= y <= 2$ for one second in $F=(y,0)$. Check both area and angle at its lower left corner.]

#activity("6.6")[Construct a horizontal linear shear with the bottom edge fixed and the top edge displaced 3 units to the left after two seconds. Verify zero divergence and check the new area.]

#pagebreak(weak:true)
*Building a field that balances*

Suppose measurements give just the horizontal velocity $P(x,y)$. Can we complete the field to make it incompressible? We need
$ (partial Q)/(partial y) = - (partial P)/(partial x). $
Integrate with respect to $y$, treating $x$ as fixed. The constant of integration may depend on $x$ because any function of $x$ disappears when we differentiate with respect to $y$.

#example("6.7",title:"Reconstructing a missing component",solution:[
  Since $P_x=2x$, we require $Q_y=-2x$. Integration gives $Q=-2x y+g(x)$. On the lower wall the normal component must vanish. Thus $Q(x,0)=g(x)=0$ and we get
  $ F(x,y)=(x^2+y,-2x y). $
  The check is $2x-2x=0$. At the wall the remaining horizontal component is $x^2$. The fluid may slide along the wall.
])[The measured component is $P=x^2+y$ above a straight impermeable wall at $y=0$. Find the vertical velocity required for incompressibility. Assume only that no fluid crosses the wall.]

#activity("6.7")[Keep the same horizontal component. Could there also be an impermeable upper wall at $y=1$ along the whole interval $0 < x < 1$? Check the computed velocity. Explain the result using the difference between $Q(x,1)$ and $Q(x,0)$.]

*Two different questions about motion*

The rotating field $(-y,x)$ and the uniform field $(1,0)$ both have zero divergence. In the first, a short line joining two neighbouring beads turns. In the second, it translates without turning. A measurement of local expansion alone cannot distinguish these motions.

Section 7 will introduce curl. Keep the shear example in mind. Its streamlines are straight, yet a small paddle wheel spanning different heights has its two ends carried at different speeds.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- Outward flux uses the normal component and the size of an edge or face. Inflow contributes negatively.
- Divergence is the limiting net outward flux per unit area in the plane or per unit volume in space. Compute it by summing the diagonal entries of the Jacobian.
- For a velocity field, divergence gives the local fractional rate of expansion. Zero divergence allows translation, rotation and changes of shape.

#h2(numbered:false)[Exercises]

#prompt("6.1")[A rectangle is 4 m wide and 2 m high. The horizontal component is 3 m/s at the left and 5 m/s at the right. The vertical component is 1 m/s at the bottom and $-1$ m/s at the top. Values are constant along each specified edge. Find all four signed fluxes and the net flux per unit area.]

#prompt("6.2")[For $F=(x^3,y^2)$ take a square of side $h$ centred at $(1,0)$. Find the exact net flux divided by area as a function of $h$. Compare the limit with the divergence at the centre.]

#prompt("6.3")[Find the divergence of $(x y,y z,z x)$ in space. Describe where it vanishes and give a point there with nonzero velocity.]

#prompt("6.4")[For $F=(2x+3y,4x-y)$ write the Jacobian. Find the initial area growth rate of a patch of area 5. Which matrix entries affect the divergence?]

#prompt("6.5")[A rectangular patch moves in $(2x,-3y)$. Find its area as a function of time and the time needed to halve it. Does every side shrink if the edges start parallel to the axes?]

#prompt("6.6")[Construct a vertical shear $(0,Q(x))$ that fixes the line $x=0$ and carries $(2,1)$ to $(2,7)$ in 3 seconds. Give two different choices. Verify both.]

#prompt("6.7")[An incompressible field has $P=sin(x) cos(y)$ and $Q(x,0)=x$. Recover $Q$ and check both conditions.]

#prompt("6.8")[A colleague observes zero net flux across the boundary of $[-1,1] times [-1,1]$ and concludes that the velocity is incompressible everywhere inside. Test the claim with $F=(x^2,0)$. What would measurements on the right half show?]
