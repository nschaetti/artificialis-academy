#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "../../../unit-01/sections/section02/graph.typ": graph

// Equal horizontal and vertical units keep angles and distances to scale.
#let plane(xs,ys,draw,step:7mm) = graph(xs,ys,[$x$],[$y$],draw,
  width:(xs.at(1) - xs.first())*step,height:(ys.at(1) - ys.first())*step)
#let flag = ((1,1),(4,1),(1,3))
#let shape(path,pts,broken:false) = {
  for (i,p) in pts.enumerate() {
    path((p,pts.at(calc.rem(i+1,pts.len()))),dashed:broken)
  }
}
// Draw the arrowhead in the same coordinate system as its shaft.
#let move(path,p,q) = {
  let dx=q.first() - p.first()
  let dy=q.last() - p.last()
  let d=calc.sqrt(dx*dx+dy*dy)
  if d>0 {
    path((p,q))
    for s in (-1,1) {
      path((q,(q.first() - (0.45*dx+s*0.19*dy)/d,q.last() - (0.45*dy - s*0.19*dx)/d)))
    }
  }
}

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[#show regex("Geometric Transformations and Vectors"): it => context text(size:calc.min(19pt,text.size),it)
    Geometric Transformations and Vectors]

  A designer has drawn a triangular pennant for a sailing club. The printer needs a second copy farther along a strip of cloth, a version for the reverse side and a larger version for the clubhouse. Which instructions could the designer give using just the coordinates of the original corners?

  Cut a triangle with three different side lengths from paper. Label its corners A, B and C on both faces. Slide it, turn it and then turn it over. After each move, trace the corners in alphabetical order. When does the direction of your journey change?

  #h2[Understanding geometric transformations]

  In Unit 1 a function could take one number to another. A geometric transformation of the plane takes a point to a point. We can describe it with an input pair, a rule and an output pair.

  #block(breakable: false)[
    #definition("Transformation and image")[
      A *transformation* $T$ of the plane assigns each point $P$ a unique *image* $P'=T(P)$. Read $P'$ as “P prime”. The image of a figure consists of the images of all its points. A *fixed point* satisfies $T(P)=P$.
    ]
  ]

  Our pennant has corners $A=(1,1)$, $B=(4,1)$ and $C=(1,3)$. We will use a solid outline for the original and a broken outline for the image. For the transformations in this section, a segment maps to the segment joining the images of its endpoints. We can therefore draw the new pennant by transforming its three corners and joining them in order.

  #plane((0,9,1),(0,6,1),(path,dot,label)=>{
    shape(path,flag)
    shape(path,flag.map(((x,y))=>(x+4,y+2)),broken:true)
    for (p,id) in flag.zip(([A],[B],[C])) { label(..p,id,offset:(if p in ((4,1),(8,3)) {3mm} else {-3mm},-3mm)) }
    for (p,id) in (((5,3),[$A'$]),((8,3),[$B'$]),((5,5),[$C'$])) { label(..p,id,offset:(if p in ((4,1),(8,3)) {3mm} else {-3mm},-3mm)) }
  },step:8mm)

  #block(breakable: false)[
    #example("6.1", title: "Reading the printer's instructions", solution: [
      A moves from $(1,1)$ to $(5,3)$. Adding 4 to the first coordinate and 2 to the second gives the rule $T(x,y)=(x+4,y+2)$. It sends B to $(8,3)$ and C to $(5,5)$. Every point moves to the right, so none stays fixed.
    ])[Suppose every point makes the same move. Use A and its image to find the rule, check B and C, and decide whether any point stays fixed.]
  ]

  #block(breakable: false)[
    #activity([6.1])[The midpoint of AB is $(2.5,1)$. Apply T to it. Independently find the midpoint of the image side. What relationship do the two calculations suggest?]
  ]

  #h3[What stays the same?]

  A property that a transformation leaves unchanged is an *invariant* of that transformation. We can ask whether distances, angle sizes, areas or the order in which we go round a figure are preserved. A transformation that preserves all distances is an *isometry*. A figure and its image under an isometry are congruent.

  #block(breakable: false)[
    #example("6.2", title: "A slide and a stretch", solution: [
      Under T the two legs still measure 3 and 2 units. Under $S(x,y)=(2x,2y)$ they measure 6 and 4. Both images have a right angle at the image of A. The first is congruent to the original. The second is similar with scale factor 2. Its area is 12 square units compared with the original 3.
    ])[Compare the leg lengths, angle at A and area of the pennant under T and under a rule S that doubles both coordinates.]
  ]

  #block(breakable: false)[
    #activity([6.2])[Try the rule $F(x,y)=(2x,y)$. Find all three image vertices. Does the right angle at A survive? Decide whether the triangles are similar by comparing the ratios of the longer leg to the shorter leg.]
  ]

  #h2[Translations and geometric vectors]

  Imagine sending the instruction “move 5 metres” to a boat. It leaves the skipper free to go in any direction. A displacement needs both a length and a direction. On a chart, an arrow records both at once.

  #block(breakable: false)[
    #definition("Displacement vector")[
      A *vector* can be represented by a directed segment. The arrow $arrow(P Q)$ starts at P and ends at Q. Its *components* are the signed changes in the two coordinates,
      $ arrow(P Q)=(x_Q-x_P,y_Q-y_P). $
      We write $bold(v)=(a,b)$ for a vector with horizontal component $a$ and vertical component $b$. Its *magnitude* is $norm(bold(v))=sqrt(a^2+b^2)$.
    ]
  ]

  #plane((-4,5,1),(-2,5,1),(path,dot,label)=>{
    move(path,(-3,1),(1,4))
    move(path,(0,-1),(4,2))
    path(((-3,1),(1,1)),dashed:true)
    path(((1,1),(1,4)),dashed:true)
    for (p,id) in (((-3,1),[P]),((1,4),[Q]),((0,-1),[R]),((4,2),[S])) { label(..p,id,offset:(if p in ((4,1),(8,3)) {3mm} else {-3mm},-3mm)) }
  })

  Arrows with equal components represent the same vector wherever they start. A *translation* by $bold(v)=(a,b)$ applies the displacement to every point, sending $(x,y)$ to $(x+a,y+b)$. When we subtract two image coordinates the added constants cancel, so every separation and hence every distance is preserved.

  #block(breakable: false)[
    #example("6.3", title: "Different starting points, one displacement", solution: [
      The components from P to Q are $(1-(-3),4-1)=(4,3)$. They agree with $(4-0,2-(-1))=(4,3)$ from R to S. Each arrow has magnitude $sqrt(16+9)=5$. The reverse arrow QP has components $(-4,-3)$ and the same magnitude.
    ])[Read the coordinates in the diagram. Compare the arrows PQ, RS and QP.]
  ]

  #block(breakable: false)[
    #activity([6.3])[A translation carries $A=(-2,5)$ to $A'=(3,2)$. Find its vector, its magnitude and the image of $B=(4,-1)$. Could a different vector with the same magnitude carry A to the same image?]
  ]

  #h3[Adding journeys]

  Move 4 units east and 1 north, then 2 west and 3 north. Draw the second arrow starting at the tip of the first. The single arrow from the initial point to the final point represents the *sum* of the vectors. This is the head-to-tail rule.

  #plane((-1,5,1),(-1,5,1),(path,dot,label)=>{
    move(path,(0,0),(4,1))
    move(path,(4,1),(2,4))
    path(((0,0),(2,4)),dashed:true)
    label(0,0,[O],offset:(-3mm,3mm))
    label(4,1,[A],offset:(4mm,0mm))
    label(2,4,[B],offset:(0mm,-4mm))
  },step:8mm)

  #block(breakable: false)[
    #example("6.4", title: "One displacement, two routes", solution: [
      Add the horizontal components and then the vertical components.
      $ (4,1)+(-2,3)=(2,4). $
      Reversing the order gives $(-2,3)+(4,1)=(2,4)$ too. The direct displacement has magnitude $sqrt(20)$. The distance travelled along the two legs is $sqrt(17)+sqrt(13)$, which is greater.
    ])[Find the direct displacement OB shown by the dashed segment. Does changing the order of the legs change the endpoint? Compare the length of the direct route with the two-leg distance.]
  ]

  #block(breakable: false)[
    #activity([6.4])[Start at $(1,-1)$ and follow $bold(u)=(-3,2)$ then $bold(v)=(5,1)$. Mark the intermediate and final points. Find one vector that returns you directly to the starting point. What is the total displacement after all three moves?]
  ]

  #h3[Multiplying a displacement by a number]

  Multiplying a vector by a real number, called a *scalar*, multiplies each component by that number. For $bold(v)=(a,b)$ we write $k bold(v)=(k a,k b)$. Its length is $abs(k)$ times the original length. For a non-zero vector, a positive multiplier keeps the direction and a negative multiplier reverses it. Zero gives the zero vector.

  #block(breakable: false)[
    #example("6.5", title: "Part of a journey in reverse", solution: [
      One half of $bold(v)=(6,-4)$ is $(3,-2)$. A move of $-1/2 bold(v)$ is therefore $(-3,2)$. From $(5,1)$ this takes us to $(2,3)$. The length is $sqrt(13)$, half the original $sqrt(52)$.
    ])[From $(5,1)$ travel half as far as the vector $(6,-4)$ indicates, in the opposite direction. Find the endpoint and distance.]
  ]

  #block(breakable: false)[
    #activity([6.5])[A boat moves by $(2,-1)$ in each one-minute interval. Find the total displacement after six intervals. Starting at $(-3,4)$, write the position after $n$ intervals. Which topic from Unit 1 describes the successive horizontal coordinates?]
  ]

  #h3[Position vectors]

  A point tells us *where*. A displacement tells us *how to move*. Fixing an origin O connects the two. The *position vector* of P is the arrow from O to P. If $P=(x,y)$, its position vector $bold(p)=arrow(O P)$ has the same numerical pair $(x,y)$.

  #block(breakable: false)[
    #example("6.6", title: "Subtracting positions", solution: [
      The journey from O to P and then to Q has the same endpoint as the direct journey to Q. Thus $bold(p)+arrow(P Q)=bold(q)$, giving
      $ arrow(P Q)=bold(q)-bold(p)=(4,3)-(-2,-1)=(6,4). $
      Stopping halfway gives $bold(p)+1/2 arrow(P Q)=(-2,-1)+(3,2)=(1,1)$, the midpoint found in Section 5.
    ])[The mooring posts of Section 5 have position vectors $bold(p)=(-2,-1)$ and $bold(q)=(4,3)$. Find their displacement and the position vector halfway between them.]
  ]

  #block(breakable: false)[
    #activity([6.6])[Move the origin to the old point $(1,1)$, keeping the axes parallel and the units unchanged. Find both new position vectors for the posts. Does the displacement from the first post to the second change?]
  ]

  #h2[Reflections]

  Lay a small mirror along the vertical axis of your drawing. The pennant appears on the opposite side. Its point B, four units to the right, now appears four units to the left at the same height.

  #block(breakable: false)[
    #definition("Reflection in a line")[
      To reflect a point across a line, draw the perpendicular through the point and mark its image equally far along the perpendicular on the other side. The mirror line is the perpendicular bisector of the segment joining the two points. Points already on the line stay fixed.
    ]
  ]

  #plane((-5,5,1),(0,4,1),(path,dot,label)=>{
    shape(path,flag)
    shape(path,flag.map(((x,y))=>(-x,y)),broken:true)
    for s in (-1,1) {
      label(s,1,if s==1 {[A]} else {[$A'$]},offset:(0mm,3mm))
      label(4*s,1,if s==1 {[B]} else {[$B'$]},offset:(0mm,3mm))
      label(s,3,if s==1 {[C]} else {[$C'$]},offset:(0mm,-4mm))
    }
  },step:8mm)

  #block(breakable: false)[
    #example("6.7", title: "Which coordinate changes sign?", solution: [
      Reflection across the vertical axis changes the horizontal coordinate. The rule is $(x,y) arrow.r (-x,y)$, giving $A'=(-1,1)$, $B'=(-4,1)$ and $C'=(-1,3)$. The original route A to B to C is anticlockwise. Its image is clockwise. This reversal is called a change of *orientation*.
    ])[Write the mirror rule for the diagram and list the image vertices. Follow the letters in order on both triangles. Which way do you go round each one?]
  ]

  A reflection preserves distance. For the rule above, the horizontal change between two points reverses sign while the vertical change stays the same. Squaring the changes gives exactly the same distance as before. Since every triangle keeps all three side lengths, SSS also gives equal corresponding angles.

  #block(breakable: false)[
    #activity([6.7])[Reflect the original pennant across the horizontal axis. Give all three image vertices and the orientation of the image. What happens if you repeat the same reflection?]
  ]

  #h3[Finding a mirror line]

  For a vertical mirror $x=h$, a point with horizontal coordinate $x$ lies a signed distance $x-h$ from the mirror. Its image lies at $h-(x-h)=2h-x$. A horizontal mirror works in the same way. A diagonal mirror can exchange the roles of the coordinates.

  #align(center)[#data-table(columns:(1fr,1.3fr,1.4fr),
    [Mirror],[Image of $(x,y)$],[Image of $(5,-2)$],
    [$x=2$],[$(4-x,y)$],[$(-1,-2)$],
    [$y=1$],[$(x,2-y)$],[$(5,4)$],
    [$y=x$],[$(y,x)$],[$(-2,5)$],
    [$y=-x$],[$(-y,-x)$],[$(2,-5)$],
  )]

  #block(breakable: false)[
    #example("6.8", title: "Reconstructing a diagonal mirror", solution: [
      The midpoint of PP' is $(3,3)$. The slope of the joining segment is $(1-5)/(5-1)=-1$. Its perpendicular bisector has slope 1 and passes through $(3,3)$, giving $y=x$. Swapping the coordinates of P confirms the image.
    ])[A reflection sends $P=(1,5)$ to $P'=(5,1)$. Determine the mirror line geometrically.]
  ]

  #block(breakable: false)[
    #activity([6.8])[Find the mirror that sends $(6,-2)$ to $(-2,-2)$. Give the image of $(0,4)$ in this mirror. Would a single point that maps to itself determine a unique mirror?]
  ]

  #h3[Axial symmetry]

  A figure has *axial symmetry* if a reflection maps the whole figure onto itself. The mirror is an axis of symmetry. A fixed figure can contain points that move.

  #block(breakable: false)[
    #example("6.9", title: "Swapping corners of a sail", solution: [
      Reflection in $x=1$ sends $(-2,0)$ to $(4,0)$ and sends $(4,0)$ back to $(-2,0)$. The apex $(1,5)$ is fixed. The three sides therefore return to the same set of segments, with the two sloping sides exchanged.
    ])[Show that the triangle with vertices $(-2,0)$, $(4,0)$ and $(1,5)$ has a vertical axis of symmetry.]
  ]

  #block(breakable: false)[
    #activity([6.9])[A rectangle has corners $(0,0)$, $(6,0)$, $(6,4)$ and $(0,4)$. Find both axes of symmetry. Explain why a diagonal cannot be a mirror for this rectangle. What changes for a square?]
  ]

  #h2[Rotations]

  Trace the pennant and the origin on transparent paper. Pin the tracing at the origin and turn it over the stationary grid. Each point travels along a circular arc. Points farther from the pin travel farther, but every point away from the pin turns through the same angle.

  #block(breakable: false)[
    #definition("Rotation")[
      A rotation is specified by a centre, an angle and a direction. We take anticlockwise angles as positive and clockwise angles as negative. The centre remains fixed. Every other point keeps its distance from the centre. All lengths, angles and the orientation of a figure are preserved.
    ]
  ]

  #plane((-4,5,1),(-1,5,1),(path,dot,label)=>{
    shape(path,flag)
    shape(path,flag.map(((x,y))=>(-y,x)),broken:true)
    path(((0,0),(4,1)),dashed:true)
    path(((0,0),(-1,4)),dashed:true)
    label(4,1,[B],offset:(3mm,-3mm))
    label(-1,4,[$B'$],offset:(-3mm,-3mm))
    label(0,0,[O],offset:(-3mm,3mm))
  },step:8mm)

  Think of $(x,y)$ as a step of $x$ along the horizontal axis followed by a step of $y$ along the vertical one. On turning the axes' positive directions a quarter turn anticlockwise, right becomes up and up becomes left. This gives the rule $(-y,x)$ used for perpendicular lines in Section 5.

  #block(breakable: false)[
    #example("6.10", title: "A quarter turn about the origin", solution: [
      The rule $(x,y) arrow.r (-y,x)$ sends A to $(-1,1)$, B to $(-1,4)$ and C to $(-3,1)$. Both OB and its image have length $sqrt(17)$. The image of AB points up and the image of AC points left, so the ordered triangle is still anticlockwise.
    ])[Rotate the pennant $90 degree$ anticlockwise about O. Check the distance of B from the centre and the orientation of the image.]
  ]

  #block(breakable: false)[
    #activity([6.10])[Apply the anticlockwise quarter-turn rule twice, then three times, to an arbitrary point $(x,y)$. Which rule represents a clockwise quarter turn? Check using $(2,-5)$.]
  ]

  #h3[Turning about a different centre]

  If the pin is at $K=(h,k)$, describe the point relative to K, turn that displacement, then add K back. This is the same change of origin you used with the mooring posts.

  #block(breakable: false)[
    #example("6.11", title: "A hinged arm", solution: [
      From K to P the displacement is $(5-2,3-1)=(3,2)$. A clockwise quarter turn sends this to $(2,-3)$. Adding the centre gives $P'=(2+2,1-3)=(4,-2)$. Both distances from K are $sqrt(13)$. Applying the turn directly to P would have used the wrong hinge.
    ])[An arm pivots about $K=(2,1)$. Its tip begins at $P=(5,3)$. Locate the tip after a clockwise quarter turn.]
  ]

  #block(breakable: false)[
    #activity([6.11])[A half-turn sends $P=(-3,1)$ to $P'=(7,5)$. Find the centre K. Derive a general formula for a half-turn about $(h,k)$ and use it to check the answer.]
  ]

  #h3[Rotational symmetry]

  Trace a regular hexagon and turn it about its centre. Stop as soon as the outline first matches its original position. The vertices have moved, yet the hexagon occupies the same region. The *order of rotational symmetry* counts the matching positions in one full revolution, including the starting position just once.

  #block(breakable: false)[
    #example("6.12", title: "Counting matches", solution: [
      The six equally spaced vertices give a smallest positive turn of $360 degree/6=60 degree$. The matching angles from zero up to but excluding a full turn are $0 degree$, $60 degree$, $120 degree$, $180 degree$, $240 degree$ and $300 degree$. The order is 6. A single marked vertex must return to itself, so the marked design has order 1.
    ])[Find the order of rotational symmetry of a regular hexagon. What happens if one vertex alone carries a red dot?]
  ]

  #block(breakable: false)[
    #activity([6.12])[Compare a non-square rectangle and a square. Give the smallest positive matching rotation and the order for each. Do their reflections count towards this order?]
  ]

  #h2[Scaling and similarity transformations]

  A large pennant for the clubhouse should have the same proportions as the one on the boat. Place a pin at a point K and stretch each displacement from the pin by the same positive factor. The pin is the *centre of scaling*.

  #block(breakable: false)[
    #definition("Scaling about a centre")[
      For scale factor $s>0$ and centre $K=(h,k)$ the image of $(x,y)$ is
      $ (h+s(x-h), k+s(y-k)). $
      A factor greater than 1 gives an enlargement. A factor between 0 and 1 gives a reduction. The factor 1 leaves every point fixed. About the origin the rule becomes $(s x,s y)$.
    ]
  ]

  #plane((-1,9,1),(-1,7,1),(path,dot,label)=>{
    for (x,y) in flag { path(((0,0),(2*x,2*y)),dashed:true) }
    shape(path,flag)
    shape(path,flag.map(((x,y))=>(2*x,2*y)),broken:true)
    label(0,0,[O],offset:(-3mm,3mm))
    label(4,1,[B],offset:(3mm,3mm))
    label(8,2,[$B'$],offset:(3mm,-3mm))
    label(2,6,[$C'$],offset:(-3mm,-3mm))
  },step:7mm)

  #block(breakable: false)[
    #example("6.13", title: "Which point stays pinned?", solution: [
      About O the three images are $(2,2)$, $(8,2)$ and $(2,6)$. About A, the displacement to B is $(3,0)$ and the displacement to C is $(0,2)$. Doubling these from A gives $(7,1)$ and $(1,5)$, while A remains $(1,1)$. The image triangles have the same side lengths but different positions.
    ])[Double the pennant first about the origin and separately about A. Compare the two sets of image coordinates.]
  ]

  #block(breakable: false)[
    #activity([6.13])[A reduction about $K=(2,-1)$ with factor $1/3$ sends P to $(4,0)$. Recover P. What factor would restore the original area if applied as a length scale to the reduced figure?]
  ]

  #h3[Recognising similarity from measurements]

  For a scaling, subtract the two transformed endpoint coordinates of any side. The centre terms cancel and each difference is multiplied by $s$. The distance formula therefore multiplies every side length by $s$. The SSS similarity test from Section 2 shows that all corresponding angles are preserved.

  A *similarity transformation* preserves shape, multiplying all distances by a common positive factor. It may combine a scaling with translations, rotations or reflections. The perimeter factor is $s$ and the area factor is $s^2$. A reflection in the combination can reverse orientation.

  #block(breakable: false)[
    #example("6.14", title: "Checking a proposed enlargement", solution: [
      The original leg lengths are 3 and 2. The new lengths are 9 and 6, with a right angle between them. SAS similarity gives a factor of 3. The hypotenuse is $3 sqrt(13)$ and the area is $9 times 3=27$ square units. The long leg now points up, so a positive scaling alone could not have produced this image.
    ])[A proposed image has $A'=(0,0)$, $B'=(0,9)$ and $C'=(-6,0)$. Is it similar to the pennant? Could a single positive scaling give this image?]
  ]

  #block(breakable: false)[
    #activity([6.14])[Identify a sequence of moves that takes the original pennant to the image in Example 6.14. Check the intermediate coordinates of B and C after each move.]
  ]

  #h2[Combining transformations]

  The printer has two instructions. Move the original two units right. Turn it a quarter turn anticlockwise about the fixed origin. Does the order matter? Try both sequences with the paper triangle, keeping the pin at the same place on the grid.

  Let $T(x,y)=(x+2,y)$ and $R(x,y)=(-y,x)$. As in Unit 1, the rule nearest the input acts first. Thus $(R compose T)(P)$ means translate P and then rotate its image.

  #block(breakable: false)[
    #example("6.15", title: "Two instructions, two outcomes", solution: [
      Starting with $A=(1,1)$, translation first gives $(3,1)$ and then $(-1,3)$. Rotation first gives $(-1,1)$ and then $(1,1)$. For a general point,
      $ R(T(x,y))&=R(x+2,y)=(-y,x+2), \
        T(R(x,y))&=T(-y,x)=(2-y,x). $
      The first sequence turns the two-unit displacement so it points up. In the second sequence that displacement still points right.
    ])[Track A in both orders. Find a formula for each composite that explains the difference for every point.]
  ]

  #plane((-4,5,1),(0,7,1),(path,dot,label)=>{
    shape(path,flag.map(((x,y))=>(-y,x+2)))
    shape(path,flag.map(((x,y))=>(2 - y,x)),broken:true)
    label(-2,5,[I],offset:(-4mm,0mm))
    label(2,2,[II])
  },step:8mm)

  The solid outline I shows $R compose T$. The broken outline II shows $T compose R$. Compare the two right-angle vertices before looking at the other corners.

  #block(breakable: false)[
    #activity([6.15])[Use the two formulas to find both images of B and of C. Find a single translation carrying outline II to outline I. Does it work for every point of the plane?]
  ]

  #h3[Undoing a sequence of moves]

  Imagine a transparent sheet that you first slid and then turned. To retrace its motion you must first undo the turn. An *inverse transformation* sends every image point back to its original position.

  #align(center)[#data-table(columns:(1.5fr,1.8fr),
    [Move],[Inverse],
    [Translate by $(a,b)$],[Translate by $(-a,-b)$],
    [Reflect in a line],[Reflect in the same line],
    [Rotate by $theta$ about K],[Rotate by $-theta$ about K],
    [Scale by $s>0$ about K],[Scale by $1/s$ about K],
  )]

  #block(breakable: false)[
    #example("6.16", title: "Recovering a missing corner", solution: [
      First undo R by turning clockwise. This sends $(-4,7)$ to $(7,4)$. Undo T by subtracting 2 from the first coordinate, giving $(5,4)$. Checking forwards gives $(7,4)$ and then $(-4,7)$. In symbols,
      $ (R compose T)^(-1)=T^(-1) compose R^(-1). $
    ])[After translation by $(2,0)$ and an anticlockwise quarter turn about O, a point is at $(-4,7)$. Where did it start?]
  ]

  #block(breakable: false)[
    #activity([6.16])[First reflect in the line $y=x$, then translate by $(3,-2)$. The image is $(8,1)$. Recover the original point. Test what happens if you undo the operations in the wrong order.]
  ]

  #h3[Using invariants as a check]

  A drawing can reveal that an instruction is impossible before we try to reconstruct it. Check a corresponding side, then an angle and the orientation of a labelled triangle. Each reflection reverses orientation. Two reflections restore it, even if the figure has moved.

  #block(breakable: false)[
    #example("6.17", title: "Two mirrors make a turn", solution: [
      The first reflection sends $(x,y)$ to $(x,-y)$. The second sends this to $(-x,-y)$. This is a half-turn about O. Every distance is preserved, and the two orientation reversals cancel. It fixes only O, since $(-x,-y)=(x,y)$ requires $x=y=0$.
    ])[Reflect in the horizontal axis and then the vertical axis. Identify the composite, describe its effect on orientation and find its fixed points.]
  ]

  #block(breakable: false)[
    #activity([6.17])[Reflect first in $x=1$ and then in $x=4$. Track $(x,y)$ algebraically. Identify the resulting move and its fixed points. What happens if the order is reversed?]
  ]

  Check your rule on a single point. The dashed lines mark the two mirrors. Each mirror lies halfway between the point it receives and the image it produces.

  #plane((-1,7,1),(0,3,1),(path,dot,label)=>{
    for x in (1,4) { path(((x,0),(x,3)),dashed:true) }
    move(path,(0,1),(2,1))
    move(path,(2,1),(6,1))
    for (x,id) in ((0,[P]),(2,[$P'$]),(6,[$P''$])) { label(x,1,id,offset:(2mm,-4mm)) }
  })

  Here $P=(0,1)$ travels two units to the right and then four more. Would both steps still go to the right if you started at $(3,1)$? The first step would take you left to $(-1,1)$ and the second right to $(9,1)$. The individual steps change, but the total displacement stays the same.

  #pagebreak(weak:true)
  #h2(numbered: false)[Summary of Section 6]

  A position vector starts at the chosen origin. A displacement between two points is the final position vector minus the initial one. Add displacements component by component. The magnitude of $(a,b)$ is $sqrt(a^2+b^2)$.

  #align(center)[#data-table(columns:(1.6fr,1.2fr,1fr),
    [Transformation],[Image of $(x,y)$],[Orientation],
    [Translation by $(a,b)$],[$(x+a,y+b)$],[Preserved],
    [Reflection in $x$-axis],[$(x,-y)$],[Reversed],
    [Reflection in $y=x$],[$(y,x)$],[Reversed],
    [$90 degree$ anticlockwise about O],[$(-y,x)$],[Preserved],
    [$90 degree$ clockwise about O],[$(y,-x)$],[Preserved],
    [Half-turn about O],[$(-x,-y)$],[Preserved],
    [Scaling by $s>0$ about O],[$(s x,s y)$],[Preserved],
  )]

  For a different centre, subtract its coordinates, act on the displacement and add the centre back. A scaling multiplies lengths by $s$ and areas by $s^2$. All other moves in the table preserve distances. Read compositions from right to left and reverse the order when undoing them.

  #h2(numbered: false)[Exercises for Section 6]

  #block(breakable: false)[
    #prompt([6.1])[A boat leaves $A=(-4,2)$, calls at $B=(2,5)$ and stops at $C=(6,2)$. Find both leg vectors and the total displacement. Compare the total distance travelled along the two straight legs with the magnitude of the displacement.]
  ]

  #block(breakable: false)[
    #prompt([6.2])[Let $bold(u)=(2,-3)$ and $bold(v)=(-4,1)$. Find $3 bold(u)-2 bold(v)$ and its magnitude. Find a number $k$ such that $bold(u)+k bold(v)$ points horizontally. Does it point left or right?]
  ]

  #block(breakable: false)[
    #prompt([6.3])[The position vectors of A and B are $(-2,7)$ and $(10,-2)$. Find the point one third of the way from A to B. Find the point one third of the way from B to A. Why do the answers differ?]
  ]

  #pagebreak(weak:true)
  #block(breakable: false)[
    #prompt([6.4])[A reflection sends $P=(-1,2)$ to $P'=(3,6)$. Find the mirror line. Use it to find the image of $(0,0)$ and check that the midpoint of the new pair lies on the mirror.]
  ]

  #block(breakable: false)[
    #prompt([6.5])[Rotate $(6,-1)$ through $90 degree$ anticlockwise about $(2,2)$. Apply the same move a second time. Check the final point by using the midpoint property of a half-turn.]
  ]

  #block(breakable: false)[
    #prompt([6.6])[A regular octagon has alternate vertices coloured red and blue. Find its smallest positive rotational symmetry angle and its order when colours must match. How do both answers change if the colours are removed?]
  ]

  #block(breakable: false)[
    #prompt([6.7])[An enlargement of factor 3 sends $(2,1)$ to $(8,5)$. Find its centre and the image of $(-1,4)$. A panel has area 12 square metres before enlargement. What area does its image have?]
  ]

  #block(sticky:true)[*Checking the printer's proof*]

  Start with the original pennant $A=(1,1)$, $B=(4,1)$, $C=(1,3)$. Let F reflect in the line $y=x$, and let T translate by $(3,-1)$. Use a common coordinate grid for the two images.

  #block(breakable: false)[
    #prompt([6.8])[Draw $T compose F$ and $F compose T$ applied to the pennant. List the two sets of coordinates and describe the orientation of each. Which single translation takes the first image to the second?]
  ]

  #block(breakable: false)[
    #prompt([6.9])[The printer adds an enlargement of factor 2 about O after $T compose F$. Derive the new rule and its inverse. A registration mark on the final sheet is at $(10,6)$. Locate it on the original.]
  ]

  #block(breakable: false)[
    #prompt([6.10])[The final proof shows a right triangle with legs 6 and 4 units and the vertices in anticlockwise order. The printer says that only translations and rotations were added after the enlargement in Exercise 6.9. Assuming the letters still correspond, is this possible? Give an additional move that would explain the change.]
  ]
]
