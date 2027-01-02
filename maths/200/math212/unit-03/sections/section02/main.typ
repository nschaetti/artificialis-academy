#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let ink = rgb("#583B83")
#let warm = rgb("#b14426")
#let grey = rgb("#a7a1b5")
#let draw-arrow(p,q,col:ink) = {
  let dx = q.at(0) - p.at(0)
  let dy = q.at(1) - p.at(1)
  place(line(start:p,end:q,stroke:col+.85pt))
  place(dx:p.at(0)+.62*dx,dy:p.at(1)+.62*dy,rotate(calc.atan2(dx/1mm,dy/1mm),origin:top+left,
    polygon((-2.4mm,-1.1mm),(0mm,0mm),(-2.4mm,1.1mm),fill:col)))
}
#h1[Tangents and orientation]

A robot guides a probe over a panel. Can it move in any direction along the panel? Which way should its camera point to look straight at it?

#h2[Rank and regularity]

At a pair $(u_0,v_0)$ of a continuously differentiable patch $r$, move each control separately at unit speed. The velocities $r_u$ and $r_v$ form the columns of the derivative matrix,
$ D r=mat(x_u,x_v;y_u,y_v;z_u,z_v). $
The *rank* is the maximum number of linearly independent columns.

#align(center,block(width:140mm,height:34mm,{
  draw-arrow((29mm,15mm),(53mm,7mm))
  draw-arrow((29mm,15mm),(14mm,20mm),col:warm)
  place(dx:86mm,dy:1mm,polygon((0mm,17mm),(27mm,22mm),(46mm,5mm),(19mm,0mm),fill:rgb("#eeeaf6")))
  draw-arrow((99mm,15mm),(126mm,20mm))
  draw-arrow((99mm,15mm),(114mm,1.6mm),col:warm)
  place(dx:15mm,dy:26mm,[Rank 1. A line])
  place(dx:88mm,dy:26mm,[Rank 2. A plane])
}))

At rank 2 the pair is *regular*. The cross product from Unit 1 gives a quick test,
$ "rank"(D r)=2 quad arrow.l.r.double quad r_u times r_v != bold(0). $
At rank 1 both velocities lie on a single line, with at least one nonzero. At rank 0 both vanish.

#example("2.1",title:"Two working controls, one direction",solution:[
  Both derivatives are $(1,1,0)$. Their cross product vanishes and the rank is 1. Every output has the form $(s,s,0)$ with $s=u+v$. Increasing one input while decreasing the other by the same amount leaves the probe still.
])[Return to $r(u,v)=(u+v,u+v,0)$ from Section 1. What can the probe reach if both parameters range over the real numbers?]

#activity("2.1")[Find the rank of $r(u,v)=(u+v,u-v,0)$. Can you reach $(3,1,0)$?]

#pagebreak(weak:true)
*What the rank test tells us*

Rank describes motion to first order at one address. Coverage describes the whole image. We can separate these questions by returning to the cylinder
$ r(u,v)=(2 cos u,2 sin u,v). $
At $u=0$ and $u=2 pi$ the descriptions meet. Do the two controls become dependent there?

#example("2.2",title:"Testing a seam",solution:[
  The first velocity is $(-2 sin u,2 cos u,0)$ and the second is $(0,0,1)$. Taking the cross product in that order gives
  $ r_u times r_v=(2 cos u,2 sin u,0). $
  Its length is 2 at every angle. In particular both descriptions of the seam give $(2,0,0)$, so both have rank 2. A second turn would repeat every point while preserving rank 2 everywhere.
])[Test regularity on the cylinder, including the two ends of the interval $0 <= u <= 2 pi$. Use the same formula extended slightly beyond the interval to take derivatives at the ends.]

On the sphere in Section 1 the situation was different. At the north pole the longitude velocity vanished while the colatitude velocity had length $R$. The rank there was 1. The graph patch at the same pole had two independent velocities and rank 2. This is why a failed rank test calls for a closer look at the chosen coordinates.

#activity("2.2")[Take $s(u,v)=(u,v^3,0)$ for all real $u,v$. Find its rank on and off $v=0$. Can you reach every point of the horizontal plane exactly once? Give a regular patch for the same plane.]

