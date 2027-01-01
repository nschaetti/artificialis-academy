#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Orientation in space]

A surveyor measures three corners of a triangular panel. A graphics program draws the panel correctly, yet the illuminated side appears dark. A colleague fixes the problem by exchanging two entries in the list of corners. How can that work when none of the points has moved?

#h2[Determinants and orientation]

Start with a view straight down the positive $z$-axis towards the origin, with $x$ pointing right and $y$ pointing up. Follow the arrows below. Which way do you turn at the second corner?

#let ink = rgb("#583B83")
#let warm = rgb("#ac422e")
#let panel(reverse) = block(width:53mm,height:41mm,{
  let a = (6mm,29mm)
  let b = (46mm,29mm)
  let c = (16mm,5mm)
  place(polygon(a,b,c,fill:rgb("#eee8f7"),stroke:ink+1pt))
  let arrow(p,q) = {
    let dx = q.at(0) - p.at(0)
    let dy = q.at(1) - p.at(1)
    let mid = (p.at(0)+.55*dx,p.at(1)+.55*dy)
    place(dx:mid.at(0),dy:mid.at(1),rotate(calc.atan2(dx/1mm,dy/1mm),origin:top+left,
      polygon((-2mm,-1.3mm),(2mm,0mm),(-2mm,1.3mm),fill:warm)))
  }
  let seq = if reverse {(a,c,b,a)} else {(a,b,c,a)}
  for i in range(3) { arrow(seq.at(i),seq.at(i+1)) }
  place(dx:1mm,dy:29mm,[$A$])
  place(dx:47mm,dy:29mm,[$B$])
  place(dx:15mm,dy:0mm,[$C$])
  place(top+center,dy:35mm,if reverse {[$A C B$ · clockwise]} else {[$A B C$ · anticlockwise]})
})
#align(center,grid(columns:2,gutter:10mm,panel(false),panel(true)))

For two columns $u=(a,b)$ and $v=(c,d)$ the determinant
$ det[u space v] = a d - b c $
is the signed area of their parallelogram. To see why, take $u != 0$ and turn it anticlockwise through a quarter turn. This gives $(-b,a)$. Dividing by $norm(u)$ gives a unit vector pointing to the left of $u$. The signed height of $v$ in that direction is
$ h = ((-b,a) dot (c,d))/norm(u) = (a d-b c)/norm(u). $
Multiplying by the base length gives the determinant. A positive value puts the tip of $v$ to the left as you travel along $u$. Exchanging the columns reverses the sign. If the determinant vanishes, the two vectors span no area.

#example("1.1",title:"Reading the arrows",solution:[
  The edge vectors are $(4,0)$ and $(1,2.4)$. Their determinant is $4(2.4)-0(1)=9.6$. The diagonal halves the parallelogram, giving triangle area $4.8$. The order $A C B$ gives determinant $-9.6$ and the same area.
])[Take $A=(0,0)$, $B=(4,0)$ and $C=(1,2.4)$. Find the signed determinant and the ordinary area for each drawing.]

#pagebreak(weak:true)
#activity("1.1")[Move $C$ to $(1,-2.4)$. Predict the turn for $A B C$ before calculating. Where could you put $C$ to make the determinant zero?]

*Adding a third direction*

Two arrows in space span a plane when they are independent. You can walk around to the other side and see the turn reverse. A third vector $w$ lets us specify which side we mean.

Write $D(u,v,w)=det[u space v space w]$, with the vectors as columns. The standard basis $e_1,e_2,e_3$ gives the identity matrix and determinant $+1$. We call an ordered triple *right-handed* if $D>0$ and *left-handed* if $D<0$. A zero determinant means the vectors are linearly dependent. They fit in a plane through the origin, possibly even a line.

The absolute value $abs(D)$ is the volume of the parallelepiped spanned by the three vectors. Think of the unit cube mapped by the matrix with these columns. Its edges become $u,v,w$ and its volume is multiplied by the absolute determinant, just as in a change of variables in MATH211. Here we also need the sign.

#example("1.2",title:"Which side of the floor?",solution:[
  Put the vectors into columns and expand down the last row.
  $ D = det mat(2,1,4;0,3,-2;0,0,5) = 5(2 dot 3-0 dot 1)=30. $
  The base has area 6. The top is shifted sideways, but its height is still 5. Replacing 5 by $-5$ puts the top below the floor and gives $D=-30$. Both solids have volume 30.
])[A base is spanned by $u=(2,0,0)$ and $v=(1,3,0)$. The third edge is $w=(4,-2,5)$. Find the determinant. What happens if you reflect the third edge in the base plane?]

#activity("1.2")[Keep the base in Example 1.2. Find $D$ for $w=(7,1,t)$. Which values of $t$ give a left-handed triple? Explain geometrically what happens at $t=0$.]

