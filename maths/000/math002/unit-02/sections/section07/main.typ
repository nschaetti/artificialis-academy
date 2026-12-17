#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink = rgb("#18654e")
#let rust = rgb("#be562c")
#let pale = rgb("#e3f3eb")
#let seg(a,b,hidden:false,c:ink) = place(top+left,line(start:a,end:b,stroke:if hidden { (paint:c,thickness:0.85pt,dash:"dashed") } else {1.15pt+c}))
#let tag(x,y,t) = place(top+left,dx:x,dy:y,text(size:10pt,t))
#let locker(diagonal:false) = align(center,block(width:84mm,height:55mm,{
  let a=(10mm,46mm)
  let b=(54mm,46mm)
  let c=(73mm,34mm)
  let d=(29mm,34mm)
  let e=(10mm,13mm)
  let f=(54mm,13mm)
  let g=(73mm,1mm)
  let h=(29mm,1mm)
  for (p,q) in ((a,b),(b,c),(a,e),(b,f),(c,g),(e,f),(f,g),(g,h),(h,e)) {seg(p,q)}
  for p in (a,c,h) {seg(d,p,hidden:true)}
  if diagonal {
    seg(a,c,c:rust,hidden:true)
    seg(a,g,c:rust)
    seg(c,g,c:rust)
  }
  tag(5mm,45mm,[O])
  tag(54mm,48mm,[A])
  tag(75mm,33mm,[B])
  tag(23mm,30mm,[D])
  tag(75mm,0mm,[P])
  tag(4mm,11mm,[E])
  tag(30mm,48mm,[$4$])
  tag(64mm,41mm,[$3$])
  tag(3mm,27mm,[$12$])
}))

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Three-Dimensional Geometry]

  The sailing club needs a tall case for its signal poles. A pole is 13 decimetres long. The case measures only 12 decimetres from floor to lid. Could the pole fit inside with the lid closed? Keep your prediction until we have found a way to measure across the case.

  #h2[Extending geometry into three dimensions]

  Put a finger on the front left corner O of the floor. Move to the right along OA, towards the back along AB and finally up along BP. These three movements take you to the opposite corner P. In the sketch, dashed edges are hidden by the walls. All dimensions are in decimetres.

  #locker()

  #definition("Coordinates in space")[
    Choose an origin and three mutually perpendicular axes $x,y,z$ with the same unit of length. The *ordered triple* $(x,y,z)$ records signed distances in these directions. Here the positive directions are right, back and up, along OA, OD and OE respectively.
  ]

  The edge OD looks shorter than OE, but you cannot read their ratio with a ruler. The drawing compresses depth and height to fit the page. The labels give the actual measurements. In particular, OA and OD meet at a right angle even though the angle on paper looks acute.

  #block(breakable: false)[
    #example("7.1", title: "A corner seen from above", solution: [
      Starting at $O=(0,0,0)$, move 4 units right to $A=(4,0,0)$, then 3 back to $B=(4,3,0)$. Rising 12 gives $P=(4,3,12)$. A plan retains only $(x,y)$, so both B and P appear at $(4,3)$.
    ])[Give the coordinates of A, B and P. Why would a plan of the floor fail to distinguish B from P?]
  ]

  #block(breakable: false)[
    #activity([7.1])[Locate D and E on the sketch and write their triples. A hook is halfway up BP. Locate it in space and describe what you would see directly from above.]
  ]

  #h3[From points to lines and planes]

  Imagine sliding a flat shelf up the case. At height 5 every point of the shelf has $z=5$. Remove the walls in your imagination and extend the shelf indefinitely. You have a *plane*. Two distinct points determine a line. Three points determine a unique plane provided they do not lie on one line. Try balancing a stiff card on three fingertips to see why the last condition matters.

  #block(breakable: false)[
    #example("7.2", title: "Where two walls meet", solution: [
      Only the height is free. The intersection is the vertical line of points $(4,3,z)$ for all real $z$. The edge BP is the segment with $0<=z<=12$. The shelf at $z=5$ meets it at just one point, $(4,3,5)$.
    ])[Describe the intersection of the planes $x=4$ and $y=3$. Which part of it belongs to the case?]
  ]

  #block(breakable: false)[
    #activity([7.2])[Describe the entire plane of the floor and the part occupied by the case. Does $(-1,2,0)$ lie in each? Do OA and BP meet if extended?]
  ]

  #h2[Elementary solid objects]

  Hold a carton and run a finger over a flat panel, along a fold and into a corner. You have touched a *face*, an *edge* and a *vertex*. A solid bounded entirely by flat polygonal faces is a *polyhedron*. We count each shared edge once. A *cuboid* has six rectangular faces. A *cube* is the special case in which all six are squares.

  #definition("Prisms and pyramids")[
    A *prism* has two congruent, parallel polygonal ends joined by parallelograms. In a right prism these side faces are rectangles. A *pyramid* has one polygonal base and triangular faces meeting at an apex outside the base plane. The height is the perpendicular distance between the base planes or from apex to base plane.
  ]

  #block(breakable: false)[
    #example("7.3", title: "Counting without seeing the back", solution: [
      The tent has two ends and three rectangles, giving 5 faces. Each end contributes 3 edges and 3 vertices. Three more edges join corresponding vertices, giving 9 edges and 6 vertices. The pyramid also has 5 faces, but has $4+4=8$ edges and $4+1=5$ vertices.
    ])[A tent has two triangular ends and a rectangular floor. Count the faces, edges and vertices of the closed triangular prism. Compare it with a square pyramid.]
  ]

  #block(breakable: false)[
    #activity([7.3])[Count faces, edges and vertices for a cuboid and a pentagonal prism. Predict the three counts for a prism with an $n$-sided base.]
  ]

  #h3[Reading slices of a solid]

  A *cross-section* is the shape exposed by a plane cut. Slice a round candle parallel to its base. A right circular *cylinder* gives the same disc at every interior height. In a right circular *cone* the discs shrink to the apex directly above the base centre. A *sphere* consists of points at a fixed distance $r$ from a centre. The sphere and its interior form a ball. We use “volume of a sphere” for the volume enclosed.

  #block(breakable: false)[
    #example("7.4", title: "A cut halfway up", solution: [
      The cylinder gives $pi times 6^2=36 pi$ square centimetres. In a vertical section through the axis of the cone, the small triangle above the cut is similar to the full triangle. Half the height gives half the radius. The disc has area $pi times 3^2=9 pi$ square centimetres.
    ])[A cylinder and a cone each have radius 6 cm and height 10 cm. Find the areas exposed by horizontal cuts 5 cm above the base.]
  ]

  #block(breakable: false)[
    #activity([7.4])[A ball of radius 5 cm is cut 3 cm above its centre. Draw a section through the centre perpendicular to the cut. Find the radius of the exposed disc. Would cutting 3 cm below the centre change the result?]
  ]

  #h2[Surface area]

  How much sheet material would make the case? Imagine cutting along selected edges and unfolding the faces without stretching them. The resulting flat pattern is a *net*. Its area equals the area of the surface you unfolded. For now ignore material thickness, seams and waste.

  #align(center,block(width:56mm,height:72mm,{
    for (x,w,t) in ((0,4,[4]),(4,3,[3]),(7,4,[4]),(11,3,[3])) {
      place(top+left,dx:x*4mm,dy:12mm,rect(width:w*4mm,height:48mm,stroke:0.9pt+ink,inset:0pt,align(center+horizon,text(size:9pt,[$#t times 12$]))))
    }
    for y in (0mm,60mm) {
      place(top+left,dy:y,rect(width:16mm,height:12mm,stroke:0.9pt+ink,fill:pale,inset:0pt,align(center+horizon,[$4 times 3$])))
    }
  }))

  Fold the strip into a tube and bring the two end panels into place. The drawing identifies the panels by their dimensions in decimetres and is drawn to scale. Trace a finger along the upper edge of the strip. Its length is the perimeter of the base.

  #definition("Surface area of a closed right prism")[
    Let $B$ be the area of one base, $p$ its perimeter and $h$ the distance between the bases. The two bases contribute $2B$ and the strip of side faces contributes $p h$. Thus $S=2B+p h$.
  ]

  #block(breakable: false)[
    #example("7.5", title: "Sheet material for the case", solution: [
      The base area is $4 times 3=12$ square decimetres and the perimeter is $2(4+3)=14$ decimetres. Hence $S=2 times 12+14 times 12=192$ square decimetres. Remove one end panel to get $192-12=180$ square decimetres.
    ])[Find the surface area of the closed case. How much material is needed if the lid is omitted?]
  ]

  #block(breakable: false)[
    #activity([7.5])[A closed right prism is 8 cm long. Each end is a right triangle with legs 3 cm and 4 cm. Sketch its net and find its surface area.]
  ]

  #h3[Unrolling a cylinder]

  Take the paper label off a cylindrical tin. One edge of the rectangle goes all the way round the tin, so its length is the circumference $2 pi r$. The other edge is the height $h$. Adding two discs to the label gives the area of a closed cylinder,
  $ S=2 pi r h+2 pi r^2. $

  #block(breakable: false)[
    #example("7.6", title: "A wraparound label", solution: [
      The radius is 4 cm. The circumference is $8 pi$ cm. The overlap adds 1 cm to the width, so the area is $10(8 pi+1) approx 261.3$ square centimetres. The circular ends remain bare.
    ])[A tin is 8 cm in diameter and 10 cm tall. A label covers the full height with a 1 cm overlap. How much paper does one label require?]
  ]

  #block(breakable: false)[
    #activity([7.6])[Find the total outer area of the closed tin before labelling. Why would adding the areas of the two ends to the paper area overestimate it?]
  ]

  #h3[Which height belongs to the surface?]

  A square pyramid with its apex directly over the centre has four congruent triangular side faces. Each face has a *slant height* $s$ measured from the apex to the midpoint of a base edge. The vertical height $h$ lies inside the pyramid. For base side $a$, the distance from the centre to the midpoint is $a/2$, so $s^2=h^2+(a/2)^2$.

  #block(breakable: false)[
    #example("7.7", title: "A square roof", solution: [
      The slant height is $sqrt(12^2+5^2)=13$ cm. Each triangle has area $10 times 13/2=65$ square centimetres. Paint covers $4 times 65=260$ square centimetres. The base is open.
    ])[The base of a model roof is a square of side 10 cm. The apex is 12 cm above its centre. Find the area to paint on the four sloping faces.]
  ]

  #block(breakable: false)[
    #activity([7.7])[A closed square pyramid has base side 6 cm and vertical height 4 cm. Find its total area. Why would using a lateral edge as the height of a face give too large a value?]
  ]

  A vertical cut through the axis of a cone reveals the same right triangle, with radius $r$ in place of the half-width. Slice the curved surface along a sloping line and open it out. The resulting sector has radius $s$ and arc length $2 pi r$.

  #align(center,block(width:94mm,height:42mm,{
    seg((3mm,34mm),(24mm,6mm))
    seg((24mm,6mm),(45mm,34mm))
    seg((3mm,34mm),(45mm,34mm))
    seg((24mm,6mm),(24mm,34mm),hidden:true,c:rust)
    seg((24mm,31mm),(27mm,31mm))
    seg((27mm,31mm),(27mm,34mm))
    tag(18mm,21mm,[$h$])
    tag(37mm,17mm,[$s$])
    tag(34mm,35mm,[$r$])
    let o=(73mm,21mm)
    let pt(t)=(73mm+18mm*calc.cos(t),21mm+18mm*calc.sin(t))
    seg(o,pt(-108deg))
    seg(o,pt(108deg))
    for i in range(72) {seg(pt((-108+3*i)*1deg),pt((-105+3*i)*1deg),c:rust)}
    tag(65mm,10mm,[$s$])
    tag(79mm,19mm,[$2 pi r$])
  }))

  The sector occupies the fraction $(2 pi r)/(2 pi s)=r/s$ of a full disc of radius $s$. Multiplying this fraction by $pi s^2$ gives the curved area $pi r s$. Include the base only when it is part of the surface.

  #block(breakable: false)[
    #example("7.8", title: "Cutting a conical hood", solution: [
      The slope length is $s=sqrt(3^2+4^2)=5$ cm. The area is $pi times 3 times 5=15 pi$ square centimetres. Use $3/5$ of a full turn, or $216 degree$, as in the diagram.
    ])[A hood has radius 3 cm and height 4 cm. Find its curved area and the angle of the sector to cut from card.]
  ]

  #block(breakable: false)[
    #activity([7.8])[A cone has base diameter 10 cm and height 12 cm. Find its slant height, its curved area and its total area including the base.]
  ]

  #h3[A surface that will not lie flat]

  Try flattening a piece of orange peel. It splits or distorts. A sphere has no exact flat net. One way to remember the standard result $S=4 pi r^2$ is to imagine the sphere fitting snugly inside a cylinder. The cylinder's curved area is $2 pi r times 2r$, exactly the area of the sphere. The equality is a geometric theorem that we use here without proof.

  #block(breakable: false)[
    #example("7.9", title: "Coating a buoy", solution: [
      Convert before squaring. The radius is $0.30$ m, so $S=4 pi(0.30)^2=0.36 pi approx 1.13$ square metres.
    ])[A spherical buoy is 60 cm across. Find its area in square metres.]
  ]

  #block(breakable: false)[
    #activity([7.9])[A ball of radius 6 cm is cut in half. Find the total area of one piece, including the cut. By how much does the combined area increase?]
  ]

  #h2[Volume]

  A sheet of card can wrap the case. To measure the space inside, imagine packing it with unit cubes. A *cubic decimetre* is the volume of a cube of side 1 dm. It equals one litre. Since ten cubes of side 1 cm fit along each edge of this cube, it contains $10 times 10 times 10=1000$ cubic centimetres.

  #definition("Volume of a prism or cylinder")[
    If every slice parallel to the base has the same area $B$ throughout a perpendicular height $h$, the volume is $V=B h$. For a cuboid this gives length times width times height. For a circular cylinder it gives $pi r^2 h$.
  ]

  #block(breakable: false)[
    #example("7.10", title: "Filling the case", solution: [
      One layer contains $4 times 3=12$ unit cubes. Twelve layers hold $12 times 12=144$ cubic decimetres, or 144 litres. There are $144-90=54$ litres left. This figure alone cannot tell us whether a rigid pole will fit.
    ])[Take the measurements of our case as internal dimensions. What volume is available? How much remains empty if 90 litres are occupied?]
  ]

  #block(breakable: false)[
    #activity([7.10])[A cylindrical rain gauge of internal diameter 20 cm contains water to a depth of 8 cm. Express the volume in litres. How much deeper will the water be if you add another litre?]
  ]

  #h3[Solids that taper to a point]

  Imagine joining the centre of a cube of side $a$ to every vertex. Each face becomes the base of a pyramid of height $a/2$. The six congruent pyramids fill the cube. Each therefore has volume
  $ a^3/6 = 1/3 a^2 dot a/2. $
  This explains the factor $1/3$ for this particular pyramid. The general result for any pyramid or circular cone is $V=B h/3$. To see why the same fraction is plausible for both, recall the cut halfway up a cone. At a fraction $t$ of the distance from apex to base, lengths scale by $t$ and the slice area is $t^2 B$ in either solid. With matching base areas and heights, layers at every level match in area.

  #block(breakable: false)[
    #example("7.11", title: "A funnel and a measuring tube", solution: [
      The funnel holds $pi times 6^2 times 12/3=144 pi$ cubic centimetres. Divide by the receiving area $36 pi$ to get 4 cm. With the same base area, the cylinder needs only one third of the height.
    ])[A conical funnel has radius 6 cm and depth 12 cm. If one full funnel empties into a cylinder of radius 6 cm, how high does the water rise?]
  ]

  #block(breakable: false)[
    #activity([7.11])[A pyramid has a rectangular base measuring 8 cm by 9 cm and volume 360 cubic centimetres. Find its perpendicular height. How much space would a prism on the same base with this height occupy?]
  ]

  #h3[How much space does a ball occupy?]

  Imagine dividing the surface into many tiny patches and joining each patch to the centre. Each piece resembles a narrow pyramid with height nearly $r$. Adding the estimates gives $1/3 times 4 pi r^2 times r$. This picture motivates the exact formula $V=4/3 pi r^3$. A proof would need to control the error as the patches shrink.

  #block(breakable: false)[
    #example("7.12", title: "A ball in a packing tube", solution: [
      The tube has radius $r$ and height $2r$, so its volume is $2 pi r^3$. Dividing the ball's volume by this gives $(4 pi r^3/3)/(2 pi r^3)=2/3$. The fraction is independent of the radius.
    ])[What fraction of a tightly fitting cylindrical tube is occupied by one ball?]
  ]

  #block(breakable: false)[
    #activity([7.12])[A solid sphere of radius 3 cm is fully submerged in a cylindrical vessel of internal radius 6 cm. How far does the water rise if none spills?]
  ]

  #h2[Distances in three-dimensional space]

  Return to the signal pole. Could it lie along the diagonal of the largest wall? That wall measures 4 dm by 12 dm, so even its diagonal is only $sqrt(160) approx 12.65$ dm. To gain any more length, the pole must leave the wall.

  #locker(diagonal:true)

  Look for two right triangles. The first, OAB, lies on the floor. The second, OBP, stands upright on the floor diagonal OB. Why is the second triangle right-angled? BP is perpendicular to the floor, so it is perpendicular to every line in the floor through B, including OB.

  #block(breakable: false)[
    #example("7.13", title: "Will the pole fit?", solution: [
      On the floor, $O B^2=4^2+3^2=25$, so $O B=5$ dm. Now $O P^2=5^2+12^2=169$, giving $O P=13$ dm. The ideal segment fits exactly. A real pole would need clearance at its ends and room for its thickness.
    ])[Find the length OP and decide whether a 13 dm pole fits. Model the pole as a straight segment of negligible thickness.]
  ]

  No pair of points in the case can be farther apart. Their differences in the three directions are at most 4, 3 and 12 in magnitude. Opposite corners attain all three bounds at once.

  #block(breakable: false)[
    #activity([7.13])[A shelf is fitted 2 dm below the lid and spans the whole case. What is the longest ideal rod that fits below it? Could a 12 dm rod fit diagonally there?]
  ]

  #h3[Measuring between arbitrary points]

  Translate the starting point $A=(x_1,y_1,z_1)$ to the origin as in Section 6. The same translation sends $B=(x_2,y_2,z_2)$ to the end of the *displacement vector*
  $ (Delta x, Delta y, Delta z)=(x_2-x_1,y_2-y_1,z_2-z_1). $
  The horizontal part has squared length $(Delta x)^2+(Delta y)^2$. A second application of Pythagoras adds $(Delta z)^2$. Since a translation preserves distances, this gives the original length.

  #definition("Distance in space")[
    In perpendicular Cartesian axes with a common unit, the distance is the magnitude of the displacement,
    $ d(A,B)=sqrt((x_2-x_1)^2+(y_2-y_1)^2+(z_2-z_1)^2). $
  ]

  #block(breakable: false)[
    #example("7.14", title: "A cable across the harbour", solution: [
      Subtract the starting coordinates to get $(6,3,6)$. The cable length is $sqrt(36+9+36)=9$ m. In the reverse direction the vector is $(-6,-3,-6)$ and the length is unchanged.
    ])[Coordinates in metres give the positions of a sensor $A=(-2,1,-3)$ and a support $B=(4,4,3)$. Find the displacement from A to B and the length of a taut straight cable between them.]
  ]

  #block(breakable: false)[
    #activity([7.14])[A second support is at $(4,4,z)$, exactly 9 m from the same sensor. Find both possible heights. Which is above the water if the surface is $z=0$?]
  ]

  #h2[Scaling in three dimensions]

  The club wants a small model of its case. Imagine building the full case out of copies of a half-scale model. Two copies fit along the width, two along the depth and two along the height. Count the copies visible on the front face, then count all the copies, including the ones behind.

  #definition("The square–cube law")[
    For similar solids with positive linear scale factor $k$, corresponding lengths multiply by $k$, areas by $k^2$ and volumes by $k^3$. Each independent length in a product contributes one factor of $k$.
  ]

  #block(breakable: false)[
    #example("7.15", title: "A half-scale model", solution: [
      The diagonal becomes $13/2=6.5$ dm. Each face has one quarter of its old area, so the model has area $192/4=48$ square decimetres. Eight models fill the original space, giving $144/8=18$ cubic decimetres each.
    ])[Use the closed case of area 192 square decimetres and volume 144 cubic decimetres. Find the diagonal, surface area and volume of its half-scale model.]
  ]

  #block(breakable: false)[
    #activity([7.15])[A builder doubles only the height of the original case. Calculate the new volume and surface area. Why does the square–cube law with $k=2$ fail here?]
  ]

  #h3[Working backwards from capacity]

  When the required volume is known, first find the linear factor by taking a cube root. You can then predict the surface cost. State what you assume about the material. A thin coating of fixed thickness follows surface area approximately, whereas a solid object of unchanged density has mass proportional to volume.

  #block(breakable: false)[
    #example("7.16", title: "Comparing two spherical buoys", solution: [
      The volume ratio gives $k=root(3,27)=3$. The larger buoy has three times the diameter and 27 times the mass. At the same coverage per litre it needs $3^2=9$ times as much paint.
    ])[One solid buoy displaces 27 times as much water as another when both are completely submerged. If their densities are equal, compare their diameters, masses and paint requirements.]
  ]

  #block(breakable: false)[
    #activity([7.16])[A similar tank must hold twice as much water. A supplier budgets 50% more material for the walls, lid and base. Is that enough at constant thickness? Treat the walls as thin.]
  ]

  #pagebreak(weak:true)
  #h2(numbered: false)[Summary of Section 7]

  A point in space needs three coordinates. Holding one coordinate constant gives a plane parallel to a coordinate plane or coinciding with it. Holding two constant gives a line. To measure a straight displacement, subtract corresponding coordinates and take the square root of the sum of their squared differences.

  #align(center,table(columns:3,inset:5pt,stroke:0.45pt+ink,
    table.header([*Solid*],[*Closed surface area*],[*Volume*]),
    [Right prism],[$2B+p h$],[$B h$],
    [Right cylinder],[$2 pi r (r+h)$],[$pi r^2 h$],
    [Pyramid],[$B +$ area of side faces],[$B h/3$],
    [Right cone],[$pi r (r+s)$],[$pi r^2 h/3$],
    [Sphere],[$4 pi r^2$],[$4 pi r^3/3$],
  ))

  Here $B$ and $p$ are base area and perimeter. Use the perpendicular height $h$ for volume and the slant height $s=sqrt(r^2+h^2)$ for the curved surface of a right cone. Remove open or joined faces when counting exposed area. Check that area has square units and volume has cubic units.

  For similar solids, a length ratio $k$ gives an area ratio $k^2$ and a volume ratio $k^3$. Check that all directions scale alike before using these powers.

  #h2(numbered: false)[Exercises for Section 7]

  Give exact answers before rounding. Sketch the solid and mark the dimensions you use.

  #block(breakable: false)[
    #prompt([7.1])[A box occupies $-2<=x<=4$, $1<=y<=5$ and $0<=z<=3$. Describe the face $y=5$ by its four vertices. Which edge also satisfies $x=-2$?]
  ]

  #block(breakable: false)[
    #prompt([7.2])[A prism has 18 edges. Identify its base polygon and count its faces and vertices. Could a pyramid have the same number of edges? Explain.]
  ]

  #block(breakable: false)[
    #prompt([7.3])[A closed cylindrical can has height 15 cm and volume $375 pi$ cubic centimetres. Find its radius and the dimensions of each piece in a net. Calculate the total area.]
  ]

  #block(breakable: false)[
    #prompt([7.4])[A square pyramid has base side 12 cm and slant height 10 cm. Find its vertical height, total surface area and volume.]
  ]

  #block(breakable: false)[
    #prompt([7.5])[A solid model consists of a cylinder of radius 3 cm and height 7 cm with a hemisphere of the same radius on top. Find the exterior area including the bottom, and the volume.]
  ]

  #block(breakable: false)[
    #prompt([7.6])[A cone of height 18 cm and base radius 6 cm is cut parallel to its base, 6 cm below the apex. Find the volume remaining after the small cone is removed.]
  ]

  #block(breakable: false)[
    #prompt([7.7])[A drone flies from $(-3,2,1)$ to $(1,-2,8)$ in metres. Find its displacement and straight-line distance. How much longer is a route that goes vertically first and then straight across horizontally?]
  ]

  #h3(numbered:false)[A new case for the sailing club]

  A closed rectangular case has opposite corners $O=(0,0,0)$ and $P=(6,8,h)$ in decimetres, with edges parallel to the axes and $h>0$. Ignore wall thickness.

  #block(breakable: false)[
    #prompt([7.8])[A 15 dm pole must fit along OP with 2 dm of spare length along that diagonal. Determine $h$ and the capacity in litres.]
  ]

  #block(breakable: false)[
    #prompt([7.9])[Using the exact height from the previous exercise, find the sheet area in square metres. Allow 10% extra for waste. Is a stock of 5 square metres sufficient by area?]
  ]

  #block(breakable: false)[
    #prompt([7.10])[A similar case uses exactly 64% of the original sheet area before waste. Find its capacity as a percentage of the original. Could it still hold the 15 dm pole in any direction? Justify your conclusion.]
  ]

  #panel([Looking back at Unit 2])[
    Return to the landing stage in the introduction. Suppose its two long sides run from $(0,0)$ to $(8,0)$ and from $(0,3)$ to $(8,3)$ in metres. Before reading on, decide where to attach the crosspiece and how to check its direction.

    The midpoints are $(4,0)$ and $(4,3)$. Their displacement $(0,3)$ is vertical on the plan, perpendicular to the horizontal sides. The crosspiece is 3 m long. If one attachment is raised 0.4 m above the other, the same plan now hides a height difference. The required length becomes $sqrt(3^2+0.4^2) approx 3.027$ m.

    That extra 27 mm matters to the carpenter. Whenever you work from a plan, ask which measurements the drawing preserves and which ones you still need.
  ]

]
