#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "../geometry.typ": diagram, accent

#let outline(edge, pts) = {
  for (i,p) in pts.enumerate() { edge(p,pts.at(calc.rem(i+1,pts.len()))) }
}
#let regular(polar,o,r,n,turn:90) = range(n).map(i=>polar(o,r,turn+360*i/n))

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Polygons, Perimeters and Areas]

  A wider platform is planned at the end of the landing stage. The carpenter has two orders to place. One is for a protective strip along the edge. The other is for boards to cover the deck. If a corner is cut away to make room for a ladder, will both orders get smaller?

  #diagram(40,(edge,mark,dot,arrow,arc,polar)=>{
    outline(edge,((5,5),(49,5),(49,33),(5,33)))
    outline(edge,((63,5),(91,5),(91,17),(107,17),(107,33),(63,33)))
    edge((91,5),(107,5),c:accent,dashed:true)
    edge((107,5),(107,17),c:accent,dashed:true)
  })

  Trace the solid boundary with a finger. Which lengths disappear? Which new ones take their place? Keep your prediction until we return to the platform in Subsection 3.4.

  #h2[Understanding polygons]

  #block(breakable: false)[
    #definition("Polygon")[
      A *polygon* is a closed figure formed by straight segments, called *sides* or *edges*. Consecutive sides meet at a *vertex*. We consider simple polygons, whose sides meet only at shared endpoints, and count a new side when the direction changes. A *diagonal* joins two vertices that are not neighbours.
    ]
  ]

  Name a polygon by following its boundary in order. The last vertex connects back to the first. A polygon with $n$ sides has $n$ vertices. A triangle has three sides, a quadrilateral four, a pentagon five, a hexagon six, a heptagon seven and an octagon eight. The general name is an *n-gon*.

  #block(breakable: false)[
    #example("3.1", title: "Counting the corners of a cut-out", solution: [
      Starting at the top left of the second platform, move right, down, right, down, left and up. The six segments form a hexagon. The two dashed segments show the old boundary and do not count as sides of the new deck.
    ])[Classify the second platform by its number of sides. Include the corner that points into the deck.]
  ]

  #block(breakable: false)[
    #activity([3.1])[Draw a pentagon ABCDE with the letters in order. List its diagonals from A, then list all the diagonals without repeats. How many does a triangle have?]
  ]

  #h3[Two ways to sort polygons]

  #diagram(45,(edge,mark,dot,arrow,arc,polar)=>{
    outline(edge,regular(polar,(18,21),16,5))
    outline(edge,((40,33),(44,13),(59,5),(72,21),(69,33)))
    outline(edge,((79,33),(79,7),(93,21),(108,7),(108,33)))
    edge((79,7),(108,7),c:accent,dashed:true)
    for (x,id) in ((18,[I]),(56,[II]),(94,[III])) { mark((x,40),id) }
  })

  A *convex* polygon contains the whole segment joining any two points of its region, including the boundary. A *concave* polygon has an inward corner with an interior angle greater than $180 degree$. In III the dashed diagonal passes outside the region. Try finding such a diagonal in I or II.

  A *regular* polygon has all sides equal and all interior angles equal. Otherwise it is *irregular*. These classifications answer different questions. Both I and II are convex, but only I is regular.

  #block(breakable: false)[
    #example("3.2", title: "Testing both requirements", solution: [
      A rectangle measuring 6 cm by 4 cm has four right angles but two different side lengths. A diamond with four equal sides and angles of $60 degree$ and $120 degree$ has unequal angles. Both are irregular even though each passes one test.
    ])[Give one quadrilateral with equal angles that is irregular and another with equal sides that is irregular.]
  ]

  #block(breakable: false)[
    #activity([3.2])[Draw a regular hexagon. Move one vertex a little towards the centre, keeping both adjoining sides straight. Which classification changes first, regularity or convexity? How far must the vertex go before there is an inward corner?]
  ]

  #h2[Quadrilaterals]

  Suppose a supplier asks whether a square panel belongs with the rectangles or with the panels that have four equal sides. To answer, we need to decide what each name requires. A figure may meet several definitions at once.

  #diagram(68,(edge,mark,dot,arrow,arc,polar)=>{
    outline(edge,((7,22),(15,6),(35,6),(27,22)))
    outline(edge,((42,6),(70,6),(70,22),(42,22)))
    outline(edge,((82,4),(102,4),(102,24),(82,24)))
    outline(edge,((5,48),(20,38),(35,48),(20,58)))
    outline(edge,((40,57),(47,40),(62,40),(72,57)))
    outline(edge,((92,36),(104,44),(92,59),(80,44)))
    for (x,y,id) in ((20,29,[I]),(56,29,[II]),(92,29,[III]),(20,64,[IV]),(56,64,[V]),(92,64,[VI])) { mark((x,y),id) }
  })

  #align(center)[#data-table(columns:(1.1fr,2.2fr),
    [Family],[Defining property used here],
    [Parallelogram],[Both pairs of opposite sides are parallel.],
    [Rectangle],[Four right angles.],
    [Square],[Four right angles and four equal sides.],
    [Rhombus],[Four equal sides.],
    [Trapezium],[At least one pair of opposite sides is parallel.],
    [Kite],[The sides can be grouped into two pairs of equal adjacent sides.],
  )]

  We use inclusive definitions. Some books require a trapezium to have exactly one pair of parallel sides, or a kite to have two distinct side lengths. Check which convention is being used when comparing answers.

  #block(breakable: false)[
    #example("3.3", title: "Sorting the six panels", solution: [
      I, II, III and IV have two pairs of parallel sides. V has one pair. VI has none. Thus the first five are trapeziums under our convention. III, IV and VI have the two pairs of equal adjacent sides required of a kite.
    ])[The panels I to VI illustrate the six families in table order. Take I to be an oblique parallelogram with unequal adjacent sides, II a non-square rectangle, IV a non-square rhombus, V a trapezium with exactly one parallel pair and VI a kite with no parallel sides. Which panels are trapeziums? Which are kites?]
  ]

  #block(breakable: false)[
    #activity([3.3])[List all the families in the table that contain a square. Give an example showing why a rectangle need not be a rhombus and why a rhombus need not be a rectangle.]
  ]

  #h3[Proving a family relationship]

  A sketch suggests that every rhombus is a parallelogram. The definition of a rhombus mentions only lengths. How could equal lengths tell us anything about directions? Draw a diagonal and use the congruence tests of Section 2.

  #diagram(46,(edge,mark,dot,arrow,arc,polar)=>{
    outline(edge,((20,23),(56,6),(92,23),(56,40)))
    edge((20,23),(92,23),c:accent,dashed:true)
    for (p,id) in (((16,23),[A]),((56,2),[B]),((96,23),[C]),((56,44),[D])) { mark(p,id) }
  })

  #block(breakable: false)[
    #example("3.4", title: "From equal lengths to parallel sides", solution: [
      Compare ABC and CDA. We have $A B=C D$, $B C=D A$ and the common side AC. SSS gives congruence in the stated order. Thus $angle B A C=angle D C A$. These are alternate interior angles, so AB is parallel to CD. Similarly $angle B C A=angle D A C$ gives BC parallel to AD.
    ])[Prove that the opposite sides of rhombus ABCD are parallel.]
  ]

  Here we used the reverse of an angle fact from Section 1. Through C draw the line parallel to AB. It makes the required alternate angle with AC. On that side of AC only one ray from C makes this angle, so CD must follow the parallel.

  #block(breakable: false)[
    #activity([3.4])[Draw a rectangle PQRS. Explain why PQ and RS are parallel using QR as a transversal. Show that the rectangle is a parallelogram. Which additional fact makes it a square?]
  ]

  #h2[Angles in polygons]

  A triangle has angle sum $180 degree$. A diagonal cuts a convex quadrilateral into two triangles. At either end of the diagonal the two smaller angles fit back together, so the four original angles sum to $360 degree$. What happens when we add a side?

  #diagram(48,(edge,mark,dot,arrow,arc,polar)=>{
    for (x,n) in ((19,4),(56,5),(93,6)) {
      let pts=regular(polar,(x,21),17,n)
      outline(edge,pts)
      for j in range(2,n - 1) { edge(pts.first(),pts.at(j),c:accent,dashed:true) }
      mark((x,43),[$n=#n$])
    }
  })

  Pick one vertex of a convex $n$-gon. Draw a diagonal from it to every vertex except itself and its two neighbours. The $n-3$ diagonals split the polygon into $n-2$ triangles. All their angles contribute to the original corners, so the interior angle sum is
  $ S=(n-2) times 180 degree. $

  The formula also holds for simple concave polygons. The same counting works once we divide the region into triangles using interior diagonals. For a concave shape a fan from an arbitrary vertex can run outside the figure, so choose the cuts with care.

  #block(breakable: false)[
    #example("3.5", title: "The inward corner of the platform", solution: [
      The hexagon has angle sum $4 times 180 degree=720 degree$. Five right angles use $450 degree$. The sixth interior angle measures $720 degree-450 degree=270 degree$. The small right angle at that corner belongs to the missing piece.
    ])[Return to the second platform. Five interior angles are right angles. Find the sixth by subtraction.]
  ]

  #block(breakable: false)[
    #activity([3.5])[A pentagon has angles $95 degree$, $125 degree$, $100 degree$, $80 degree$ and $x$. Find $x$. A second polygon has interior angle sum $1260 degree$. How many sides does it have?]
  ]

  #h3[Walking round the boundary]

  Imagine walking anticlockwise around a convex polygon. At each vertex you turn from the forward extension of one side onto the next side. This turn is the *exterior angle*. After one circuit you face your original direction, having made one complete turn.

  #diagram(51,(edge,mark,dot,arrow,arc,polar)=>{
    let pts=regular(polar,(51,25),21,6,turn:0)
    outline(edge,pts)
    let p=pts.at(5)
    edge(p,(92,p.last()),dashed:true)
    arc(p,11,0,60)
    mark((77,36),[$60 degree$])
    mark((56,34),[$120 degree$])
  })

  The exterior angles of a convex polygon sum to $360 degree$. We can check this by subtracting the interior sum from $n$ straight angles. For a regular polygon the turns are equal, so
  $ "one exterior angle"= (360 degree)/n, quad "one interior angle"=180 degree-(360 degree)/n. $

  #block(breakable: false)[
    #example("3.6", title: "Recognising a regular polygon by a turn", solution: [
      The turn is $180 degree-156 degree=24 degree$. A full circuit therefore takes $360/24=15$ turns. The polygon has 15 sides. As a check, $15 times 156 degree=2340 degree$, which equals $13 times 180 degree$.
    ])[A regular polygon has interior angles of $156 degree$. Find its number of sides.]
  ]

  #block(breakable: false)[
    #activity([3.6])[Find the interior and exterior angles of a regular octagon. Could a regular convex polygon have an interior angle of $130 degree$? Explain why rounding the side count would be misleading.]
  ]

  #h2[Perimeter and area]

  The protective strip follows the boundary of the platform. The boards cover its surface. Imagine painting the edge with a narrow pen, then filling the interior with square tiles. Each task suggests its own unit of measurement.

  #block(breakable: false)[
    #definition("Length around and space inside")[
      The *perimeter* $P$ of a polygon is the sum of its side lengths. Its *area* $A$ measures the region it encloses. A square of side one unit has area one square unit. Regions that meet only along their boundaries have areas that add without any overlap being counted twice.
    ]
  ]

  #diagram(46,(edge,mark,dot,arrow,arc,polar)=>{
    for (x,w,h) in ((8,6,2),(72,4,3)) {
      for i in range(1,w) { edge((x+8*i,9),(x+8*i,9+8*h),c:accent,dashed:true) }
      for j in range(1,h) { edge((x,9+8*j),(x+8*w,9+8*j),c:accent,dashed:true) }
      outline(edge,((x,9),(x+8*w,9),(x+8*w,9+8*h),(x,9+8*h)))
      mark((x+4*w,39),if w==6 {[I]} else {[II]})
    }
  })

  #block(breakable: false)[
    #example("3.7", title: "Rearranging twelve tiles", solution: [
      Both rectangles contain twelve tiles, so each has area $12 " m"^2$. The first boundary measures $6+2+6+2=16$ m. The second measures $4+3+4+3=14$ m. An edge shared by two tiles is inside the rectangle and contributes nothing to its perimeter.
    ])[Each small square measures 1 m on a side. Which rectangle needs more edging? Which needs more tiles?]
  ]

  #block(breakable: false)[
    #activity([3.7])[Use 16 m of edging to outline a rectangle with whole-metre side lengths. List all possible dimensions, counting a rotated rectangle only once. Which encloses the greatest area? Does knowing the perimeter determine the area?]
  ]

  #h3[Choosing a square unit]

  A metre contains 100 centimetres. Imagine dividing each side of a one-metre square into 100 equal intervals. The square has 100 rows, each containing 100 square centimetres. Thus
  $ 1 " m"^2=100 times 100 " cm"^2=10 000 " cm"^2. $
  Every time you convert an area, apply the length conversion in both directions across the surface.

  #block(breakable: false)[
    #example("3.8", title: "A sample of decking", solution: [
      A 40 cm by 25 cm sample covers $40 times 25=1000$ square centimetres. Dividing by 10 000 gives $0.10$ square metres. Converting the sides first gives $0.40 times 0.25=0.10$ square metres as well.
    ])[Find the area in square metres of a rectangular sample measuring 40 cm by 25 cm. Check by converting in a different order.]
  ]

  #block(breakable: false)[
    #activity([3.8])[A label gives a tile area of $625 " cm"^2$. Express this in square metres. If the tile is square, find its side in metres and check by squaring.]
  ]

  #h3[Cutting away a corner]

  The platform is 5.5 m long and 3.5 m wide. The carpenter removes a rectangle 2 m by 1.5 m from the top right. The dashed line is a possible cut for calculating the area. It is not part of the boundary.

  #diagram(58,(edge,mark,dot,arrow,arc,polar)=>{
    outline(edge,((23,9),(65,9),(65,27),(89,27),(89,51),(23,51)))
    edge((23,27),(65,27),c:accent,dashed:true)
    for (p,id) in (((56,55),[5.5 m]),((15,30),[3.5 m]),((73,18),[1.5 m]),((77,23),[2 m]),((44,18),[I]),((56,39),[II])) { mark(p,id) }
  })

  #block(breakable: false)[
    #example("3.9", title: "The two orders for the carpenter", solution: [
      The original perimeter is $2(5.5+3.5)=18$ m. The cut removes 2 m and 1.5 m of boundary and introduces exactly those lengths again. The edging order stays at 18 m.
  
      Region I measures 3.5 m by 1.5 m and region II measures 5.5 m by 2 m. Together they cover $5.25+11=16.25$ square metres. The original area was $19.25$ square metres. The boards now cover 3 square metres less.
    ])[Calculate the new perimeter and area. Compare each with the uncut rectangle. Assume every exposed edge receives a strip.]
  ]

  #block(breakable: false)[
    #activity([3.9])[Check the area by subtracting the missing piece. Then move the same cut-out to the middle of the long top edge, keeping its 2 m side along that edge. Find the area and perimeter of the new platform.]
  ]

  #h2[Deriving elementary area formulas]

  A rectangle of whole-number dimensions $b$ and $h$ has $h$ rows of $b$ unit squares, so $A=b h$. Subdividing the squares into smaller equal squares lets us use the same reasoning for fractional measurements. We can now build other formulas by moving pieces without changing their total area.

  #diagram(46,(edge,mark,dot,arrow,arc,polar)=>{
    for x in (5,62) {
      outline(edge,((x,35),(x+32,35),(x+44,9),(x+12,9)))
      edge((x+12,9),(x+12,35),dashed:true,c:accent)
      edge((x+12,31),(x+16,31),c:accent)
      edge((x+16,31),(x+16,35),c:accent)
      mark((x+17,21),[$h$])
      mark((x+16,40),[$b$])
    }
    edge((106,9),(106,35),c:accent,dashed:true)
    edge((94,35),(106,35),c:accent,dashed:true)
  })

  Cut the triangle off the left of the parallelogram and slide it to the right, into the dashed space. Its sloping edge fits against the opposite side. The resulting rectangle has the same base $b$ and perpendicular height $h$, so the parallelogram has area $b h$. The height is the distance between the parallel lines containing the bases.

  #block(breakable: false)[
    #example("3.10", title: "A sloping side is not a height", solution: [
      The area is $12 times 4=48$ square centimetres. The 5 cm sloping side contributes to the boundary instead. The perimeter is $2(12+5)=34$ cm. Using 5 as the height would count an extra 12 square centimetres.
    ])[A parallelogram has base 12 cm, adjacent side 5 cm and perpendicular height 4 cm to that base. Calculate its area and perimeter.]
  ]

  #block(breakable: false)[
    #activity([3.10])[A parallelogram has sides 8 cm and 6 cm. The height to the 8 cm base is 4.5 cm. Find the height to the 6 cm base. Why can the two heights differ?]
  ]

  #h3[Using a second copy]

  Make a copy of a triangle and turn it through half a revolution about the midpoint of a side other than the base. The two copies fit into a parallelogram. In the first drawing, the dashed edges complete the second copy. The same trick works with a trapezium in the second drawing.

  #diagram(47,(edge,mark,dot,arrow,arc,polar)=>{
    outline(edge,((4,34),(35,34),(16,10)))
    edge((16,10),(47,10),c:accent,dashed:true)
    edge((47,10),(35,34),c:accent,dashed:true)
    edge((16,10),(16,34),dashed:true)
    mark((12,25),[$h$])
    mark((20,39),[$b$])
    outline(edge,((58,34),(86,34),(79,10),(64,10)))
    edge((79,10),(107,10),c:accent,dashed:true)
    edge((107,10),(101,34),c:accent,dashed:true)
    edge((101,34),(86,34),c:accent,dashed:true)
    edge((64,10),(64,34),dashed:true)
    mark((68,23),[$h$])
    for (p,id) in (((71,5),[$a$]),((93,5),[$b$]),((72,39),[$b$]),((94,39),[$a$])) { mark(p,id) }
  })

  In the first drawing the combined base is $b$ and the height is $h$. Each triangle occupies half the parallelogram, so $A=b h/2$. In an obtuse triangle you may have to extend the base to meet the perpendicular from the opposite vertex.

  For the trapezium the parallel sides have lengths $a$ and $b$. The combined base is $a+b$, so each copy has area $(a+b)h/2$. Equivalently, multiply the mean of the two parallel lengths by their perpendicular separation.

  #block(breakable: false)[
    #example("3.11", title: "Checking the formula with a diagonal", solution: [
      The trapezium formula gives $(6+10) times 4/2=32$ square metres. A diagonal divides it into triangles with bases 6 m and 10 m. Each has height 4 m because its opposite vertex lies on the other parallel line. Their areas are 12 and 20 square metres, also giving 32.
    ])[The parallel sides of a plot measure 6 m and 10 m and are 4 m apart. Calculate its area in two ways.]
  ]

  #block(breakable: false)[
    #activity([3.11])[A trapezium of area 54 square centimetres has height 6 cm and one parallel side of length 7 cm. Find the other parallel length. What area would remain if that length shrank to zero with the height unchanged?]
  ]

  #h3[Using the diagonals of a rhombus]

  Recall the construction with equal compass openings at the end of Section 2. The two arc crossings lie on the perpendicular bisector of the segment between the centres. In a rhombus we can take either pair of opposite vertices as the centres because all four sides are equal.

  #diagram(50,(edge,mark,dot,arrow,arc,polar)=>{
    outline(edge,((20,25),(56,5),(92,25),(56,45)))
    edge((20,25),(92,25),c:accent,dashed:true)
    edge((56,5),(56,45),c:accent,dashed:true)
    edge((56,21),(60,21))
    edge((60,21),(60,25))
    mark((38,29),[$d_1/2$])
    mark((50,16),[$d_2/2$])
  })

  Take the diagonal of length $d_1$ as a common base for two triangles. Their heights together make the other diagonal $d_2$ because the diagonals meet at right angles. Adding the two triangle areas gives $A=d_1 d_2/2$.

  #block(breakable: false)[
    #example("3.12", title: "From a pair of diagonals to the boundary", solution: [
      The area is $12 times 16/2=96$ square centimetres. The half-diagonals form right triangles with legs 6 cm and 8 cm. Each side is $sqrt(6^2+8^2)=10$ cm, so the perimeter is 40 cm.
    ])[A rhombus has diagonals of 12 cm and 16 cm. Find its area and perimeter.]
  ]

  #block(breakable: false)[
    #activity([3.12])[The diagonals of a square both measure 10 cm. Use the rhombus formula to find the area. Check it by using Pythagoras to find the side length. Why would the diagonal formula fail for a general rectangle?]
  ]

  #h3[From the centre of a regular polygon]

  Join the centre of a regular polygon to each vertex. The resulting triangles have equal bases and the same perpendicular height, called the *apothem*. The apothem ends at the midpoint of a side. The distance from the centre to a vertex is longer.

  #diagram(58,(edge,mark,dot,arrow,arc,polar)=>{
    let o=(56,28)
    let pts=regular(polar,o,26,6,turn:0)
    outline(edge,pts)
    for p in pts { edge(o,p,dashed:true) }
    let y=28+13*calc.sqrt(3)
    edge(o,(56,y),c:accent)
    edge((56,y - 3),(59,y - 3),c:accent)
    edge((59,y - 3),(59,y),c:accent)
    mark((60,41),[$r$])
    mark((56,55),[$s$])
  })

  If each side is $s$ and the apothem is $r$, the $n$ triangles together have area $n s r/2$. Since $P=n s$, the area is $P r/2$.

  #block(breakable: false)[
    #example("3.13", title: "A regular hexagonal tile", solution: [
      The six central angles are each $60 degree$. Each central triangle has two equal radii and hence two equal base angles, also $60 degree$. It is equilateral, so the radius is 6 cm. The apothem satisfies $r^2=6^2-3^2=27$. Thus $r=3 sqrt(3)$ cm. The perimeter is 36 cm and the area is $36 times 3 sqrt(3)/2=54 sqrt(3)$ square centimetres.
    ])[Calculate the exact area of a regular hexagon of side 6 cm. First show why the six triangles are equilateral.]
  ]

  #block(breakable: false)[
    #activity([3.13])[A regular octagon has side length 5 cm and measured apothem 6.04 cm. Estimate its area. Explain why the result should be given as an approximation.]
  ]

  #h2[Scaling and composite shapes]

  On squared paper draw a rectangle three squares wide and two squares high. Double every length. Before counting, predict how many copies of the original will fit into the new rectangle.

  #diagram(45,(edge,mark,dot,arrow,arc,polar)=>{
    for (x,k) in ((10,1),(53,2)) {
      for i in range(1,3*k) { edge((x+8*i,37 - 16*k),(x+8*i,37),dashed:true) }
      for j in range(1,2*k) { edge((x,37 - 8*j),(x+24*k,37 - 8*j),dashed:true) }
      outline(edge,((x,37),(x+24*k,37),(x+24*k,37 - 16*k),(x,37 - 16*k)))
    }
    edge((77,5),(77,37),c:accent)
    edge((53,21),(101,21),c:accent)
  })

  The new rectangle holds two copies across and two up, making four. Its perimeter goes from 10 to 20 units, while its area goes from 6 to 24 square units.

  #block(breakable: false)[
    #definition("Scaling a polygon")[
      When every length is multiplied by the same positive scale factor $k$, the perimeter becomes $k P$ and the area becomes $k^2 A$.
    ]
  ]

  To see why the rule works beyond rectangles, divide a polygon into triangles. Each base and its perpendicular height are multiplied by $k$. Each triangle therefore has $k^2$ times its original area, and so does their sum. The perimeter is a sum of lengths, each multiplied just once.

  #block(breakable: false)[
    #example("3.14", title: "Reading an area from a plan", solution: [
      At $1:40$ each centimetre represents 40 cm. A plan perimeter of 45 cm represents $45 times 40=1800$ cm or 18 m. Each square centimetre represents $40^2=1600$ square centimetres. The plan area therefore represents $101.5625 times 1600=162500$ square centimetres or 16.25 square metres.
    ])[The cut-corner platform has perimeter 45 cm and area 101.5625 square centimetres on an exact plan at $1:40$. Recover its actual perimeter in metres and its area in square metres.]
  ]

  #block(breakable: false)[
    #activity([3.14])[A printer reduces a plan to 80% of its original width and height. What percentage of the original perimeter and area remain? What factor would restore the original lengths?]
  ]

  #h3[Accounting for an inner boundary]

  A rectangular deck surrounds a rectangular opening for a boat lift. There are now two separate boundaries. Imagine walking round each one. Then look at the surface that must be covered with non-slip material.

  #diagram(60,(edge,mark,dot,arrow,arc,polar)=>{
    outline(edge,((16,9),(96,9),(96,49),(16,49)))
    outline(edge,((41,19),(71,19),(71,39),(41,39)))
    for (p,id) in (((56,5),[8 m]),((9,29),[4 m]),((56,15),[3 m]),((78,29),[2 m]),((56,29),[Lift])) { mark(p,id) }
    edge((41,9),(41,19),dashed:true,c:accent)
    edge((71,9),(71,19),dashed:true,c:accent)
    edge((41,39),(41,49),dashed:true,c:accent)
    edge((71,39),(71,49),dashed:true,c:accent)
  })

  #block(breakable: false)[
    #example("3.15", title: "Subtracting a surface and adding an edge", solution: [
      The outer rectangle covers 32 square metres and the opening removes 6, leaving 26. As a check, the side pieces together cover $(8-3) times 4=20$ square metres. The strips above and below the opening together cover $3 times (4-2)=6$ more.
  
      The outer boundary measures $2(8+4)=24$ m. The inner boundary adds $2(3+2)=10$ m. Thus 34 m of strip is needed if both boundaries are protected.
    ])[Find the deck area in two ways. Find the total length of strip for both boundaries. Explain why the dashed lines are excluded.]
  ]

  The dashed cuts are accounting lines. Adding the perimeters of the four rectangles would count the two sides of each cut, even though no exposed edge exists there.

  #block(breakable: false)[
    #activity([3.15])[The opening is moved until its 3 m side coincides with part of the outer 8 m edge, away from both corners. Find the remaining area and the new boundary length. Explain the change from 34 m.]
  ]

  #h3[From a measurement to an order]

  For a real order we must distinguish the net amount that fits the surface from the amount purchased. Specify the allowance and the size of one pack. Keep the unrounded result until the last step.

  #block(breakable: false)[
    #example("3.16", title: "Ordering complete packs", solution: [
      The allowance is $0.08 times 26=2.08$ square metres. The order must cover $28.08$ square metres. Since $28.08/1.8=15.6$, order 16 packs. Fifteen cover only 27 square metres. Sixteen cover 28.8, leaving 0.72 square metres above the stated requirement.
    ])[The deck around the lift needs an extra 8% of its net area for cutting waste. Each pack covers 1.8 square metres. Find the minimum number of whole packs under this assumption.]
  ]

  #block(breakable: false)[
    #activity([3.16])[Protect both boundaries of the original lift opening and deck using strip sold in 2.4 m lengths. Allow 5% extra on the total 34 m. How many lengths are needed if offcuts can be reused? What practical detail could increase that number?]
  ]

  #h2(numbered: false)[Summary of Section 3]

  Count changes of direction to identify a polygon. A regular polygon has equal sides and equal angles. A simple $n$-gon has interior angle sum $(n-2) times 180 degree$. Each exterior turn of a regular convex polygon is $360 degree/n$.

  #align(center)[#data-table(columns:(1.4fr,1fr,1.6fr),
    [Region],[Area],[What to measure],
    [Rectangle or parallelogram],[$b h$],[Base and perpendicular height],
    [Triangle],[$(b h)/2$],[Base and perpendicular height],
    [Trapezium],[$((a+b)h)/2$],[Parallel sides and separation],
    [Rhombus],[$(d_1 d_2)/2$],[Both diagonals],
    [Regular polygon],[$(P r)/2$],[Perimeter and apothem],
  )]

  Trace all exposed edges for a boundary length. For area, add non-overlapping pieces or subtract missing regions. A scale factor $k$ acts once on lengths and twice on areas. Convert all dimensions to compatible units before calculating.

  #block(sticky:true)[*A visual check on regularity*]

  #diagram(56,(edge,mark,dot,arrow,arc,polar)=>{
    for (x,gap) in ((24,0),(81,9)) {
      let h=10*calc.sqrt(3)
      outline(edge,((x - 20 - gap,25),(x - 10 - gap,25 - h),(x+10+gap,25 - h),(x+20+gap,25),(x+10+gap,25+h),(x - 10 - gap,25+h)))
      for dx in (if gap==0 {(0,)} else {(-gap,gap)}) {
        edge((x+dx,25 - h),(x+dx,25+h),c:accent,dashed:true)
      }
      mark((x,49),if gap==0 {[I]} else {[II]})
    }
  })

  Trace the six changes of direction in each hexagon. The inserted strip in II leaves every turn unchanged. Look for the two sides whose lengths have changed. This is why you must check both lengths and angles before using a formula for a regular polygon.

  #pagebreak(weak:true)
  #h2(numbered: false)[Exercises for Section 3]

  #block(breakable: false)[
    #prompt([3.1])[Draw a convex hexagon ABCDEF. List the diagonals from A. Use the same count at every vertex to find the total number of diagonals. Explain why the answer differs from the number of cuts needed to divide the hexagon into triangles.]
  ]

  #block(breakable: false)[
    #prompt([3.2])[Using the definitions in this section, decide whether each claim always holds. Give a reason or a counterexample. (a) Every rhombus is a kite. (b) Every trapezium is a parallelogram. (c) Every regular quadrilateral is a square.]
  ]

  #block(breakable: false)[
    #prompt([3.3])[Five angles of a simple hexagon measure $80 degree$, $110 degree$, $95 degree$, $125 degree$ and $105 degree$. Find the remaining angle and decide whether the hexagon is convex. Could all six angles of a different hexagon be $120 degree$ without its being regular?]
  ]

  #block(breakable: false)[
    #prompt([3.4])[Each exterior angle of a regular convex polygon is $18 degree$. Find the number of sides, one interior angle and the number of triangles in a fan from one vertex. Check the interior sum in two ways.]
  ]

  #block(breakable: false)[
    #prompt([3.5])[A parallelogram has base 14 cm, adjacent side 10 cm and area 112 square centimetres. Find its perimeter and both perpendicular heights. A triangle shares its base and lies between the same parallels with its opposite vertex on the other parallel. Find the triangle area.]
  ]

  #block(breakable: false)[
    #prompt([3.6])[An isosceles trapezium has parallel sides 16 cm and 10 cm and two equal sloping sides of 5 cm. Drop perpendiculars from the ends of the shorter side to the longer side. Use the resulting triangles to find the perimeter and area.]
  ]

  #block(breakable: false)[
    #prompt([3.7])[A rhombus has perimeter 52 cm and one diagonal of 10 cm. Find the other diagonal, the area and the perpendicular distance between a pair of opposite sides.]
  ]

  #pagebreak(weak:true)
  #block(sticky:true)[*Designing a lakeside terrace*]

  A plan at $1:100$ shows a rectangular terrace with a triangular extension on the right and a square planting bed inside. All labelled lengths are in centimetres on the plan. The tip of the triangle is level with the midpoint of the right edge. The dashed vertical line marks the join. The dashed horizontal line is perpendicular to it.

  #diagram(71,(edge,mark,dot,arrow,arc,polar)=>{
    outline(edge,((13,11),(77,11),(109,35),(77,59),(13,59)))
    outline(edge,((29,27),(45,27),(45,43),(29,43)))
    edge((77,11),(77,59),c:accent,dashed:true)
    edge((77,35),(109,35),c:accent,dashed:true)
    edge((77,31),(81,31),c:accent)
    edge((81,31),(81,35),c:accent)
    for (p,id) in (((45,6),[8]),((7,35),[6]),((37,23),[2]),((92,31),[4]),((45,65),[Terrace])) { mark(p,id) }
  })

  #block(breakable: false)[
    #prompt([3.8])[Find the real area to be paved, excluding the planting bed. Calculate the length of edging for the outside and for the planting bed separately. Explain why the shared vertical join is omitted.]
  ]

  #block(breakable: false)[
    #prompt([3.9])[The paving is sold in packs covering 2.5 square metres. The designer allows 7% extra for cutting. Find the minimum number of packs and the area in excess of the requirement including the allowance. Would rounding the area to the nearest whole square metre before ordering always be safe?]
  ]

  #block(breakable: false)[
    #prompt([3.10])[Another site uses a similar design. Its paved area is 126 square metres. Find the length scale factor and the total edging, including the planting bed. How long would the rectangular part be on a new plan at $1:200$?]
  ]
]