Can we store the base in one vector and use a dot product to find the signed volume for any third edge?

#pagebreak(weak:true)
#h2[The cross product]

We seek a vector $n$ such that $n dot w=D(u,v,w)$ for *every* $w$. Write $w=(x,y,z)$ and expand the determinant along its last column. The alternating signs run $+,-,+$.
$ det mat(u_1,v_1,x;u_2,v_2,y;u_3,v_3,z)
  &= x(u_2 v_3-u_3 v_2) \ &quad - y(u_1 v_3-u_3 v_1) \ &quad + z(u_1 v_2-u_2 v_1). $

The coefficients of $x,y,z$ are exactly the three entries we need. They are unique, since we can test $w=e_1,e_2,e_3$ in turn. We call this vector the *cross product* of $u$ and $v$ and write
$ u times v = vec(u_2 v_3-u_3 v_2,u_3 v_1-u_1 v_3,u_1 v_2-u_2 v_1). $
Notice how the minus sign has reversed the subtraction in the middle entry. Throughout this unit we also write vectors as horizontal tuples to save space.

#example("1.3",title:"A sloping base",solution:[
  The three entries are $0 dot 1-1 dot 2=-2$, $1 dot 0-2 dot 1=-2$ and $2 dot 2-0 dot 0=4$. So $n=(-2,-2,4)$. For $w=(1,0,2)$ the determinant is $n dot w=-2+8=6$.
])[Take $u=(2,0,1)$ and $v=(0,2,1)$. Compute $u times v$ and use it to evaluate $D(u,v,(1,0,2))$.]

#activity("1.3")[For the same base find $D$ when $w=(1,1,1)$ and when $w=(1,1,0)$. Express the first of these two vectors as a combination of $u$ and $v$.]

*Why is this vector perpendicular to the base?* Substitute $w=u$ in the defining equation. The determinant has two equal columns, so $(u times v) dot u=0$. The same argument works for $v$. For independent edges the cross product is therefore a nonzero vector perpendicular to their plane. Such a vector is called a *normal*.

#pagebreak(weak:true)
*Direction and size*

Try $e_1 times e_2$ in the component formula. You obtain $e_3$. This is the basic case of the *right-hand rule*. Curl the fingers of your right hand from $u$ towards $v$ through the smaller angle. Your thumb points along $u times v$. Indeed, taking $w=u times v$ gives
$ D(u,v,u times v)=norm(u times v)^2>0 $
whenever the cross product is nonzero. Exchanging the first two columns reverses every determinant, so $v times u=-(u times v)$.

To find the size, choose $w$ to be a unit vector along $u times v$. The resulting solid has height one, so its volume equals its base area. Its determinant is $(u times v) dot w=norm(u times v)$. For nonzero edges meeting at angle $theta$ the base has height $norm(v) sin theta$, giving
$ norm(u times v)=norm(u) norm(v) sin theta. $
Parallel or antiparallel edges give zero directly from the component formula. A zero edge also gives zero. In all these cases the base collapses and we cannot obtain a direction by dividing by the length.

#example("1.4",title:"A check on the area",solution:[
  The cross product gives $sqrt(4+4+16)=2 sqrt(6)$. For an independent check, both lengths are $sqrt(5)$ and $u dot v=1$. Thus $cos theta=1/5$ and $sin theta=sqrt(24)/5$. Multiplication by the two lengths gives $sqrt(24)$ again.
])[Find the parallelogram area in Example 1.3. Check it using the angle between the edges.]

#activity("1.4")[A hinged panel has edge lengths 3 m and 2 m. Calculate the parallelogram area at angles of $30 degree$, $90 degree$ and $150 degree$. Can you recover the angle from the area alone?]

*Check your reasoning* A dot product of zero can indicate a right angle. For two nonzero vectors a cross product of zero indicates parallel lines of action. Sketch the two situations before moving on.

#pagebreak(weak:true)
#h2[Oriented normals]

Return to the graphics program. Each triangular face is stored as an ordered list of vertices. To read the face $(A,B,C)$, form *two edges with the same starting point* and calculate
$ u=B-A, quad v=C-A, quad n=u times v. $
If $n != 0$, the chosen *unit normal* is $hat(n)=n/norm(n)$. Viewed from the side towards which $hat(n)$ points, the walk $A$ to $B$ to $C$ and back to $A$ looks anticlockwise. This convention links the order around the boundary to the choice of side.

