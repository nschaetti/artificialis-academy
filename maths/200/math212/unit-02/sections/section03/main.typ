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
#h1[Circulation]

The trolley in Section 2 returned to its starting point. Its net displacement was zero, yet the horizontal motor did 6 J of work. A student objects that every step to the right must have been matched by a step to the left. Where does this argument go wrong?

#h2[Closed paths]

A path $C$ parametrised by $r$ on $[a,b]$ is *closed* when $r(a)=r(b)$. For a continuous vector field $F$ along an oriented, piecewise smooth closed path, the *circulation* is
$ Gamma_F(C)=integral.cont_C F dot dif r
  =integral_a^b F(r(t)) dot r'(t) dif t. $
The small circle on the integral sign reminds us that the endpoint coincides with the start. It tells us nothing about the direction of travel. Specify that direction separately.

#align(center,block(width:118mm,height:45mm,{
  let a=(9mm,37mm)
  let b=(53mm,4mm)
  let d=(53mm,37mm)
  arrow(a,b)
  arrow(b,d,col:warm)
  arrow(d,a,col:warm)
  place(dx:3mm,dy:37mm,[$A$])
  place(dx:55mm,dy:1mm,[$B$])
  place(dx:55mm,dy:37mm,[$D$])
  place(dx:68mm,dy:8mm,text(fill:ink)[Climb $A B$])
  place(dx:68mm,dy:18mm,text(fill:warm)[Return $B D A$])
  place(dx:68mm,dy:30mm,text(size:9pt)[Clockwise circuit])
}))
#example("3.1",title:"A closed trip with a positive result",solution:[
  On the climb the average horizontal pull over the 4 m run is 13.5 N. The work is 54 J. The vertical descent contributes zero. On the return along the bottom the pull is only 12 N, so the work is $12(-4)=-48$ J. The circulation is $54-48=6$ J. The leftward and rightward displacements balance, but the forces weighting them differ.
])[Take $A=(0,0)$, $B=(4,3)$ and $D=(4,0)$. Explain why $F=(12+y,0)$ gives nonzero circulation around $A B D A$.]

#pagebreak(weak:true)
#activity("3.1")[Start at $D$ and follow $D A B D$. Then follow $D B A D$. Find both circulations using the three contributions in Example 3.1. Which change affects the answer?]

*Orientation and the number of laps*

A closed path is *simple* if it visits no point twice except for the required meeting of its endpoints. In the plane we use anticlockwise travel as the positive orientation around a simple closed boundary. The enclosed region then stays on your left. A clockwise walk in Example 3.1 gave a positive answer. The orientation convention and the sign of the integral are separate matters.

For a velocity field, circulation adds the tangential velocity along a circuit. It has units of area per time. The circuit can be an imaginary measuring loop. The fluid particles need not travel along it.

#example("3.2",title:"A loop in the rotating tank",solution:[
  Parametrise one lap by $r(t)=(R cos t,R sin t)$, $0 <= t <= 2 pi$. The field along the circle is
  $ F(r(t))=(-R sin t,R cos t)=r'(t). $
  Thus $F(r(t)) dot r'(t)=R^2$ and
  $ Gamma_F(C)=integral_0^(2 pi) R^2 dif t=2 pi R^2. $
  The tangential speed is $R$ and the circumference is $2 pi R$, giving the same result. A second lap in the same direction doubles the integral. Reversing the second lap cancels the first.
])[For $F=(-y,x)$, compute the anticlockwise circulation around the circle of radius $R>0$ centred at the origin. Compare two forward laps with one forward and one backward lap.]

#activity("3.2")[Replace the field by $G=(x,y)$. Find its circulation on the same circle. What is $integral_C norm(G) dif s$? Explain the difference geometrically.]

If $F$ is constant, we can take it outside the integral and obtain $F dot (r(b)-r(a))=0$ on every closed path. This is the special case in which the student's displacement argument works directly.

#pagebreak(weak:true)
#h2[Piecewise smooth circuits]

