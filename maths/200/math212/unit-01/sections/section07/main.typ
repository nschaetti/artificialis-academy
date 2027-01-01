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
    polygon((-2.3mm,-.68mm),(0mm,0mm),(-2.3mm,.68mm),fill:col)))
}
#h1[Curl]

In the shear flow of Section 6 every moving particle travels along a straight line. Put a small paddle wheel into the flow with its axle vertical. The upper blade in a plan view is carried further to the right than the lower blade. Which way would you expect the wheel to turn?

#h2[Local circulation]

Choose a rectangular circuit and walk around it anticlockwise as seen from above. At each point ask how strongly the fluid moves *along* your direction of travel. If $T$ is the unit vector pointing along an edge, the answer is $F dot T$. In Section 6 we used the outward normal to measure flow across the edge. Here we use the tangent.

#align(center,block(width:114mm,height:46mm,{
  place(dx:26mm,dy:9mm,rect(width:60mm,height:28mm,stroke:ink+.8pt,fill:rgb("#f5f1fa")))
  arrow((48mm,37mm),(64mm,37mm))
  arrow((86mm,30mm),(86mm,16mm))
  arrow((64mm,9mm),(48mm,9mm))
  arrow((26mm,16mm),(26mm,30mm))
  place(dx:52mm,dy:39mm,[$+P$])
  place(dx:89mm,dy:21mm,[$+Q$])
  place(dx:52mm,dy:2mm,[$-P$])
  place(dx:15mm,dy:21mm,[$-Q$])
  place(dx:42mm,dy:20mm,[$F=(P,Q)$])
}))
#align(center,text(size:9pt)[The arrows set the walking direction. The labels give the signed components.])

For a constant tangential component, multiply it by the edge length. If it varies, integrate it along the edge using distance as variable. Add the four signed contributions to obtain the *circulation* $C$. Reversing the walk reverses every sign.

#example("7.1",title:"Four sides of a shear flow",solution:[
  Along the bottom we head east and $P=1$, giving $1 times 3=3$. Along the top we head west and $P=3$, giving $-3 times 3=-9$. Both vertical edges contribute zero since $Q=0$. The sum is $-6$ m²/s. The negative sign favours clockwise rotation.
])[Take $F=(y,0)$ on the rectangle $0 <= x <= 3$, $1 <= y <= 3$. Find its anticlockwise circulation. Use metres and seconds.]

#pagebreak(weak:true)
#activity("7.1")[Move the same rectangle up by 4 m. Find the new bottom and top contributions and the net circulation. What value would you obtain going clockwise?]

*Shrinking the circuit*

A larger rectangle may give a larger circulation simply because it encloses more area. In Example 7.1 the area is 6 m², so the circulation per unit area is $-1$ per second. To measure rotation at a point, shrink the rectangle around it while keeping this ratio in view.

Let $F=(P,Q)$ have continuous first derivatives near $(x,y)$. Take width $h$ and height $k$. At each height $v$, the right edge is traversed upwards and the left edge downwards. Together they contribute
$ C_"vertical"=integral_(y-k/2)^(y+k/2) (Q(x+h/2,v)-Q(x-h/2,v)) dif v. $
Divide by $h k$. As in Section 6, the average of the difference quotients tends to $Q_x$. Along the bottom we go right and along the top left. Their contribution is
$ C_"horizontal"=integral_(x-h/2)^(x+h/2) (P(u,y-k/2)-P(u,y+k/2)) dif u. $
Here the lower value comes first. After division by area the limit is $-P_y$. Adding gives the *scalar curl* in the oriented plane,
$ "curl"_z F = lim_((h,k) -> (0,0)) C/(h k)
  = (partial Q)/(partial x)-(partial P)/(partial y). $
For a velocity field the units are inverse seconds. Positive values favour anticlockwise rotation when viewed from the positive $z$-axis.