*How can a control stop working at one instant?* Imagine moving the second control of Activity 2.2 from 0 to 0.1. The second spatial coordinate changes by just 0.001. Halving the input step divides this change by eight. The ratio of output change to input change tends to zero even though every nonzero step moves the probe.

#pagebreak(weak:true)
#h2[The tangent plane]

Let the controls follow differentiable functions $u(t)$ and $v(t)$. The probe follows the curve $c(t)=r(u(t),v(t))$. By the chain rule,
$ c'(t)=u'(t) r_u+v'(t) r_v. $
The two control speeds are the coefficients of the coordinate velocities. At an interior pair we can realise any coefficients $a,b$ by choosing $u=u_0+a t$ and $v=v_0+b t$ for sufficiently small $t$.

Suppose the pair is regular and write $P=r(u_0,v_0)$. The possible velocities span a plane through the origin. Move that plane to $P$ to obtain the *tangent plane* of this patch at $P$. Its points $X=(x,y,z)$ satisfy
$ X=P+a r_u+b r_v, quad a,b in RR. $
A *normal vector* is any nonzero vector perpendicular to the plane. One convenient choice is $N=r_u times r_v$. Taking the dot product with $X-P$ removes both coefficients and gives the equivalent equation
$ N dot (X-P)=0. $

#example("2.3",title:"A flat inspection plate against a tank",solution:[
  Choose $u=pi/2$ and $v=1$. Then $r_u=(-2,0,0)$ and $r_v=(0,0,1)$. The plate can extend horizontally along the $x$ direction and vertically along the $z$ direction.

  Their cross product is $(0,2,0)$. The equation is $2(y-2)=0$, or $y=2$. Substitution confirms that the plate passes through $(0,2,1)$.
])[Find the tangent plane to the cylindrical wall of Example 2.2 at $(0,2,1)$.]

#activity("2.3")[At that point let $u'=3$ and $v'=-1$. Find the probe velocity. Could it have velocity $(1,1,0)$ there? Find the tangent plane at $(2,0,1)$ instead.]

*Point or direction?* A velocity parallel to the plate has second component zero. A point on the plate has second coordinate 2. Writing $N dot X=0$ would put the plate through the origin. Subtracting $P$ in the plane equation preserves its position.

#pagebreak(weak:true)
*The tangent plane of a graph*

For a differentiable graph $z=f(x,y)$ start with $r(u,v)=(u,v,f(u,v))$. The first two components of $r_u=(1,0,f_x)$ and $r_v=(0,1,f_y)$ ensure independence. Their cross product is
$ N=(-f_x,-f_y,1). $
The last component is positive, so this normal points upwards. Substituting into the plane equation at $(x_0,y_0,z_0)$ gives
$ z=z_0+f_x(x_0,y_0)(x-x_0)+f_y(x_0,y_0)(y-y_0). $
This is the linear approximation from MATH211. In a vertical slice it reduces to a tangent line.

#align(center,block(width:138mm,height:40mm,{
  place(line(start:(5mm,35mm),end:(80mm,35mm),stroke:grey+.6pt))
  place(line(start:(20mm,37mm),end:(20mm,1mm),stroke:grey+.6pt))
  let pt(x)=(20mm+26mm*x,35mm - 7mm*x*x)
  place(curve(curve.move(pt(-.5)),..range(1,61).map(i=>curve.line(pt(-.5+i/24))),stroke:ink+1pt))
  place(line(start:(33mm,35mm),end:(72mm,14mm),stroke:warm+1pt))
  place(dx:45mm,dy:27mm,circle(radius:1mm,fill:black))
  place(dx:44mm,dy:30mm,[$P$])
  place(dx:84mm,dy:4mm,text(fill:ink)[Slice $y=0$ of the bowl])
  place(dx:84mm,dy:11mm,text(fill:ink)[$z=x^2$])
  place(dx:84mm,dy:22mm,text(fill:warm)[Slice of the plane])
  place(dx:84mm,dy:29mm,text(fill:warm)[$z=2x-1$])
}))

#example("2.4",title:"How close is the plate?",solution:[
  At $(1,0)$ the derivatives of $f=x^2+y^2$ are 2 and 0. The upward normal is $(-2,0,1)$ and the plane is $z=1+2(x-1)=2x-1$. At $(1.1,0)$ the plate predicts $1.2$. The actual height is $1.21$, a difference of $0.01$.
])[Find the tangent plane of the bowl $z=x^2+y^2$ at $P=(1,0,1)$. Estimate the height at $(1.1,0)$ and check it.]

