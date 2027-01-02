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
#h1[Green's theorem]

Imagine measuring the circulation of water around the edge of a lake. A second team measures the local rotation of the water at points across the lake. Can the two teams check each other's results? What changes if there is an island in the middle?

#h2[Positive orientation]

Take a bounded planar region $D$. Its boundary, written $partial D$, is the collection of curves separating the region from its surroundings. We give the boundary its *positive orientation* by walking with the region on our left. For a single simple closed curve enclosing the region this means walking anticlockwise.

#let ring(hole) = block(width:61mm,height:51mm,{
  place(dx:10mm,dy:2mm,circle(radius:20mm,fill:rgb("#eeeaf6"),stroke:ink+.9pt))
  if hole {
    place(dx:21mm,dy:13mm,circle(radius:9mm,fill:white,stroke:warm+.9pt))
  }
  for i in range(4) {
    let t = i*calc.pi/2
    for r in (if hole {(20mm,9mm)} else {(20mm,)}) {
      let outer = r==20mm
      place(dx:30mm+r*calc.cos(t),dy:22mm - r*calc.sin(t),
        rotate((if outer {-90deg} else {90deg}) - i*90deg,origin:top+left,
          polygon((-1.6mm,-1.1mm),(1.6mm,0mm),(-1.6mm,1.1mm),fill:if outer {ink} else {warm})))
    }
  }
  place(bottom+center,text(size:9pt,if hole [Annulus] else [Disc]))
})
#align(center,grid(columns:2,gutter:6mm,ring(false),ring(true)))
#align(center,text(size:9pt)[Keep the shaded region on your left on every boundary component.])

For a hole the region lies outside the inner curve. Walking clockwise around the hole keeps the region on your left. You can check this at the rightmost point of each circle.

#example("6.1",title:"Which way at the eastern edge?",solution:[
  On the outer circle at $(3,0)$ the region lies to the west. Head north to put west on your left. At $(1,0)$ the region lies to the east. Head south. The two circles have opposite directions even though both are positively oriented relative to the annulus.
])[For $1 <= x^2+y^2 <= 9$, find the positive directions of travel at $(3,0)$ and $(1,0)$.]

#activity("6.1")[Stand at the northernmost point of each circle. Which way should you face? Give parametrisations of both boundary components for $0 <= t <= 2 pi$ with the required orientations.]

#pagebreak(weak:true)
*The circulation form of Green's theorem*

Let $D$ be a bounded region with a simple, closed, piecewise smooth boundary, or with finitely many disjoint such boundary curves enclosing holes. Suppose $P$ and $Q$ have continuous first partial derivatives on an open set containing the region and its boundary. For $F=(P,Q)$ and the positive orientation,
$ integral.cont_(partial D) P dif x + Q dif y
   = integral.double_D (Q_x-P_y) dif A. $
The left side adds tangential contributions along the boundary. The right side adds the scalar curl over the region, weighting each small contribution by area. The order $Q_x-P_y$ matches the anticlockwise convention in Unit 1. Reversing every boundary curve negates the left side, so you must also negate the right side to keep the equality.

For a velocity field in metres per second, the boundary integral has units of m²/s. The curl has units of inverse seconds, so integrating it over area gives the same units. Recall that the local angular velocity is half the scalar curl. If the team in the lake reports angular velocities, double them before integrating.

#example("6.2",title:"Checking the eight-cell grid",solution:[
  Here $P=-y$ and $Q=x$. The field is smooth throughout the plane and the rectangle is traversed anticlockwise. We have $Q_x-P_y=1-(-1)=2$. Thus
  $ integral.cont_(partial D) -y dif x+x dif y
  =integral_0^4 integral_0^2 2 dif y dif x=16. $
  This agrees with the eight separate unit squares in Section 3. A constant curl lets us multiply by area directly.
])[For $F=(-y,x)$ find the positive circulation around $D=[0,4] times [0,2]$ without integrating along any edge.]

#activity("6.2")[On the same rectangle take $F=(3y,-x)$. Find the anticlockwise circulation and then the clockwise value. Could an anticlockwise walk have negative circulation?]

Before using the theorem, check where the field is defined. Having values along the boundary is enough to attempt the line integral. The double integral calculation requires regularity throughout the enclosed region as well.

