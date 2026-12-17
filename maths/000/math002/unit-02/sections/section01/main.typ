#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "../geometry.typ": diagram, accent

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Fundamental Geometric Objects]

  Stand at one corner of the landing stage. You can point to a bolt, trace the edge of a board or sweep your hand over the deck. Each gesture picks out a different kind of geometric object. What information would another person need to locate the very same object?

  #h2[Points, lines and planes]

  Put a small pencil dot on a sheet of paper and label it A. Imagine sharpening the pencil and making the dot smaller and smaller without moving its centre. The position you are trying to indicate is a *point*. A point has no length, width or thickness.

  Mark a second point B. Place a ruler through the two marks. You can stop at B, carry on past B or extend the stroke in both directions. Each choice represents a different object.

  #diagram(42,(edge,mark,dot,arrow,arc,polar)=>{
    for (y,name) in ((7,[Segment]),(21,[Ray]),(35,[Line])) {
      mark((12,y),name)
      edge((if y==35 {26} else {42},y),(if y==7 {81} else {102},y))
      if y!=7 { arrow((102,y),0) }
      if y==35 { arrow((26,y),180) }
      for (x,id) in ((42,[A]),(81,[B])) { dot((x,y)); mark((x,y - 4),id) }
    }
  })

  #block(breakable: false)[
    #definition("Which points belong?")[
      The *segment* $overline(A B)$ consists of A, B and all points between them. The *ray* $arrow(A B)$ starts at A and extends through B without end. The *line* through distinct points A and B extends without end in both directions. We can name it by a lower-case letter such as $ell$.
    ]
  ]

  Arrowheads indicate continuation beyond the drawing. They say nothing about the physical length of the board. Two distinct points determine exactly one straight line.

  #block(breakable: false)[
    #example("1.1", title: "Does the order of the letters matter?", solution: [
      Reversing the endpoints leaves the segment unchanged. The line also stays the same. The ray from B through A starts at B and continues beyond A. A point just beyond B on the original ray is missing from the reversed ray.
    ])[Exchange A and B in each description. Which objects stay the same? Give a point that distinguishes the two rays.]
  ]

  #block(breakable: false)[
    #activity([1.1])[Mark four points P, Q, R, S in this order along one straight line. Which marked points belong both to the ray from Q through R and to the ray from R through Q? Describe their entire overlap. What happens if both rays start at Q and pass through R and S respectively?]
  ]

  #h3[How many directions are available?]

  A *plane* is an ideal flat surface extending indefinitely in every direction within it. A sheet of paper represents a small part of a plane. Its edges belong to the paper. The plane itself has no boundary.

  #diagram(39,(edge,mark,dot,arrow,arc,polar)=>{
    let pts=((6,32),(80,32),(105,7),(31,7),(6,32))
    for (a,b) in pts.slice(0,-1).zip(pts.slice(1)) { edge(a,b) }
    edge((21,25),(75,25))
    for (p,id) in (((30,25),[A]),((51,25),[B]),((69,25),[C]),((62,14),[D])) {
      dot(p)
      mark((p.first(),p.last()+4),id)
    }
  })

  Points on one line are *collinear*. Points in one plane are *coplanar*. Here A, B and C are collinear. D belongs to the same plane but lies off their line. Imagine hinging a flat sheet along AB. It can turn about that line while still containing A, B and C. Requiring it to pass through D fixes its position. Three non-collinear points determine one plane.

  Think of *dimension* as the number of independent coordinates needed to locate a point in an object. A single fixed point needs none. A line needs one, a plane two and ordinary space three.

  #block(breakable: false)[
    #example("1.2", title: "Locating a bolt", solution: [
      Along the straight edge, one distance from a chosen end fixes the position. On the rectangular deck, give distances from two adjacent edges. For the lamp, give the position directly below it on the deck and its height. These descriptions use one, two and three coordinates respectively.
    ])[How would you locate a bolt on a straight edge, a mark anywhere on a rectangular deck and a lamp suspended above the deck?]
  ]

  #block(breakable: false)[
    #activity([1.2])[Imagine balancing a flat board on three equally tall supports fixed to a level floor. Explain why placing all three supports along one line allows the board to rock. Where would you move the middle support to fix the plane of the board? Treat each contact as a point.]
  ]

  #h2[Distance and length]

  Lay a piece of string between two marks on your desk. Let it sag sideways, then pull it taut. The straight route gives the shortest length between the marks. This is the Euclidean *distance* between them.

  We write $A B$ for the length of $overline(A B)$. A segment is a set of points, whereas its length is a number in a chosen unit. Distance is non-negative, $A B=B A$, and $A B=0$ exactly when A and B coincide.

  #diagram(23,(edge,mark,dot,arrow,arc,polar)=>{
    edge((10,12),(102,12))
    for (x,id) in ((10,[A]),(46,[B]),(102,[C])) { dot((x,12)); mark((x,17),id) }
    mark((28,7),[90 cm])
    mark((74,7),[1.4 m])
  })

  If B lies between A and C on one line, the two pieces fit end to end, so $A C=A B+B C$. Check the order of the points and convert to a common unit before adding.

  #block(breakable: false)[
    #example("1.3", title: "Two units on the same plan", solution: [
      Since 1 m is 100 cm, $B C=140$ cm. The full length is $90+140=230$ cm, or 2.30 m. The second piece exceeds the first by $140-90=50$ cm, or 500 mm.
    ])[Find AC in metres. How much longer is BC than AB, in millimetres?]
  ]

  #block(breakable: false)[
    #activity([1.3])[On a straight rail $P Q=80$ cm and $P R=1.25$ m. Draw the two possible arrangements and find QR in each. What information would give a unique answer?]
  ]

  #h3[Constructing a midpoint]

  The *midpoint* M of a segment AB lies on the segment and satisfies $A M=M B$. A point off the segment may be equally far from A and B without being their midpoint. We can use two such points to find M.

  #diagram(68,(edge,mark,dot,arrow,arc,polar)=>{
    let h=calc.sqrt(30*30-20*20)
    edge((36,34),(76,34))
    for (x,a) in ((36,0),(76,180)) {
      for s in (-1,1) { arc((x,34),30,a+s*48-17,a+s*48+17) }
    }
    edge((56,6),(56,62),dashed:true)
    for (p,id) in (((36,34),[A]),((76,34),[B]),((56,34),[M]),((56,34 - h),[U]),((56,34+h),[V])) {
      dot(p)
      mark((p.first()+5,p.last()+if p.last()==34 {4} else {0}),id)
    }
  })

  + Draw AB. Open your compasses to a little more than half its length.
  + With centre A draw short arcs on both sides of the segment. Keep the opening fixed and repeat from B. Label the intersections U and V.
  + Use a straightedge to join U to V. Mark the crossing with AB as M.

  Why does this work? U is equally far from A and B, as is V. Imagine folding the paper along UV. Both A and B are the same distance from U, and both are the same distance from V. They are the two intersections of equal circles centred at U and V. Folding along the line of centres brings one intersection onto the other. The crease crosses AB halfway along it. We call this crease the *perpendicular bisector* of AB. We will return to the reasoning using triangles in Section 2.

  #block(breakable: false)[
    #example("1.4", title: "Choosing the compass opening", solution: [
      Half of 8 cm is 4 cm. An opening of 3 cm leaves a gap since the two reaches total only 6 cm. At 4 cm the circles just touch at M. An opening of 5 cm gives two crossings, one on each side, and the constructed midpoint is 4 cm from either end.
    ])[For a segment of length 8 cm, which openings of 3, 4 and 5 cm give two intersections?]
  ]

  #block(breakable: false)[
    #activity([1.4])[Draw a segment of length 72 mm. Construct its midpoint without reading the ruler scale. Bisect the left half in the same way. Now measure the three resulting pieces as a check. Why must the opening stay fixed between centres in each construction?]
  ]

  #h2[Understanding angles]

  Lay a pencil along the edge of a book. Hold one end fixed and swing the other end away from the edge. The fixed end is the *vertex*. The starting and finishing directions give the two *arms* of an angle. Each arm is a ray from the vertex.

  #diagram(44,(edge,mark,dot,arrow,arc,polar)=>{
    let o=(32,37)
    for (a,id) in ((0,[A]),(55,[B])) {
      let p=polar(o,38,a)
      edge(o,p)
      arrow(p,a)
      mark(polar(o,43,a),id)
    }
    dot(o)
    mark((28,40),[O])
    arc(o,12,0,55)
    mark(polar(o,19,27.5),[$55 degree$])
  })

  In $angle A O B$ the middle letter names the vertex. The small arc indicates which turn we mean. Lengthening the drawn arms leaves their directions unchanged, so the angle stays the same.

  #block(breakable: false)[
    #definition("Degrees and turns")[
      By convention, one complete turn measures $360 degree$. One degree is one part in 360 of that turn. A quarter turn is a *right angle* of $90 degree$ and a half turn is a *straight angle* of $180 degree$.
    ]
  ]

  #block(breakable: false)[
    #example("1.5", title: "Two routes between the same arms", solution: [
      The short turn measures $55 degree$. The rest of the full turn measures $360 degree-55 degree=305 degree$. If we specify the starting arm OA, the short route goes anticlockwise and the longer one clockwise.
    ])[Starting on OA in the diagram, turn to OB in each possible direction without completing a full revolution. How large are the two turns?]
  ]

  #block(breakable: false)[
    #activity([1.5])[Imagine the minute hand of a clock moving from 12 to 8. How many degrees does it turn clockwise? What is the smaller angle between the two positions? Name the vertex of this angle.]
  ]

  #h3[Classifying and measuring angles]

  #diagram(37,(edge,mark,dot,arrow,arc,polar)=>{
    for (x,a,id) in ((12,40,[Acute]),(40,90,[Right]),(69,125,[Obtuse]),(98,250,[Reflex])) {
      let o=(x,16)
      for b in (0,a) { edge(o,polar(o,12,b)) }
      if a==90 {
        edge((x,12),(x+4,12),c:accent)
        edge((x+4,12),(x+4,16),c:accent)
      } else { arc(o,5,0,a) }
      mark((x,33),id)
    }
  })

  An *acute* angle lies strictly between $0 degree$ and $90 degree$. An *obtuse* angle lies strictly between $90 degree$ and $180 degree$. A *reflex* angle lies strictly between $180 degree$ and $360 degree$. The small square in the second drawing marks a right angle.

  To measure a smaller angle, put the centre mark of a protractor on the vertex. Align its baseline with one arm. Start on the scale that reads zero along that arm and read where the other arm crosses it. Extend a short arm with a ruler if necessary. Estimate the class first to catch a wrong scale.

  #block(breakable: false)[
    #example("1.6", title: "Reading the correct scale", solution: [
      The opening is wider than a right angle, so use $118 degree$. The other scale would give an acute angle. The reflex angle is $360 degree-118 degree=242 degree$.
    ])[An obtuse opening gives readings of 62 and 118 on the two scales of a protractor. Choose the correct value and find the reflex angle.]
  ]

  #block(breakable: false)[
    #activity([1.6])[Draw a ray pointing left. Use a protractor to draw a second ray above it making an angle of $35 degree$. Mark the reflex angle. Extend the first ray backwards through the vertex and classify the smaller angle between the extension and the second ray.]
  ]

  #h2[Relationships between angles]

  Put a pencil across the corner of a rectangular sheet, with one end at the corner. The pencil splits a right angle into two smaller angles. Move it slightly. One angle grows by exactly the amount the other loses.

  #block(breakable: false)[
    #definition("Three different relationships")[
      *Adjacent* angles share a vertex and an arm, with no overlap of their interiors. *Complementary* angles add to $90 degree$. *Supplementary* angles add to $180 degree$. The last two terms describe sums. The angles need not be next to each other.
    ]
  ]

  #diagram(46,(edge,mark,dot,arrow,arc,polar)=>{
    let o=(54,38)
    for (a,id) in ((0,[A]),(35,[B]),(90,[C]),(180,[D])) {
      edge(o,polar(o,31,a))
      mark(polar(o,36,a),id)
    }
    dot(o)
    mark((54,43),[O])
    edge((49,38),(49,33),c:accent)
    edge((49,33),(54,33),c:accent)
    arc(o,14,0,35)
    mark(polar(o,23,17),[$35 degree$])
    arc(o,11,35,90)
    mark(polar(o,17,63),[$x$])
  })

  #block(breakable: false)[
    #example("1.7", title: "Two sums in the same drawing", solution: [
      Since DOA is straight and DOC is a right angle, COA is also a right angle. Thus $x+35 degree=90 degree$, giving $x=55 degree$. Angle DOB is $90 degree+55 degree=145 degree$. As a check, $145 degree+35 degree=180 degree$.
    ])[D, O and A are collinear, with O between D and A. Use the marked right angle to find $x$ and $angle D O B$.]
  ]

  #block(breakable: false)[
    #activity([1.7])[Two complementary angles measure $x$ and $2x$. Find both. Could they be drawn at different vertices? Could two adjacent angles of these sizes form a straight angle?]
  ]

  #h3[Why opposite angles are equal]

  Two straight lines cross at O. Angles directly across the crossing are called *vertically opposite angles*. The word “vertically” refers to the shared vertex. The page can be turned in any direction.

  #diagram(54,(edge,mark,dot,arrow,arc,polar)=>{
    let o=(56,27)
    for a in (0,38) { edge(polar(o,36,a),polar(o,36,a+180)) }
    for (a,b,id) in ((0,38,[$a$]),(38,180,[$b$]),(180,218,[$c$]),(218,360,[$d$])) {
      arc(o,10,a,b)
      mark(polar(o,16,(a+b)/2),id)
    }
    mark((55,23),[O])
  })

  Look first at the two angles above the horizontal line, then at the two on the other side of the sloping arm from $a$. The straight angles give
  $ a+b=180 degree, quad b+c=180 degree. $
  Both $a$ and $c$ are what remains after subtracting $b$ from $180 degree$. Hence $a=c$. The same argument gives $b=d$. This is a short proof. It applies to any two intersecting lines.

  #block(breakable: false)[
    #example("1.8", title: "Solving across a crossing", solution: [
      Opposite angles are equal, so $3x+8=5x-12$. Rearranging gives $20=2x$, hence $x=10$. Both angles measure $38 degree$. Each neighbour measures $180 degree-38 degree=142 degree$.
    ])[The measures of $a$ and $c$ in degrees are $3x+8$ and $5x-12$. Find all four angles.]
  ]

  #block(breakable: false)[
    #activity([1.8])[Someone says that if two adjacent angles at a crossing of two lines are equal, then all four are equal. Decide whether this is true and justify your answer.]
  ]

  #h3[Completing a turn]

  The angles that fit around a point without gaps or overlaps add to $360 degree$. Unlike the crossing above, a meeting of several paths need not contain any straight line through the centre.

  #block(breakable: false)[
    #example("1.9", title: "A meeting of four paths", solution: [
      The known angles total $75 degree+110 degree+85 degree=270 degree$. The remaining angle is $360 degree-270 degree=90 degree$. As a check, the four angles together make a full turn.
    ])[Four paths leave a junction. Three consecutive gaps measure $75 degree$, $110 degree$ and $85 degree$. Find the fourth gap.]
  ]

  #block(breakable: false)[
    #activity([1.9])[Three rays divide a full turn into angles in the ratio $2:3:4$. Find the angles. Do any two of the rays point in opposite directions?]
  ]

  #h2[Parallel and perpendicular lines]

  Return to the landing stage. If two short boards do not meet, can you conclude that their edges are parallel? Imagine extending each edge with a taut string. The strings might cross a long way beyond the boards.

  #block(breakable: false)[
    #definition("Directions in a plane")[
      Two distinct lines in the same plane are *parallel* if they never meet, however far they are extended. Write $ell parallel m$. Two lines are *perpendicular* if they meet at a right angle. Write $ell perp m$. The other three angles at that crossing must then be right angles too.
    ]
  ]

  #diagram(38,(edge,mark,dot,arrow,arc,polar)=>{
    for y in (9,29) {
      edge((7,y),(50,y))
      arrow((26,y),0)
    }
    edge((68,24),(104,24))
    edge((86,4),(86,34))
    edge((86,19),(91,19),c:accent)
    edge((91,19),(91,24),c:accent)
  })

  Matching arrow marks inside the segments indicate parallel lines. A square marks perpendicular lines. A drawing that merely looks square gives no such guarantee.

  #block(breakable: false)[
    #example("1.10", title: "A perpendicular through the midpoint", solution: [
      Use the compass construction of Subsection 1.2 on the board edge AB. Folding along the crease swaps the two halves of AB. The adjacent angles where the crease crosses AB therefore match. They add to $180 degree$, so each is $90 degree$. The crease gives both the location and direction required.
    ])[How can the carpenter mark a line through the middle of one board at right angles to its edge without using a protractor?]
  ]

  #block(breakable: false)[
    #activity([1.10])[On a sheet of paper draw a straight line and mark two different points on it. Use a set square to draw a perpendicular through each point. Compare the two new lines. If one were tilted by one degree, would a short drawing necessarily reveal the change?]
  ]

  #h3[Following a transversal]

  A *transversal* is a line crossing two other lines at distinct points. Here the transversal cuts two parallel lines. At the upper crossing, angle 2 is above the parallel and to the right of the transversal. Find the angle in the same position at the lower crossing.

  #let crossing() = diagram(70,(edge,mark,dot,arrow,arc,polar)=>{
    let a=55
    let dx=15/calc.tan(a*1deg)
    for (y,x,id,k) in ((20,56+dx,[$ell$],0),(50,56 - dx,[$m$],4)) {
      edge((9,y),(103,y))
      arrow((23,y),0)
      mark((6,y),id)
      for (i,b) in (117.5,27.5,297.5,207.5).enumerate() {
        mark(polar((x,y),11,b),str(k+i+1))
      }
    }
    edge(polar((56,35),40,a+180),polar((56,35),40,a))
  })
  #crossing()

  Angles 2 and 6 are *corresponding angles*. Slide a tracing of the upper crossing along the transversal to the lower crossing, without turning it. The transversal slides onto itself. The upper line lands on the lower line because they are parallel. The angles fit exactly. This explains why corresponding angles are equal.

  #block(breakable: false)[
    #example("1.11", title: "Transferring one measurement", solution: [
      Angle 6 corresponds to angle 2, so it measures $55 degree$. Angle 8 is vertically opposite angle 6 and also measures $55 degree$. Angle 5 forms a straight angle with angle 6 and measures $125 degree$. Angle 7 is opposite angle 5 and measures $125 degree$.
    ])[Angle 2 measures $55 degree$. Find the four angles at the lower crossing, giving a reason each time.]
  ]

  #block(breakable: false)[
    #activity([1.11])[List all four corresponding pairs. If the parallel marks were erased and parallelism were no longer given, which angles could you still find from angle 2 alone?]
  ]

  #h3[Reasoning inside the strip]

  #crossing()

  Angles 3, 4, 5 and 6 lie between the parallel lines. Of these *interior angles*, angles 4 and 6 are on opposite sides of the transversal. They are *alternate interior angles*. Angles 4 and 5 lie on the same side.

  We can obtain both relationships from facts we already know. Angle 4 equals angle 2 by vertical opposition. Angle 2 equals angle 6 by correspondence. Thus angles 4 and 6 are equal. Since angles 5 and 6 form a straight angle, angles 4 and 5 add to $180 degree$.

  #block(breakable: false)[
    #example("1.12", title: "Choosing the right equation", solution: [
      Angles 3 and 6 are interior angles on the same side. Their measures add to 180, giving
      $ (3x+5)+(x+15)=180, quad 4x=160, quad x=40. $
      Thus angle 3 measures $125 degree$ and angle 6 measures $55 degree$. Angle 5 is alternate to angle 3 and measures $125 degree$.
    ])[In the numbered diagram the measures in degrees of angles 3 and 6 are $3x+5$ and $x+15$. Find both angles and angle 5.]
  ]

  #block(breakable: false)[
    #activity([1.12])[The carpenter knows the two long edges are parallel. A crosspiece meets the first at a right angle. Explain why it meets the second at a right angle too. If the measurements were exactly $90 degree$ and $89 degree$ in corresponding positions, what could you conclude?]
  ]

  #h2(numbered: false)[Summary of Section 1]

  Distinguish an ideal object from its drawing. Check the endpoints of a segment, the starting point of a ray and the continuation of a line. A midpoint lies on the segment and divides it into equal lengths. Three non-collinear points determine a plane.

  #align(center)[#data-table(columns:(1.2fr,1.5fr),
    [Given information],[What follows],
    [B between A and C],[$A B+B C=A C$],
    [Right angle, straight angle, full turn],[$90 degree$, $180 degree$, $360 degree$ respectively],
    [Two crossing lines],[Opposite angles are equal. Neighbours sum to $180 degree$.],
    [Parallel lines and a transversal],[Corresponding and alternate interior angles are equal. Interior angles on the same side sum to $180 degree$.],
  )]

  In a sketch, use marked properties and stated facts. In a construction, explain why the operations produce the required object. A measurement can check the result.

  #pagebreak(weak:true)
  #h2(numbered: false)[Exercises for Section 1]

  #block(breakable: false)[
    #prompt([1.1])[Mark A, B and C in that order on a line. Describe the overlap of the ray from A through B with the ray from C through B. Describe the overlap of the rays from B through A and from B through C. Which two of the three points would determine the line?]
  ]

  #block(breakable: false)[
    #prompt([1.2])[A map shows a railway station as a point, the straight track through it as a line and the surrounding district as part of a plane. Give the dimension of each ideal object. Explain why the same model would be inadequate for planning the station platforms.]
  ]

  #block(breakable: false)[
    #prompt([1.3])[Points A, B, C and D occur in this order on a straight beam. The full length is 2.4 m, AB is 35 cm and CD is 450 mm. Find BC. How far from A is the midpoint of BC?]
  ]

  #block(breakable: false)[
    #prompt([1.4])[Construct a segment PQ of length 96 mm. Use a straightedge and compasses to divide it into four equal parts. Keep the arcs. Explain why a point on the perpendicular bisector of PQ need not be its midpoint.]
  ]

  #block(breakable: false)[
    #prompt([1.5])[A pointer turns clockwise through $3/8$ of a full turn. Find the angle in degrees and classify it. How far must the pointer continue clockwise to return to its starting direction? What is the smaller positive turn that would return it if either direction is allowed?]
  ]

  #block(breakable: false)[
    #prompt([1.6])[An acute angle has a supplement three times as large as its complement. Find the angle, its complement and its supplement. Check all three conditions.]
  ]

  #block(breakable: false)[
    #prompt([1.7])[Two straight lines intersect. Two adjacent angles measure $(4x+10) degree$ and $(2x+20) degree$. Find all four angles. A third ray bisects the larger of the two given angles. List the five gaps around the vertex in cyclic order, starting at the first half of the split angle.]
  ]

  #pagebreak(weak:true)
  #block(sticky:true)[*Using a diagram to justify a result*]

  #crossing()

  #block(breakable: false)[
    #prompt([1.8])[In the diagram above, angles 4 and 6 measure $(2x+5) degree$ and $(3x-20) degree$ respectively. Find $x$ and all eight angles. Give two different justifications for the value of angle 5.]
  ]

  #diagram(52,(edge,mark,dot,arrow,arc,polar)=>{
    for (y,id,last) in ((10,[A],[B]),(40,[D],[C])) {
      edge((13,y),(103,y))
      arrow((36,y),0)
      mark((9,y),id)
      mark((107,y),last)
    }
    edge((13,10),(13,40))
    edge((103,10),(103,40))
    edge((13,15),(18,15),c:accent)
    edge((18,15),(18,10),c:accent)
    mark((58,5),[4.8 m])
    mark((6,25),[1.6 m])
    edge((58,10),(58,40),dashed:true)
    for (y,id) in ((10,[M]),(40,[N])) {
      dot((58,y))
      mark((63,y+4),id)
    }
  })

  #block(breakable: false)[
    #prompt([1.9])[The long parallel edges of a landing stage start at A and D on a common perpendicular AD. Each is 4.8 m long and extends in the same direction. M and N are their midpoints. Explain why the line through M perpendicular to the first edge passes through N. If AD is 1.6 m, how long is MN?]
  ]

  #block(breakable: false)[
    #prompt([1.10])[Use the same plan to make a scale drawing in which 1 cm represents 40 cm. Construct the midpoints without using the ruler scale. A second crosspiece is planned 80 cm beyond MN towards BC. Mark it on the drawing. How far is it from BC on paper and on the actual deck?]
  ]
]