A square has no unique tangent at its corners. Each open side does have a tangent, and the four ordinary integrals give an unambiguous answer. A finite number of corner points contributes no extra length or work.

Take the unit square in the field $F=(-y,x)$. Start at $A=(0,0)$ and walk through $B=(1,0)$, $C=(1,1)$ and $D=(0,1)$ in that order. Before calculating, predict which edges contribute zero.

#let square(x,y,w) = {
  let a=(x,y)
  let b=(x+w,y)
  let c=(x+w,y - w)
  let d=(x,y - w)
  arrow(a,b)
  arrow(b,c)
  arrow(c,d)
  arrow(d,a)
}
#align(center,block(width:120mm,height:45mm,{
  square(14mm,38mm,32mm)
  for (x,y,l) in ((8,38,[$A$]),(48,38,[$B$]),(48,2,[$C$]),(8,2,[$D$])) {
    place(dx:x*1mm,dy:y*1mm,l)
  }
  arrow((46mm,6mm),(14mm,6mm),col:warm)
  arrow((46mm,38mm),(46mm,6mm),col:warm)
  place(dx:61mm,dy:9mm,text(size:10pt,fill:ink)[Anticlockwise walk])
  place(dx:61mm,dy:19mm,text(size:10pt,fill:warm)[Positive contributions])
  place(dx:61mm,dy:29mm,text(size:9pt)[$F dot dif r=-y dif x+x dif y$])
}))
#example("3.3",title:"Four oriented sides",solution:[
  On the bottom $y=0$ and $dif y=0$, so the contribution is zero. On the right $x=1$ and $y$ runs from 0 to 1, giving $integral_0^1 1 dif y=1$.

  On the top $y=1$ and $x$ runs from 1 to 0. The contribution is $integral_1^0 (-1) dif x=1$. On the left $x=0$ and $dif x=0$, giving zero. The sum is $0+1+1+0=2$.
])[Find the circulation around the unit square. Pay particular attention to the upper limit on the top edge.]

#activity("3.3")[Repeat the calculation for the square $1 <= x <= 2$, $0 <= y <= 1$, with the same orientation. Which side now contributes a negative amount? Keep the four numbers for later.]

#pagebreak(weak:true)
*When the field varies along an edge*

On a horizontal edge from $(a,c)$ to $(b,c)$ only the first component contributes. The integral is $integral_a^b P(x,c) dif x$. On a vertical edge from $(c,a)$ to $(c,b)$ use $integral_a^b Q(c,y) dif y$. In both formulas the bounds follow the walk, even when $b < a$.

For a sloping side from $A$ to $B$, use $r(t)=A+t(B-A)$ for $0 <= t <= 1$. The constant vector $B-A$ encodes both the length and direction of the segment.

#example("3.4",title:"Closing a triangle along a diagonal",solution:[
  On $A B$, $y=0$ and the field vanishes. On $B C$, $x=2$ and the contribution is $integral_0^2 2y dif y=4$.

  On the diagonal $C A$, both coordinates decrease together. Write $x=y=u$ and let $u$ run from 2 down to 0. Since $dif x=dif y=dif u$, this piece gives
  $ integral_2^0 (u+u^2) dif u= -2-8/3=-14/3. $
  The total is $4-14/3=-2/3$. The orientation is anticlockwise, even though the circulation is negative.
])[Take $F=(y,x y)$ and the triangle $A=(0,0)$, $B=(2,0)$, $C=(2,2)$. Calculate the circulation along $A B C A$.]

#activity("3.4")[Check the diagonal in Example 3.4 using $r(t)=(2-2t,2-2t)$ on $[0,1]$. Where does the minus sign appear when the parameter increases?]

*One sign is enough* With decreasing coordinate bounds the direction is already encoded in the integral. With an increasing parameter it is encoded in the derivative of the path. Applying an extra minus sign for the return would count the reversal twice.

#pagebreak(weak:true)
#h2[Adding paths and cancelling shared edges]