#pagebreak(weak:true)
#h2[Simple regions and iterated integrals]

To see why the theorem works, separate the terms $P dif x$ and $Q dif y$. Start with a region that every vertical line meets in at most one interval. We call this a *vertically simple region*. Write it as
$ a <= x <= b, quad g(x) <= y <= h(x). $
The lower boundary runs from left to right and the upper boundary from right to left. Any vertical end pieces have $dif x=0$.

#align(center,block(width:132mm,height:47mm,{
  let p(t)=(10mm+65mm*t,39mm - 30mm*t*t)
  place(polygon(..range(61).map(i=>p(i/60)),(75mm,39mm),fill:rgb("#f1edf7")))
  for i in range(60) {place(line(start:p(i/60),end:p((i+1)/60),stroke:ink+.9pt))}
  arrow((10mm,39mm),(75mm,39mm))
  arrow((75mm,39mm),(75mm,9mm))
  arrow(p(.84),p(.74))
  place(line(start:(49mm,39mm),end:p(.6),stroke:warm+1.7pt))
  place(dx:42mm,dy:14mm,[$y=x^2$])
  place(dx:76mm,dy:40mm,[$1$])
  place(dx:7mm,dy:40mm,[$0$])
  place(dx:85mm,dy:16mm,text(size:9pt,fill:warm)[Vertical slice])
  place(dx:85mm,dy:24mm,text(size:9pt)[$0 <= y <= x^2$])
}))
The fundamental theorem of calculus on one vertical slice gives
$ integral_(g(x))^(h(x)) P_y(x,y) dif y=P(x,h(x))-P(x,g(x)). $
The boundary walk counts the lower value positively and the upper value negatively. Therefore
$ integral.cont_(partial D) P dif x
 = integral_a^b (P(x,g(x))-P(x,h(x))) dif x
 = -integral.double_D P_y dif A. $

#example("6.3",title:"The minus sign on the upper arc",solution:[
  For $P=y$ the bottom gives zero and the vertical side gives zero. The upper arc runs back from 1 to 0, giving $integral_1^0 x^2 dif x=-1/3$. Since $P_y=1$, the area calculation is $-integral_0^1 integral_0^(x^2) 1 dif y dif x=-1/3$ too.
])[Calculate $integral.cont_(partial D) y dif x$ for the shaded region in two ways.]

#activity("6.3")[Keep the same region but set $P=y^2$. Compute the contribution of the upper arc directly, then check it using $-P_y$.]

#pagebreak(weak:true)
*Horizontal slices supply the other term*

A horizontally simple region can be described by
$ c <= y <= d, quad l(y) <= x <= r(y). $
At each height the right edge runs upwards and the left edge runs downwards. The horizontal end pieces have $dif y=0$. This time the boundary contributions appear in the same order as the endpoint values from the fundamental theorem,
$ integral.cont_(partial D) Q dif y
 &= integral_c^d (Q(r(y),y)-Q(l(y),y)) dif y \
 &= integral_c^d integral_(l(y))^(r(y)) Q_x(x,y) dif x dif y
 =integral.double_D Q_x dif A. $
On a region simple in both directions, adding the two identities proves Green's theorem. Once the two terms have been combined, we may integrate the curl in whichever order is easier.

#example("6.4",title:"One boundary, two descriptions",solution:[
  The same region is $0 <= y <= 1$, $sqrt(y) <= x <= 1$. With $Q=x^2$, the right side contributes $integral_0^1 1 dif y=1$. On the curved side $x^2=y$ and $y$ decreases, giving $integral_1^0 y dif y=-1/2$. Thus the $Q$ term is $1/2$.

  From Example 6.3 the $P$ term is $-1/3$. The circulation is $1/2-1/3=1/6$. A direct check with vertical slices gives
  $ integral_0^1 integral_0^(x^2) (2x-1) dif y dif x
    =integral_0^1 (2x^3-x^2) dif x=1/6. $
])[Use $F=(y,x^2)$ on the region from Example 6.3. Compute the full circulation and verify it by integrating the curl.]

#activity("6.4")[Keep $F=(y,x^2)$ but replace the upper curve by $y=x$ for $0 <= x <= 1$, with $y=0$ below. Set up both orders of integration. Does the change in area necessarily change the circulation?]