#activity("2.4")[At $(1+h,k)$ subtract the predicted height from the actual height. What happens to the difference if both steps are halved? Does this plane ever lie above the bowl?]

#pagebreak(weak:true)
#h2[Consistent normals]

A camera looking straight at the panel could be on either side. The tangent plane alone cannot tell us which side faces the camera. At a regular pair the two *unit normals* are
$ n=(r_u times r_v)/norm(r_u times r_v) quad "and" quad -n. $
Dividing by the length keeps the direction and gives a vector of length 1. A unit vector is useful because the dot product of a velocity with it gives the signed speed in that direction.

Choosing an *orientation* means choosing a unit normal continuously over the surface. On a connected regular patch a continuous choice at one point fixes the side everywhere. A sudden switch from $n$ to $-n$ would break continuity.

#example("2.5",title:"A camera above the bowl",solution:[
  From Example 2.4 the upward normal at $P$ is $(-2,0,1)$, of length $sqrt(5)$. Choose
  $ n=(-2,0,1)/sqrt(5). $
  The camera position is $P+2n=(1-4/sqrt(5),0,1+2/sqrt(5))$. Its viewing direction back towards $P$ is $-n$. The camera is above the tangent plane even though its horizontal coordinate is smaller than that of $P$.
])[A camera must sit two units from $P=(1,0,1)$ along the upward normal to $z=x^2+y^2$. Where should it be placed? Which way should it look?]

#activity("2.5")[For the graph $z=x y$ find the upward unit normal at $(2,-1,-2)$. Check that it is perpendicular to both coordinate velocities. Which direction would a camera on the lower side look to face the point?]

*Can the choice always be made?* For a graph the last component of $(-f_x,-f_y,1)$ stays positive. On a more general surface the upward direction may cease to be useful. On a sphere every normal at the equator is horizontal. We need a way of recognising the same side even when the normal turns.

#pagebreak(weak:true)
*Comparing two descriptions on an overlap*

Suppose two teams survey the same cylindrical wall. One records angle first and height second. The other records height first. They calculate normals from the same formula, taking the first coordinate velocity crossed with the second. Should their answers agree?

#example("2.6",title:"The order of the controls",solution:[
  For $r$ the first velocity is $(-2 sin u,2 cos u,0)$ and the second is $(0,0,1)$. Example 2.2 gave the unit normal $(cos u,sin u,0)$.

  For $s$ the first velocity is $(0,0,1)$ and the second is $(-2 sin b,2 cos b,0)$. Their cross product is $(-2 cos b,-2 sin b,0)$. At $a=v$, $b=u$ the two normalised answers are opposites.

  The vector from the axis to the point is $(2 cos u,2 sin u,0)$. Its dot product with the first unit normal is 2, so the first points outwards. Negate the second team's answer to match it.
])[Compare the patches $r(u,v)=(2 cos u,2 sin u,v)$ and $s(a,b)=(2 cos b,2 sin b,a)$ at the same physical point. Which order gives the outward normal directly?]

*An overlap check* At a common smooth point, both patches have the same tangent plane. Their unit normals are either equal or opposite, so their dot product is either $1$ or $-1$. On a connected overlap this continuous quantity cannot jump between those values. One comparison suffices on each connected piece of the overlap.

#activity("2.6")[A third team uses $q(a,b)=(2 cos a,-2 sin a,b)$. Its first input is still an angle. Calculate the unit normal from $q_a times q_b$ at $a=pi/2$. Compare it with the outward normal at the same point. What caused the sign change this time?]

*Following a normal around a loop* On the cylinder the outward normal turns through a full revolution and returns to its starting value. If following a continuous normal round a loop forces it to return reversed, the surface admits no global orientation. A paper strip joined after a half-twist gives a physical model. Trace the centre line of this Möbius strip with a finger, keeping contact with the paper throughout one circuit.

#pagebreak(weak:true)
*Outward normals on a capped cylinder*

Consider the solid $x^2+y^2<=4$, $0<=z<=3$. The boundary has three smooth pieces. At a point inside a face, take a small step in the proposed normal direction. If the step enters the solid, reverse the arrow.