Suppose $C_1$ ends where $C_2$ begins. Write $C_1+C_2$ for the path that follows them in sequence. Splitting the integral at their joining point gives
$ integral_(C_1+C_2) F dot dif r
  =integral_(C_1) F dot dif r+integral_(C_2) F dot dif r. $
This *additivity* combines with the reversal rule of Section 2. A piece travelled once in each direction contributes zero in total, even if the two traversals occur far apart in the calculation.

#align(center,block(width:123mm,height:49mm,{
  square(7mm,39mm,31mm)
  square(42mm,39mm,31mm)
  arrow((38mm,39mm),(38mm,8mm),col:warm)
  arrow((42mm,8mm),(42mm,39mm),col:warm)
  place(dx:27mm,dy:21mm,text(fill:warm)[$+1$])
  place(dx:45mm,dy:21mm,text(fill:warm)[$-1$])
  place(dx:81mm,dy:11mm,text(size:9pt)[Shared edge $x=1$])
  place(dx:81mm,dy:21mm,text(size:9pt,fill:warm)[Up on the left square])
  place(dx:81mm,dy:29mm,text(size:9pt,fill:warm)[Down on the right square])
  place(bottom+center,text(size:9pt)[The labels give the two contributions from the shared edge, drawn twice for clarity.])
}))
#example("3.5",title:"Two squares make a rectangle",solution:[
  The left square contributes 2. The right square contributes $0+2+1-1=2$. On their common edge $x=1$ the upward integral is $integral_0^1 1 dif y=1$ and the downward integral is $-1$. Removing the pair leaves precisely the outer boundary, so its circulation is $2+2=4$.
])[Combine Example 3.3 and Activity 3.3 for $F=(-y,x)$. Predict the circulation around the outer rectangle $[0,2] times [0,1]$.]

#activity("3.5")[Verify the prediction by walking only the four outer sides. Now imagine reversing just the right square. What would the two contributions on the shared edge add to?]

#pagebreak(weak:true)
*From two cells to a whole grid*

Tile a rectangle with smaller rectangles. Give each cell an anticlockwise boundary. On any internal edge, the two neighbouring cells lie on opposite sides. To keep each cell on the left as you walk, you must traverse their common edge in opposite directions. Cancellation therefore works for every interior pair, regardless of how much the field varies along that edge.

#align(center,block(width:124mm,height:50mm,{
  for i in range(4) {
    for j in range(2) {
      square((4+20*i)*1mm,(24+20*j)*1mm,16mm)
    }
  }
  for i in range(3) {
    for j in range(2) {
      let x=(20+20*i)*1mm
      let y=(24+20*j)*1mm
      arrow((x,y),(x,y - 16mm),col:warm)
      arrow((x+4mm,y - 16mm),(x+4mm,y),col:warm)
    }
  }
  for i in range(4) {
    let x=(4+20*i)*1mm
    arrow((x,24mm),(x+16mm,24mm),col:warm)
    arrow((x+16mm,28mm),(x,28mm),col:warm)
  }
  place(dx:87mm,dy:13mm,text(size:9pt,fill:ink)[Outer edges])
  place(dx:87mm,dy:23mm,text(size:9pt,fill:warm)[Cancelling pairs])
  place(dx:87mm,dy:33mm,text(size:9pt)[Eight unit cells])
}))
#example("3.6",title:"An array of circulation measurements",solution:[
  Sum all eight cell readings. Every internal contribution occurs with its negative. The result is $8 times 2=16$. On the outside the bottom and left sides contribute zero. The right side gives $4 times 2=8$ and the top gives $(-2)(-4)=8$, confirming the result.
])[In $F=(-y,x)$ each unit cell of $[0,4] times [0,2]$ gives circulation 2 anticlockwise. Find the outer circulation and verify it directly.]

#activity("3.6")[Count the internal edge pairs and the surviving unit edges in the diagram. Check that this accounts for all 32 directed cell edges. If one cell is accidentally measured clockwise, by how much does the sum change?]