#example("7.2",title:"Two balances at one point",solution:[
  We have $Q_x=2x$ and $P_y=3$, giving $2x-3$. At $(2,1)$ this is $+1$. The divergence is $P_x+Q_y=0+0=0$. Local circulation can be present when the net outward flux per unit area vanishes.
])[Compare curl and divergence for $F=(3y,x^2)$ at $(2,1)$.]

#activity("7.2")[For this field, where does the sense of local rotation change? Find a point where the curl is zero and the velocity is nonzero.]

#pagebreak(weak:true)
#h2[The axis of rotation]

Imagine looking down on a turntable. If it rotates anticlockwise with angular velocity $omega>0$, a point at radius $R$ has speed $omega R$. Turning its radius vector $(x,y)$ through a positive right angle gives $(-y,x)$. Hence the velocity field is
$ F=(-omega y,omega x). $
Apply the scalar curl formula. Both pairs of opposite sides contribute to the result,
$ Q_x-P_y=omega-(-omega)=2 omega. $
For rigid rotation the angular velocity is *half* the curl. A wheel attached to a turntable making one turn per second has angular speed $2 pi$ radians per second, while the scalar curl is $4 pi$ per second.

#let wheel(shear) = block(width:62mm,height:51mm,{
  place(dx:19mm,dy:9mm,circle(radius:13mm,stroke:grey+.65pt))
  place(line(start:(19mm,22mm),end:(45mm,22mm),stroke:grey+.85pt))
  place(line(start:(32mm,9mm),end:(32mm,35mm),stroke:grey+.85pt))
  for (x,y) in ((0,1),(1,0),(0,-1),(-1,0)) {
    let p=(32mm+13mm*x,22mm - 13mm*y)
    let (u,v)=if shear {(2*y,0)} else {(y,-x)}
    if u!=0 or v!=0 {arrow(p,(p.at(0)+9mm*u,p.at(1) - 9mm*v),col:warm)}
    place(dx:p.at(0) - .8mm,dy:p.at(1) - .8mm,circle(radius:.8mm,fill:ink))
  }
  place(bottom+center,text(size:9pt,if shear [Shear $S=(2y,0)$] else [Rigid rotation $R=(y,-x)$]))
})
#align(center,grid(columns:2,gutter:4mm,wheel(false),wheel(true)))
#align(center,text(size:9pt)[Velocities at four points on a unit circle. Both plots use the same scale.])

#example("7.3",title:"Same curl, different motion",solution:[
  For $R$ the curl is $-1-1=-2$. For $S$ it is $0-2=-2$. Both divergences vanish. At $(1,0)$ the first velocity is $(0,-1)$ and the second is zero. The shear has twice the speed at the top and bottom, and no motion at either side.
])[Compare the two fields in the diagram. Could curl and divergence alone identify which one represents rigid rotation?]

#activity("7.3")[For a rigid rotation with scalar curl 6 per second, find the angular velocity, the period and the speed at radius 2 m. What changes if the curl is $-6$ instead?]

#pagebreak(weak:true)
*What turns in a shear?*

Mark two very short perpendicular lines in the fluid, one horizontal and one vertical. At a given instant, measure how quickly each line changes its angle. This gives a precise meaning to the paddle wheel picture without requiring a model of the blades.

For a horizontal line of length $h$, the vertical velocity difference between its right and left ends is approximately $Q_x h$. Over a short time $Delta t$, the relative vertical displacement is about $Q_x h Delta t$. Divide by $h$ to get the small angle in radians. The instantaneous angular rate tends to $Q_x$ as the line shrinks.

For a vertical line, a rightward displacement of its upper end gives a clockwise turn. Its corresponding angular rate is $-P_y$. The mean of these rates is
$ omega_"local"=(Q_x-P_y)/2. $
This is the local rotational part of the motion. The two lines may also change their relative angle. A deforming fluid can have different angular rates along different directions.

#example("7.4",title:"Watching the two marks",solution:[
  In $S=(2y,0)$ the horizontal line has angular rate 0. The vertical line has rate $-2$ radians per second. Their mean is $-1$. In $R=(y,-x)$ both rates are $-1$. The first pair changes its angle, while the second pair keeps a right angle.
])[Find the angular rates of the two marks at the instant shown in the diagrams of Example 7.3. Which pair remains perpendicular under the flow?]