The words *simple region* here describe how slices meet a set. *Simply connected* in Section 5 described the ability to shrink loops. A region can have no holes and still require several intervals along a particular slice.

#pagebreak(weak:true)
#h2[Subdivision and holes]

An L-shaped region can be cut into two rectangles. We can prove the theorem on each rectangle and add. The integrals of the curl combine because the interiors do not overlap. The boundary integrals combine because the new edge occurs twice with opposite directions.

#align(center,block(width:125mm,height:51mm,{
  let a=(6mm,44mm)
  let b=(66mm,44mm)
  let c=(66mm,26mm)
  let d=(26mm,26mm)
  let e=(26mm,8mm)
  let f=(6mm,8mm)
  let g=(6mm,26mm)
  place(polygon(a,b,c,d,e,f,fill:rgb("#f2eef8")))
  arrow(a,b)
  arrow(b,c)
  arrow(c,d)
  arrow(d,e)
  arrow(e,f)
  arrow(f,a)
  arrow((26mm,27mm),(6mm,27mm),col:warm)
  arrow((6mm,25mm),(26mm,25mm),col:warm)
  place(dx:13mm,dy:14mm,[$D_2$])
  place(dx:33mm,dy:33mm,[$D_1$])
  place(dx:73mm,dy:12mm,text(size:9pt,fill:ink)[Surviving boundary])
  place(dx:73mm,dy:22mm,text(size:9pt,fill:warm)[Two copies of the cut])
  place(dx:73mm,dy:32mm,text(size:9pt)[Each piece stays on the left.])
}))
The same argument works for a finite subdivision into pieces of the kind used above. Each artificial interface cancels. A genuine boundary remains because the region occupies just one side of it.

#example("6.5",title:"A cut through a varying curl",solution:[
  Here $Q_x-P_y=2x$. On the lower rectangle the integral is $integral_0^3 2x dif x=9$, since its height is 1. The upper rectangle also has height 1 but ends at $x=1$, so it contributes $integral_0^1 2x dif x=1$. The total is 10.

  On the boundary only vertical edges contribute. The two upward edges give $3^2 times 1$ and $1^2 times 1$. The downward edge at $x=0$ contributes zero.
])[For $F=(0,x^2)$ take $D_1=[0,3] times [0,1]$ and $D_2=[0,1] times [1,2]$. Find the positive circulation around their union. Check along the outer boundary.]

#activity("6.5")[Cut the same region vertically at $x=1$ instead. Find each rectangle's curl integral. What are the two signed contributions along the new common edge?]

#pagebreak(weak:true)
*Why the inner curve survives*

Cut an annulus into an upper and a lower half. Traverse both boundaries with each half on your left. The two copies of each cut along the horizontal axis cancel. The outer arcs join to make one anticlockwise circle. The inner arcs join to make one clockwise circle.

Let $C_"out"$ and $C_"in"$ both denote circles parametrised *anticlockwise*. For the annulus between them the orientation rule is expressed by a subtraction,
$ integral.cont_(C_"out") F dot dif r - integral.cont_(C_"in") F dot dif r
  =integral.double_D (Q_x-P_y) dif A. $
If the inner curve is already parametrised clockwise, add its signed integral instead. Apply the direction change only once.

#example("6.6",title:"The lake with an island",solution:[
  The scalar curl of $F=(-y,x)$ is 2. The water occupies area $pi(3^2-1^2)=8 pi$. Green's theorem gives $16 pi$ for the full boundary.

  From Section 3 the anticlockwise integral on a circle of radius $R$ is $2 pi R^2$. The outer reading is $18 pi$. The inner reading, taken clockwise, is $-2 pi$. The sum is $16 pi$ as required.
])[Take a circular lake of radius 3 with a concentric island of radius 1. Find the circulation of $F=(-y,x)$ along the full positively oriented shoreline. Verify it using the two circles separately.]

#activity("6.6")[A survey gives anticlockwise readings of 25 on the outer shore and 7 around the island. Find the integral of the curl over the water. A second team reports the inner reading as $-7$ clockwise. How should you combine their measurement with the outer reading?]