#example("1.5",title:"Which face catches the light?",solution:[
  Subtracting $A$ gives $(2,0,1)$ and $(0,2,1)$, the edges of Example 1.3. Hence
  $ n=(-2,-2,4), quad hat(n)=1/sqrt(6) (-1,-1,2). $
  The third component is positive, so this side faces upwards. The area is $norm(n)/2=sqrt(6)$ square metres. The direction to a light directly above is $e_3$. Since $hat(n) dot e_3=2/sqrt(6)>0$, the light lies on the front side.
])[A panel has corners $A=(1,1,1)$, $B=(3,1,2)$ and $C=(1,3,2)$ in metres. Find its unit normal and area. A renderer lights the front only. Is a source directly above the panel on that side?]

#activity("1.5")[Change the order to $(A,C,B)$. Predict the area, unit normal and lighting result. Verify by computing the cross product in the new order. Then try $(B,C,A)$.]

The three vectors $n$, $hat(n)$ and $n/2$ point the same way but answer different questions. Use $hat(n)$ for direction alone. Use $n/2$ when you want the direction and the *triangle's* area in a single vector. This is the triangle's *oriented area vector*. We will use it again when measuring transport through a surface.

#pagebreak(weak:true)
*Choosing the outside*

A single triangle has no intrinsic outside. On the boundary of a solid we can ask for the normal pointing away from the interior. Pick a point $P$ strictly on the interior side of the face plane. For a tetrahedron the opposite vertex is a convenient choice. Test the sign of
$ n dot (P-A). $
A positive result means that $n$ points towards the interior side, so reverse it. A negative result means it already points outwards. A zero result cannot distinguish the sides. Check the face and your test point.

#example("1.6",title:"A tetrahedron",solution:[
  Here $P-A=(0,0,2)$, and $(-2,-2,4) dot (0,0,2)=8$. The normal from Example 1.5 points towards $P$. Reverse it to obtain the outward unit normal $(1,1,-2)/sqrt(6)$. The new dot product with $P-A$ is $-4/sqrt(6)$, as required.
])[The panel of Example 1.5 bounds a tetrahedron with fourth vertex $P=(1,1,3)$. Find the outward unit normal on the panel.]

#activity("1.6")[Replace the fourth vertex by $Q=(2,2,1)$. Which order of the panel vertices gives an outward normal now? Could $R=(2,2,2)$ serve as a fourth vertex?]

#h2(numbered:false)[Summary]

- The sign of $det[u space v space w]$ records handedness. Its magnitude gives volume.
- The cross product satisfies $(u times v) dot w=det[u space v space w]$. Its length gives the area of the parallelogram.
- On a triangle use $(B-A) times (C-A)$. Halve it for the oriented area vector or divide by its nonzero length for the unit normal.
- Swapping two vertices reverses the normal. A cyclic shift preserves it. For an outward normal check the sign against a point known to lie on the interior side.

#pagebreak(weak:true)
#h2(numbered:false)[Exercises]

#prompt("1.1")[A robot moves from $A=(2,1)$ to $B=(5,3)$ and then to $C=(4,6)$. Determine the turn at $B$ and the area of the triangle. Repeat with $C=(8,5)$.]

#prompt("1.2")[Take $u=(1,2,0)$, $v=(0,1,2)$ and $w=(2,0,1)$. Find $D(u,v,w)$ by expansion. Predict $D(v,u,w)$ and $D(u,v,w+3u)$ without expanding again. Explain both predictions.]

#prompt("1.3")[A student obtains $(4,2,1)$ for the cross product of $u$ and $v$ in Exercise 1.2. Use a dot product to identify a problem. Correct the result and use it to check the original determinant.]

#prompt("1.4")[A sail has corners $(1,0,1)$, $(4,0,1)$ and $(1,4,4)$ in metres, listed in that order. Find the oriented area vector, the ordinary area and both possible unit normals. Which normal points towards positive $y$?]

#prompt("1.5")[A mesh contains a face with corners $(1,1,0)$, $(3,2,1)$ and $(7,4,3)$. Explain why a program fails when it tries to compute the unit normal. Would changing the order help?]

#prompt("1.6")[The plane through $A=(2,0,0)$, $B=(0,3,0)$ and $C=(0,0,6)$ cuts off a tetrahedron with fourth vertex at the origin. Find the outward unit normal to $A B C$. Check it independently using the gradient of $3x+2y+z$.]

#prompt("1.7")[A square in the $x y$-plane has vertices $A,B,C,D$ in anticlockwise order as seen from above. A mesh stores $(A,B,C)$ and $(A,D,C)$. Trace the shared diagonal in each face. Fix the second order so both normals point upwards.]

#prompt("1.8")[Let $u=B-A$ and $v=C-A$. Express $C-B$ and $A-B$ using $u,v$. Prove that a cyclic shift of the vertices leaves the cross product unchanged. Explain why translating the entire triangle also leaves it unchanged.]