#align(center,block(width:142mm,height:54mm,{
  place(dx:18mm,dy:14mm,rect(width:44mm,height:26mm,fill:rgb("#eeeaf6"),stroke:ink+.85pt))
  draw-arrow((40mm,14mm),(40mm,1mm),col:warm)
  draw-arrow((40mm,40mm),(40mm,53mm),col:warm)
  draw-arrow((18mm,27mm),(4mm,27mm),col:warm)
  draw-arrow((62mm,27mm),(76mm,27mm),col:warm)
  place(dx:33mm,dy:24mm,[$y=0$])
  place(dx:83mm,dy:6mm,[Top. Increase $z$])
  place(dx:83mm,dy:24mm,[Wall. Increase the radius])
  place(dx:83mm,dy:42mm,[Base. Decrease $z$])
}))

#example("2.7",title:"One solid, three choices",solution:[
  On the wall use the unit radial vector $(x/2,y/2,0)$. A step of length $epsilon>0$ along it increases the radius from 2 to $2+epsilon$.

  For the caps take $c(u,v)=(u,v,h)$ on $u^2+v^2<=4$, with $h=3$ or $h=0$. The cross product is $(0,0,1)$ on both. At the top a step upwards takes us above 3, as required. At the base a small upward step enters the solid, so use $(0,0,-1)$ there.
])[Choose outward unit normals on the wall, lid and base. Do the same parameter orders work for the two caps?]

#activity("2.7")[Drill a vertical hole of radius 1 along the axis, leaving $1<=x^2+y^2<=4$. Which way does the outward normal point at $(1,0,2)$? Give a formula for the entire inner wall and check it with a small step.]

*At the rims* The lid and wall meet at a sharp edge. At $(2,0,3)$ the limiting normals are $(0,0,1)$ and $(1,0,0)$. There is no single tangent plane there. We treat the faces separately, using the same outward convention on each.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- At a regular pair the derivative has rank 2. The vector $N=r_u times r_v$ is nonzero and perpendicular to both coordinate velocities.
- The chain rule gives every path velocity as a linear combination of those velocities. The tangent plane at $P$ has equation $N dot (X-P)=0$.
- For $z=f(x,y)$ an upward normal is $(-f_x,-f_y,1)$. Divide by its length when a unit normal is needed.
- Compare normal directions at the same point on overlapping patches. On the boundary of a solid, use a small outward step to check each smooth face.

#h2(numbered:false)[Exercises]

#prompt("2.1")[For $r(u,v)=(u+v,2u-v,3v)$ find the rank and the point at $(1,2)$. If $u'=2$ and $v'=-1$, find the velocity and check that it is perpendicular to the cross product.]

#prompt("2.2")[Classify the rank of $s(u,v)=(u^2,v^2,u v)$ at all pairs. Does $s(1,2)=s(-1,-2)$ force either pair to be singular?]

#prompt("2.3")[Find the tangent plane and the upward unit normal to $z=x^2-x y+2y^2$ at $(1,1,2)$. Estimate the height at $(1.02,0.99)$.]

#prompt("2.4")[The patch $r(u,v)=(u cos v,u sin v,v)$ describes a helicoid. Find its tangent plane at $(u,v)=(0,pi/2)$. Is the axis a line of singularities?]

#prompt("2.5")[For the upper hemisphere $z=sqrt(9-x^2-y^2)$ find the outward unit normal at $(1,2,2)$ using the graph. Check using the radius vector. Why does the graph calculation fail at $(3,0,0)$?]

#prompt("2.6")[Two patches are $r(u,v)=(u,v,u+2v)$ and $s(a,b)=(a+b,a-b,3a-b)$. Compare their cross products. Do the induced orientations agree? Give the common tangent plane at the origin.]

#prompt("2.7")[A closed cylinder has axis along $x$ and occupies $-1<=x<=5$, $y^2+z^2<=9$. Find the outward unit normals on all three faces. Check the wall at $(2,0,-3)$.]

#prompt("2.8")[A hollow ball occupies $1<=x^2+y^2+z^2<=9$. Give the outward unit normal on each boundary component. At $(0,0,1)$ find the tangent plane and explain why the upward normal is inappropriate.]