#activity("7.4")[Take the shear $F=(y,0)$ from the opening question. Find the two angular rates and their mean. Follow a line initially joining $(0,0)$ to $(0,1)$ for one second. Does it turn through one whole radian during that second?]

*An important distinction* A particle can follow a straight path while the line joining it to a neighbour turns. Conversely, a curved path alone cannot determine the curl. We need velocity differences between nearby particles.

#pagebreak(weak:true)
*Three possible coordinate planes*

In space an axle can point in any direction. Orient each small circuit by the right-hand rule from Section 1. Point your right thumb along the chosen normal. Your fingers curl in the positive direction around the circuit. The walk looks anticlockwise from the tip of the normal.

Use $F=(P,Q,R)$. Our calculation in the $x y$-plane gives the component along $e_z$. Cycling the coordinates gives the other two. The order of the coordinates fixes each sign.

#align(center,table(columns:3,inset:6pt,stroke:.45pt+grey,
  table.header([*Ordered axes*],[*Positive normal*],[*Circulation per area in the limit*]),
  [$y,z$],[$e_x$],[$R_y-Q_z$],
  [$z,x$],[$e_y$],[$P_z-R_x$],
  [$x,y$],[$e_z$],[$Q_x-P_y$],
))
The three measurements form the *curl vector*
$ nabla times F=vec(R_y-Q_z,P_z-R_x,Q_x-P_y). $
For a unit normal $n$, the corresponding local circulation per area is $(nabla times F) dot n$. This follows by taking the third axis of a right-handed orthonormal frame along $n$ and applying the planar calculation there. The dot product is greatest when $n$ points along the nonzero curl. For a velocity field, the local angular velocity vector is $(nabla times F)/2$.

#example("7.5",title:"A tilted axis",solution:[
  The curl is $(1-(-1),0-0,1-(-1))=(2,0,2)$. The local angular velocity is $(1,0,1)$. The positive axis direction is $1/sqrt(2) (1,0,1)$. In fact $(1,0,1) times (x,y,z)=(-y,x-z,y)$, so the whole field is a rigid rotation about the line $x=z$, $y=0$.
])[Find the local axis and angular velocity of $F=(-y,x-z,y)$. Check by taking a cross product with the position vector.]

#activity("7.5")[In Example 7.5 find the signed limiting circulation per area for normals $e_y$, $-e_z$ and $1/sqrt(2) (1,0,1)$. Which choice gives the largest possible value?]

#pagebreak(weak:true)
#h2[Two derivative identities]

Start with a scalar function $f$. Its gradient is a vector field, so we can take its curl. Suppose all second partial derivatives are continuous on an open region. Then mixed derivatives agree in either order. In the third component we obtain
$ (nabla times nabla f)_z =
  partial/(partial x) ((partial f)/(partial y)) -
  partial/(partial y) ((partial f)/(partial x)) = 0. $
The other two components cancel in exactly the same way. This gives the first identity,
$ nabla times (nabla f) = bold(0). $
We call a field with zero curl *irrotational*. A nonzero curl at even one point rules out a smooth potential on any region containing that point.

#example("7.6",title:"Testing a gradient",solution:[
  Differentiating $f$ gives $F=(2x y,x^2+z,y)$. Its curl has components
  $ R_y-Q_z &= 1-1=0, \
    P_z-R_x &= 0-0=0, \
    Q_x-P_y &= 2x-2x=0. $
  The divergence, however, is $2y$. The curl identity places no requirement on this sum of unmixed derivatives.
])[For $f=x^2 y+y z$, compute $nabla f$ and verify the curl identity directly. Must the divergence of this field also vanish?]

#activity("7.6")[Replace the last component of this gradient by $2y$ while keeping the others fixed. Which curl component changes? Could the modified field be the gradient of a twice continuously differentiable potential?]