This is the cancellation behind Green's theorem. In Unit 1 we divided circulation by area to measure local curl. Here we add the circulations themselves, since each already accounts for the size of its cell. Section 6 will connect the two calculations by a limit.

#pagebreak(weak:true)
*Using a loop to compare routes*

Two paths $C_1$ and $C_2$ both run from $A$ to $B$. Follow $C_1$ and come back along $-C_2$. The resulting closed path has circulation
$ Gamma_F(C_1+(-C_2)) =
  integral_(C_1) F dot dif r - integral_(C_2) F dot dif r. $
A single loop can therefore measure the difference between two routes. A zero result establishes agreement for this pair. Claiming agreement for every pair requires a stronger argument.

#example("3.7",title:"What can one loop tell us?",solution:[
  On the direct path $(t,t)$, $0 <= t <= 1$, the integral is $integral_0^1 t dif t=1/2$. Via $(1,0)$ the horizontal piece has $y=0$ and the vertical piece has $dif x=0$. Together they give zero. The circulation for the direct trip out and the bent trip back is $1/2-0=1/2$. These two routes already disprove the claim that the endpoints determine the integral for this field.
])[For $F=(y,0)$ compare the direct route from $(0,0)$ to $(1,1)$ with the route via $(1,0)$. What does their difference tell you?]

#activity("3.7")[Repeat the comparison using the route via $(0,1)$ as the outward trip and the direct segment as the return. Add the two loop results. Which shared path disappears? Check the orientation of the surviving boundary.]

*Looking ahead* Suppose we knew that every closed path in a region gave zero circulation. Then any two paths between the same endpoints would give the same integral, because their difference is a closed trip. We could fix a starting point and assign a single number to each reachable endpoint. This is the idea behind the potential functions of Section 4.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- Circulation is the signed tangential integral around a closed path. Moving the starting point around a lap preserves it. Reversing orientation changes its sign.
- Integrate piecewise smooth paths one piece at a time. Use directed coordinate bounds or a parametrisation with its derivative.
- Consistently oriented neighbouring boundaries traverse their shared edge in opposite directions. Summing their circulations leaves the outer boundary when the cells fill a rectangle.
- Travelling out on one route and back on another measures the difference of the two forward integrals.

#h2(numbered:false)[Exercises]

#prompt("3.1")[A triangular circuit has directed contributions $I_(A B)=5$, $I_(B C)=-2$ and $I_(C A)=4$. Find the circulations for $A B C A$, $B C A B$ and $A C B A$. What is the total for two forward laps and one backward lap?]

#prompt("3.2")[Calculate the anticlockwise circulation of $F=(-2y,3x)$ on the circle of radius 2 centred at the origin. Use $r(t)=(2 cos t,2 sin t)$. Compare with the clockwise value.]

#prompt("3.3")[For $F=(x+y,2x)$ compute the four contributions around the unit square anticlockwise from the origin, starting along the bottom. Which contributions change sign when the direction is reversed?]

#prompt("3.4")[Let $F=(y,0)$. Walk along the diameter from $(-2,0)$ to $(2,0)$, then return on the upper semicircle. Find the circulation and identify the orientation.]

#prompt("3.5")[Two adjacent cells have anticlockwise circulations 7 and $-3$. The left cell's upward contribution on their shared side is 5. Find the outer circulation and each cell's contribution from its unshared sides.]

#prompt("3.6")[For $F=(0,x^2)$ split $[0,3] times [0,1]$ into three unit squares. Compute each anticlockwise circulation and check the sum on the outer rectangle.]

#prompt("3.7")[The integrals along three routes $U,V,W$ from $A$ to $B$ are 8, 3 and 6. Compute the loops $U+(-V)$ and $V+(-W)$. Explain their sum without repeating the arithmetic.]

#prompt("3.8")[A colleague claims that zero circulation on a single square implies zero circulation on every smaller square inside it. Test the claim for $F=(0,x^2)$ on $[-1,1] times [-1,1]$ and $[0,1] times [0,1]$, both anticlockwise.]