*What the measurements mean* If the aim is to recover just the outer circulation from the curl over the water, the island creates an additional unknown. Rearrange the formula above. You also need the anticlockwise circulation around the island. The next example shows why even a very small island can matter.

#pagebreak(weak:true)
*Returning to the vortex*

Recall the field from Section 5,
$ V(x,y)=1/(x^2+y^2) (-y,x), quad (x,y) != (0,0). $
Its scalar curl is zero at every allowed point. Its circulation around any anticlockwise circle centred at the origin is $2 pi$. Applying Green's theorem to the full disc would give zero. Which hypothesis fails?

#example("6.7",title:"Removing the singularity from the region",solution:[
  The origin belongs to the disc but the field is undefined there. Remove a smaller open disc of radius $epsilon$ with $0 < epsilon < R$. The field is smooth on an open set containing the remaining annulus. Its curl vanishes, so
  $ integral.cont_(C_R) V dot dif r
    -integral.cont_(C_epsilon) V dot dif r=0, $
  where both circles are written anticlockwise. The inner integral is $2 pi$ because the speed $1/epsilon$ multiplies the circumference $2 pi epsilon$. Thus the outer integral is $2 pi$ as well.
])[Use a region with a hole to explain the circulation of the vortex around a circle of radius $R$ without applying the theorem at the origin.]

#activity("6.7")[Let $C$ be the anticlockwise boundary of $[-2,2] times [-1,1]$. Without integrating on the four sides, find the circulation of $V$. What would the answer be on the boundary of $[1,3] times [-1,1]$?]

This calculation explains why checking the domain comes before differentiating. A single excluded point has zero area, yet the circulation around a small loop enclosing it need not be small.

*Back to path independence* If the field has zero curl and a simple closed path bounds a region wholly inside the field's domain, Green's theorem gives zero circulation. In a simply connected planar domain every simple loop encloses such a region. This is the geometric reason behind the test in Section 5. For a loop with finitely many transverse crossings, split at the crossings and add the simple loop contributions.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- Walk with the region on the left. Outer boundaries run anticlockwise and boundaries of holes run clockwise.
- For $F=(P,Q)$ with continuous first partial derivatives on an open neighbourhood of the closed region, positive boundary circulation equals the integral of $Q_x-P_y$ over the region.
- Artificial edges introduced by subdivision cancel in pairs. The boundary of a hole remains part of the calculation.
- If a singularity lies inside a circuit, check whether removing a small neighbourhood allows the theorem to be used. Keep the new boundary term.

#h2(numbered:false)[Exercises]

#prompt("6.1")[A region has one outer boundary and two holes. Measured anticlockwise, the three circulations are 14, 5 and $-2$ respectively. Find the positive boundary circulation. What if all three positive boundary directions are reversed?]

#prompt("6.2")[For $F=(x y,x^2)$ on $[0,2] times [0,3]$, find the circulation anticlockwise using Green's theorem. Check by computing the four edge contributions.]

#prompt("6.3")[Find the clockwise circulation of $F=(y^2,3x)$ around the triangle with vertices $(0,0)$, $(2,0)$ and $(0,1)$. Show where you account for orientation.]

#prompt("6.4")[Let $D$ lie between $y=x^2$ and $y=x$ for $0 <= x <= 1$. For $F=(-y,x^2)$ evaluate the positive boundary integral using vertical slices. Which arc is traversed from left to right?]

#prompt("6.5")[For $F=(0,x^2)$ find the positive circulation around the square $[-1,1] times [-1,1]$. Check the separate contributions of the left and right half-regions. Can you infer zero curl from the total?]

#prompt("6.6")[For $F=(-y,x)$ consider the disc of radius 4 centred at the origin with an open disc of radius 1 centred at $(2,0)$ removed. Find the full positive boundary circulation. Does the offset of the hole affect the result?]

#prompt("6.7")[Take $F=V+(-y,x)$ with the vortex $V$ of Example 6.7. On $1 <= x^2+y^2 <= 4$, find the full boundary circulation and the anticlockwise outer circulation separately.]

#prompt("6.8")[A field has continuous first partial derivatives near the closed unit disc. Its curl is between 2 and 5 throughout the disc. Could its anticlockwise boundary circulation be 4? Give bounds and justify your answer.]