*How far does the test go?* The identity proves a necessary condition. Deducing a global potential from zero curl requires information about the domain. A hole can prevent a local calculation from settling the question. Unit 2 will explore this point using a field defined away from the origin.

#pagebreak(weak:true)
*Taking the divergence of a curl*

Start instead with a vector field $F=(P,Q,R)$ whose second partial derivatives are continuous. Its curl is a vector field, so its divergence is a scalar. Expand the three derivatives,
$ nabla dot (nabla times F)
  &= partial/(partial x) (R_y-Q_z) \
  &quad + partial/(partial y) (P_z-R_x) \
  &quad + partial/(partial z) (Q_x-P_y). $
Each component occurs twice with opposite signs. For example, differentiating $R_y$ in $x$ gives the same result as differentiating $R_x$ in $y$. Cancelling all three pairs gives
$ nabla dot (nabla times F)=0. $
This identity provides a way to construct divergence-free fields in three dimensions. Choose a smooth vector field $A$ and set $V=nabla times A$. We call $A$ a *vector potential* for $V$.

#example("7.7",title:"Designing a shear flow",solution:[
  If $A=(0,0,psi)$ then $nabla times A=(psi_y,-psi_x,0)$. We need $psi_y=y$ and $psi_x=0$. A simple choice is $psi=y^2/2$. Its curl gives $(y,0,0)$ as required. Direct differentiation gives zero divergence, in agreement with the identity.
])[Construct a vector potential of the form $(0,0,psi(x,y))$ for the shear $V=(y,0,0)$ of Section 6.]

#activity("7.7")[Use $A=(0,0,-(x^2+y^2)/2)$. Compute its curl $V$. Check the divergence of $V$, then calculate its curl. Which of the two tanks from Section 5 does this reproduce?]

*Keep track of the output* The curl of a gradient is the zero vector. The divergence of a curl is the number zero. The divergence of a gradient can be nonzero, as Example 7.6 showed. The curl of a curl can also be nonzero, as you can check in Activity 7.7.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- In the plane the anticlockwise circulation per unit area tends to $Q_x-P_y$. The sign depends on the chosen orientation.
- In space the curl component along a unit normal gives the corresponding local circulation per area. The local angular velocity of a fluid is half its curl.
- Rigid rotation and shear can have equal curl. Compare how two perpendicular material lines turn to detect deformation.
- For fields with continuous second derivatives, $nabla times (nabla f)=bold(0)$ and $nabla dot (nabla times F)=0$.

#h2(numbered:false)[Exercises]

#prompt("7.1")[Walk anticlockwise around $0 <= x <= 2$, $0 <= y <= 3$ in $F=(-2y,3x)$. Find the four contributions to circulation. Compare the result divided by area with the scalar curl.]

#prompt("7.2")[A square of side $h$ is centred at $(a,b)$ in $F=(0,x^3)$. Compute its anticlockwise circulation per area exactly and take the limit as $h$ tends to zero.]

#prompt("7.3")[A turntable rotates clockwise as seen from above, once every four seconds. Write its planar velocity field about the origin, find the scalar curl and give the speed at radius 3 m.]

#prompt("7.4")[Choose $k$ so that $(k y,0)$ and $(-2y,2x)$ have the same curl. Compare the trajectories from $(1,0)$ and the initial angular rates of horizontal and vertical marks in each field.]

#prompt("7.5")[Find the curl of $(z,x,y)$. Give the positive unit normal of maximum local circulation per area and one unit normal giving zero. Is the field divergence-free?]

#prompt("7.6")[For $F=(2x y,x^2+2y z,y^2)$ verify zero curl. Construct a scalar potential by integrating the first component in $x$, then use the other components to determine the missing terms.]

#prompt("7.7")[Let $A=(0,0,x^2 y)$. Find $V=nabla times A$. Check its divergence explicitly and decide whether $V$ is a gradient field on all of space.]

#prompt("7.8")[In $F=(-y,x,3/(2 pi))$ a particle starts at $(2,0,0)$. Find its position after one turn, the distance travelled, the divergence and the curl. Which of these quantities change if the vertical velocity doubles?]
