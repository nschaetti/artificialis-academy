#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "../geometry.typ": diagram, accent, ink

#let ring(o,r) = place(top+left,dx:(o.first() - r)*1mm,dy:(o.last() - r)*1mm,
  circle(radius:r*1mm,stroke:ink+1.1pt))
#let shade(pts,colour:rgb("#cce7da")) = place(top+left,polygon(
  ..pts.map(p=>(p.first()*1mm,p.last()*1mm)),fill:colour,stroke:none))
#let curve(polar,o,r,a,b) = range(61).map(i=>polar(o,r,a+(b - a)*i/60))

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Circles and Circular Geometry]

  The harbour workshop has a round window with a damaged rim. The carpenter can measure the width across the glass, but the centre is unmarked. How can she be sure she has found the widest part? How much rubber strip will fit around the rim, and how much glass will a replacement require?

  Draw round a cup on a piece of paper. Put the cup aside. Keep this drawing for the first construction, and resist the temptation to mark the centre by eye.

  #h2[Fundamental properties of circles]

  Hold one end of a short string at O and tie a pencil to the other end. Keep the string taut as the pencil travels round O. The direction changes continually. What stays the same?

  #block(breakable: false)[
    #definition("Circle and disc")[
      A *circle* is the set of all points in a plane at a fixed positive distance $r$ from a point O, the *centre*. The distance $r$ is the *radius*. We also call a segment from O to the circle a radius. The *disc* consists of the circle and all the points inside it.
    ]
  ]

  #diagram(54,(edge,mark,dot,arrow,arc,polar)=>{
    let o=(56,27)
    ring(o,22)
    edge((34,27),(78,27))
    edge(o,polar(o,22,55))
    for (p,id) in (((30,27),[A]),((82,27),[B]),((56,31),[O]),(polar(o,27,55),[C])) { mark(p,id) }
    for p in ((34,27),(78,27),o,polar(o,22,55)) { dot(p) }
  })

  A *chord* joins two points of the circle. A chord through O is a *diameter*. In the drawing, AB is a diameter and OC is a radius. Since AO and OB each have length $r$, the diameter has length $d=2r$.

  #block(breakable: false)[
    #example("4.1", title: "Is every point on the glass on the circle?", solution: [
      The radius is $60/2=30$ cm. The mark 28 cm from O is inside the disc. The one at 30 cm lies on the circle and belongs to the disc too. The one at 32 cm is outside the disc.
    ])[A circular pane has diameter 60 cm. Locate marks at distances of 28, 30 and 32 cm from its centre relative to the circle and the disc.]
  ]

  #block(breakable: false)[
    #activity([4.1])[Draw a circle of radius 4 cm. Choose a point P on it. What is the greatest possible distance from P to another point Q on the circle? Use the triangle inequality from Section 2 to explain why a chord missing the centre must be shorter.]
  ]

  #h3[Restoring a missing centre]

  Choose two points A and B on the outline you drew round the cup. The centre is equally far from A and B. Recall the perpendicular bisector from Section 1. Every point on it is equally far from A and B, and every point equally far from them lies on it. If such a point lies off AB, it forms an isosceles triangle with A and B. Joining its apex to the midpoint of AB gives a perpendicular, as we proved in Section 2.

  #diagram(61,(edge,mark,dot,arrow,arc,polar)=>{
    let o=(56,30)
    ring(o,24)
    let a=polar(o,24,135)
    let b=polar(o,24,45)
    let c=polar(o,24,-45)
    edge(a,b)
    edge(b,c)
    edge((56,3),(56,57),c:accent,dashed:true)
    edge((27,30),(85,30),c:accent,dashed:true)
    for (p,id) in ((a,[A]),(b,[B]),(c,[C])) { dot(p) }
    for (angle,id) in ((135,[A]),(45,[B]),(-45,[C])) { mark(polar(o,30,angle),id) }
    dot(o)
    mark((52,34),[O])
  })

  #block(breakable: false)[
    #example("4.2", title: "Two chords locate one point", solution: [
      Draw chords AB and BC. With compasses and a straightedge construct the perpendicular bisector of each chord. O must be on both bisectors, so their intersection locates it. Set the compasses to OA and check that the pencil passes through B, C and the rest of the outline.
    ])[Locate the centre of the unmarked window using three distinct points A, B and C on its rim. Explain why each construction line is needed.]
  ]

  #block(breakable: false)[
    #activity([4.2])[Would two parallel chords locate the centre by the same method? Try it on your drawing. Choose a third chord to check your original centre. Suggest a reason why the three bisectors on paper might miss each other slightly.]
  ]

  #h3[Chords, arcs and regions]

  Two different points A and B divide the circle into two *arcs*. Unless AB is a diameter, the shorter is the *minor arc* and the longer is the *major arc*. The endpoints alone may leave a choice. A third point on the intended arc resolves it.

  #diagram(55,(edge,mark,dot,arrow,arc,polar)=>{
    for (x,id) in ((27,[Sector]),(84,[Segment])) {
      let o=(x,25)
      let pts=curve(polar,o,19,30,150)
      shade(if x==27 { (o,)+pts } else {pts})
      ring(o,19)
      arc(o,19,30,150)
      if x==27 { edge(o,pts.first()); edge(o,pts.last()) } else { edge(pts.first(),pts.last()) }
      dot(o)
      mark((x,29),[O])
      mark(polar(o,24,150),[A])
      mark(polar(o,24,30),[B])
      mark((x,50),id)
    }
  })

  A *sector* is bounded by two radii and an arc. A *circular segment* is bounded by a chord and an arc. Both drawings use the same minor arc. Trace the straight part of each boundary to see the difference.

  #block(breakable: false)[
    #example("4.3", title: "A straight cut across the pane", solution: [
      A straight cut follows AB, so it separates two circular segments. The smaller is the shaded cap on the right. The sector on the left contains that cap and triangle AOB. Removing the triangle from the sector leaves the cap.
    ])[A straight cut joins A to B. Name the two pieces. How could you obtain the smaller piece from the shaded sector using one subtraction?]
  ]

  #block(breakable: false)[
    #activity([4.3])[Take AB to be a diameter. Compare the two arcs, the two sectors and the two segments. What happens to triangle AOB?]
  ]

  #h3[Lines that meet a circle]

  #diagram(49,(edge,mark,dot,arrow,arc,polar)=>{
    for (x,d,id) in ((18,5,[Secant]),(56,14,[Tangent]),(94,18,[Neither])) {
      ring((x,24),14)
      edge((x - 17,24 - d),(x+17,24 - d),c:accent)
      dot((x,24))
      mark((x,44),id)
    }
  })

  A *secant* is a line meeting the circle in two distinct points. The part between them is a chord. A *tangent* meets the circle at exactly one point, the *point of contact*. A line farther away can miss the circle altogether.

  #block(breakable: false)[
    #example("4.4", title: "Moving a straightedge", solution: [
      Initially the edge passes through O and cuts a diameter. As it slides away it still meets the circle twice, but the chord shortens. At the last position with contact the two crossings merge into one. The line is now tangent. Move it farther and there is no intersection.
    ])[Lay a ruler across the centre of your circle. Slide its edge parallel to itself away from O. Describe the changing intersections.]
  ]

  #block(breakable: false)[
    #activity([4.4])[A line cuts the circle at A and B. Imagine rubbing out the part of the line beyond B. Has AB become a tangent? Explain how the definition deals with a drawing that shows only part of a line.]
  ]

  #h2[Circumference and the number pi]

  Wrap a narrow paper strip once round the cup. Mark where the end meets the strip and straighten it. The distance from the end to the mark estimates the *circumference*, the length of one circuit of the circle. Compare it with the diameter, measuring both at the same height on the cup.

  #align(center)[#data-table(columns:(1fr,1fr,1fr),
    [Diameter (cm)],[Circuit (cm)],[Circuit divided by diameter],
    [6.0],[18.8],[3.133…],
    [8.0],[25.2],[3.150],
    [12.0],[37.7],[3.142 (approx.)],
  )]

  These illustrative readings cluster near 3.14. The small differences are typical of measurements made with a ruler and strip. Geometry tells us why ideal circles give exactly the same ratio. Scaling a circle by a factor $k$ multiplies both its circumference and its diameter by $k$, so the factor cancels in the ratio.

  #block(breakable: false)[
    #definition("The number pi")[
      For every circle the ratio of circumference $C$ to diameter $d$ is the number $pi$. Hence
      $ C/d=pi, quad C=pi d=2 pi r. $
      The units cancel in the ratio. The decimal $3.14159$ is an approximation to $pi$.
    ]
  ]

  #block(breakable: false)[
    #example("4.5", title: "Ordering the window seal", solution: [
      A diameter of 60 cm gives $C=60 pi$ cm, approximately 188.50 cm. The required length including the overlap is $60 pi+3$ cm, approximately 191.50 cm. If the strip is sold by the whole centimetre, order 192 cm.
    ])[The seal for the window needs one full circuit plus a 3 cm overlap. How much strip should the carpenter order?]
  ]

  #block(breakable: false)[
    #activity([4.5])[A wheel rolls without slipping through five complete turns and travels 11 m. Find the circumference and estimate the diameter to the nearest centimetre. Which measurement is exact if the stated distance is exact?]
  ]

  #h3[Approximating a curve with straight sides]

  Imagine pulling a loop of thread tight round six pins equally spaced on the circle. The thread takes straight shortcuts between the pins. A second loop round a square box that just contains the circle goes farther than the circle. Work with a radius of one unit.

  #diagram(58,(edge,mark,dot,arrow,arc,polar)=>{
    for (x,n) in ((28,6),(84,12)) {
      let o=(x,28)
      let pts=range(n).map(i=>polar(o,21,i*360/n))
      ring(o,21)
      for (i,p) in pts.enumerate() { edge(p,pts.at(calc.rem(i+1,n)),c:accent) }
      if n==6 {
        for y in (7,49) { edge((7,y),(49,y),dashed:true) }
        for xx in (7,49) { edge((xx,7),(xx,49),dashed:true) }
        edge(o,pts.first())
        edge(o,pts.at(1))
      }
      mark((x,54),if n==6 {[6 sides]} else {[12 sides]})
    }
  })

  #block(breakable: false)[
    #example("4.6", title: "Bounding pi with a hexagon and a square", solution: [
      The six triangles from the centre of the regular hexagon are equilateral, as in Section 3. Its perimeter is 6. The surrounding square has side 2 and perimeter 8. The circle lies between these convex boundaries, so $6<2 pi<8$. Dividing by the diameter gives $3<pi<4$.
    ])[Use the inner hexagon and outer square to give lower and upper bounds for $pi$ without measuring a curved length.]
  ]

  #block(breakable: false)[
    #activity([4.6])[On a circle of diameter 20 cm, the side of an inscribed regular twelve-sided polygon measures about 5.18 cm. Estimate its perimeter and divide by the diameter. Is the result above or below $pi$? Why must the exact polygon give a lower estimate?]
  ]

  #h2[Area of a circle]

  The rubber seal follows the rim, but the glass fills the disc. To find its area, imagine cutting a paper disc into an even number of equal sectors. Place the sectors in a row, turning every second piece upside down. The straight edges fit together without gaps.

  #let rearrange(n) = diagram(42,(edge,mark,dot,arrow,arc,polar)=>{
    let r=15
    let a=180/n
    let w=r*calc.sin(a*1deg)
    let h=r*calc.cos(a*1deg)
    let o=(17,19)
    for i in range(n) {
      let c=if calc.even(i) {rgb("#cce7da")} else {rgb("#f4ddca")}
      let start=90 - a+i*2*a
      let p=curve(polar,o,r,start,start+2*a)
      shade((o,)+p,colour:c)
      edge(o,p.first())
      let x=46+i*w
      let q=if calc.even(i) {(x,26)} else {(x,26 - h)}
      let t=if calc.even(i) {90} else {270}
      let pts=curve(polar,q,r,t - a,t+a)
      shade((q,)+pts,colour:c)
      edge(q,pts.first())
      edge(q,pts.last())
      arc(q,r,t - a,t+a,c:ink)
    }
    ring(o,r)
    mark((17,39),[$n=#n$])
  })
  #rearrange(8)
  #rearrange(24)

  Compare the rows. The scalloped edges become flatter as the pieces become narrower. Half of the original circumference runs along the top, the other half along the bottom. The height gets closer to one radius. The row increasingly resembles a rectangle of base $C/2=pi r$ and height $r$.

  #block(breakable: false)[
    #definition("Area of a disc")[
      The area enclosed by a circle of radius $r$ is
      $ A=pi r^2. $
      The rearrangement explains the two factors $pi r$ and $r$. With any finite number of sectors the row still has curved edges. The picture gives an intuitive argument for the formula.
    ]
  ]

  #block(breakable: false)[
    #example("4.7", title: "How much glass?", solution: [
      The radius is 30 cm, so the area is $pi times 30^2=900 pi$ square centimetres. In metres the radius is 0.30 m, so the same area is $0.09 pi$ square metres, approximately 0.283 square metres.
    ])[Find the area of glass in the 60 cm window. Give an exact answer in square centimetres and an estimate in square metres to three decimal places.]
  ]

  #block(breakable: false)[
    #activity([4.7])[A second window has twice the diameter. Predict the factors by which the seal length without overlap and the area change. Check by writing both exact values for the larger window.]
  ]

  #h3[Keeping an exact value]

  The symbol $pi$ lets us postpone rounding. This matters when one calculation feeds into another, especially when we subtract two nearly equal areas.

  #block(breakable: false)[
    #example("4.8", title: "A narrow circular frame", solution: [
      Subtract the area of the inner disc from that of the outer disc. In square centimetres this gives
      $ pi times 32^2-pi times 30^2=pi(32^2-30^2)=124 pi. $
      The frame covers about 389.6 square centimetres. Using $pi times 2^2$ would give the area of a tiny disc whose radius is the frame width.
    ])[A frame has outer radius 32 cm and inner radius 30 cm, with a common centre. Find its exact area and round to one decimal place.]
  ]

  #block(breakable: false)[
    #activity([4.8])[A circular plaque has area $81 pi$ square centimetres. Find its radius and exact circumference. A border increases its radius by 1 cm. Find the added area without rounding.]
  ]

  #h2[Arcs and sectors]

  A wiper moves across a circular window. Its tip follows an arc while the blade sweeps a sector. Suppose the pivot is at the centre and the blade reaches all the way from the centre to the rim. What fraction of the glass is cleared by a turn of $120 degree$?

  #diagram(61,(edge,mark,dot,arrow,arc,polar)=>{
    let o=(56,30)
    let pts=curve(polar,o,26,0,120)
    shade((o,)+pts)
    ring(o,26)
    edge(o,pts.first())
    edge(o,pts.last())
    arc(o,26,0,120)
    arc(o,8,0,120)
    mark((63,19),[$120 degree$])
    mark((70,34),[$r$])
    mark((54,34),[O])
    mark((86,30),[A])
    mark((39,5),[B])
  })

  The angle at O is a *central angle*. Three equal turns of $120 degree$ complete a revolution. Each corresponding arc has one third of the circumference, and each sector has one third of the area.

  #block(breakable: false)[
    #definition("A fraction of a turn")[
      For a central angle $theta$ measured in degrees, set $f=theta/(360 degree)$. The arc length $s$ and sector area $A_"sector"$ are
      $ s=f times 2 pi r, quad A_"sector"=f times pi r^2. $
      Choose the angle that sweeps the intended arc, including a reflex angle when necessary.
    ]
  ]

  #block(breakable: false)[
    #example("4.9", title: "The wiper and its tip", solution: [
      Here $f=120/360=1/3$. The tip travels $60 pi/3=20 pi$ cm. The area cleared is $900 pi/3=300 pi$ square centimetres. A return stroke retraces the same arc, so it doubles the distance travelled by the tip without clearing any extra glass.
    ])[For a radius of 30 cm and a turn of $120 degree$, find the distance travelled by the tip and the area swept. What changes on the return stroke?]
  ]

  #block(breakable: false)[
    #activity([4.9])[For radius 12 cm a minor arc subtends $75 degree$ at the centre. Find its length and the area of the corresponding major sector. Check by finding the remaining sector area too.]
  ]

  #h3[Walking round a sector]

  A sector cut from a disc has a curved edge and two straight edges. Before adding lengths, trace the entire outline, starting and ending at the centre. Compare this with the outline of a circular segment.

  #diagram(49,(edge,mark,dot,arrow,arc,polar)=>{
    for x in (20,69) {
      let o=(x,37)
      let pts=curve(polar,o,30,0,90)
      if x==20 {
        shade((o,)+pts)
        edge(o,pts.first())
        edge(o,pts.last())
      } else {
        shade(pts)
        edge(o,pts.first(),dashed:true)
        edge(o,pts.last(),dashed:true)
        edge(pts.first(),pts.last())
      }
      arc(o,30,0,90)
      mark((x+15,43),[10 cm])
    }
  })

  #block(breakable: false)[
    #example("4.10", title: "A quarter turn, two different boundaries", solution: [
      Both arcs have length $20 pi/4=5 pi$ cm. The sector perimeter is $20+5 pi$ cm. In the segment the chord replaces the two radii. Pythagoras gives its length as $sqrt(10^2+10^2)=10 sqrt(2)$ cm, so the segment perimeter is $10 sqrt(2)+5 pi$ cm.
    ])[The two shaded regions come from a quarter turn of radius 10 cm. Calculate both perimeters exactly.]
  ]

  #block(breakable: false)[
    #activity([4.10])[Find the area of each shaded region. Give exact answers and explain which part accounts for the difference.]
  ]

  #h3[Measuring a turn by its arc]

  Suppose two concentric wipers turn through the same angle. The longer one traces a longer arc, yet dividing the arc length by its radius gives the same number for both. Indeed,
  $ s/r=(theta/(360 degree)) times 2 pi. $
  This ratio gives another measure of the turn. A turn of *one radian* sweeps an arc equal in length to the radius. A full turn measures $2 pi$ radians. We will develop this unit of angle further in trigonometry.

  #block(breakable: false)[
    #example("4.11", title: "Recognising the same turn", solution: [
      The ratios are $6/4=1.5$ and $15/10=1.5$, so both turns measure 1.5 radians. The fraction of a full turn is $1.5/(2 pi)$. Multiplying by $360 degree$ gives approximately $85.9 degree$, just short of a right angle.
    ])[An arc of length 6 cm lies on a circle of radius 4 cm. A second arc of length 15 cm lies on a circle of radius 10 cm. Compare the turns and estimate them in degrees.]
  ]

  #block(breakable: false)[
    #activity([4.11])[A semicircular arc has radius 7 cm. Find its length and divide by the radius. Repeat for a quarter circle of radius 20 cm. State the two turns in radians.]
  ]

  #h2[Elementary circle theorems]

  Roll a coin along a ruler. At each instant the edge of the ruler touches the coin at one point. Imagine drawing a radius from the centre to that point. What angle would you expect the radius to make with the ruler?

  #diagram(54,(edge,mark,dot,arrow,arc,polar)=>{
    let o=(41,24)
    ring(o,21)
    edge((8,45),(104,45))
    edge(o,(41,45))
    edge(o,(90,45),c:accent)
    edge((41,41),(45,41))
    edge((45,41),(45,45))
    for p in (o,(41,45),(90,45)) { dot(p) }
    mark((37,21),[O])
    mark((41,50),[T])
    mark((90,50),[P])
  })

  #block(breakable: false)[
    #definition("Radius and tangent")[
      At the point of contact T, the tangent is perpendicular to OT. Conversely, the line through T perpendicular to the radius OT is tangent to the circle.
    ]
  ]

  To see why, drop a perpendicular from O to the tangent. If its foot were a different point from T, reflecting T in that perpendicular would give a second point on the same line at distance OT from O. A tangent has only one point on the circle, so the foot must be T.

  Conversely, take the perpendicular line at T and any other point P on it. In the right triangle OTP, $O P^2=O T^2+T P^2>O T^2$. Thus P is outside the circle. Only T lies on it.

  #block(breakable: false)[
    #example("4.12", title: "A straight run to the rim", solution: [
      The right angle is at T, so OP is the hypotenuse. Measuring in centimetres gives $T P^2=13^2-5^2=144$. Therefore $T P=12$ cm. The difference $13-5=8$ cm would measure a gap along a line through the centre instead.
    ])[A tangent from P meets the circle at T. The radius is 5 cm and OP is 13 cm. Find the tangent length TP.]
  ]

  #block(breakable: false)[
    #activity([4.12])[From the same point P a second tangent touches the circle at U. Prove that $P U=P T$ using Pythagoras. Which two lengths are shared or equal in the calculation?]
  ]

  #h3[Seeing a chord from the centre and from the rim]

  Imagine two lights at A and B on a circular harbour wall. At a point P on the wall, the angle between your lines of sight to the lights is $angle A P B$. We say the chord AB *subtends* this angle at P. The vertex lies on the circle, so this is an *inscribed angle*. Its intercepted arc runs from A to B without passing through P.

  #diagram(68,(edge,mark,dot,arrow,arc,polar)=>{
    let o=(56,34)
    let p=polar(o,27,90)
    ring(o,27)
    edge(p,polar(o,27,270),dashed:true)
    for (a,id) in ((210,[A]),(330,[B])) {
      let q=polar(o,27,a)
      edge(p,q)
      edge(o,q)
      dot(q)
      mark(polar(o,32,a),id)
    }
    arc(o,27,210,330)
    arc(o,7,210,330)
    arc(p,11,240,300)
    for (q,id) in (((56,3),[P]),((52,32),[O]),((56,65),[D]),((52,22),[$x$]),((60,22),[$y$])) { mark(q,id) }
    dot(o)
  })

  #block(breakable: false)[
    #definition("Angle at the centre")[
      The angle at the centre is twice the angle at the circumference standing on the same arc. Always select the arc opposite the inscribed vertex. This can require a reflex angle at the centre.
    ]
  ]

  Here is a proof for the arrangement drawn. Extend PO to a diameter PD. Let $x=angle A P O$ and $y=angle O P B$. Since $O P=O A$, triangle OPA is isosceles. Its two base angles are $x$. By the exterior angle theorem, $angle A O D=2x$. The same reasoning in OPB gives $angle D O B=2y$. Adding gives
  $ angle A O B=2x+2y=2(x+y)=2 angle A P B. $

  If the diameter lies outside the inscribed angle, take the difference of the two angles at P and the corresponding difference at O. If one arm is itself a diameter, only one isosceles triangle is needed.

  #block(breakable: false)[
    #example("4.13", title: "Which arc is intercepted?", solution: [
      At a point P on the major arc the intercepted arc is the minor one. The angle is $120 degree/2=60 degree$. From a point on the minor arc the intercepted arc is the major one. Its central angle is $360 degree-120 degree=240 degree$, giving an inscribed angle of $120 degree$.
    ])[The minor arc AB has central angle $120 degree$. Find the angle subtended by AB at a point on each of the two arcs, away from the endpoints.]
  ]

  #block(breakable: false)[
    #activity([4.13])[An inscribed angle APB measures $112 degree$. Find the central angle on its intercepted arc and the smaller angle between OA and OB. On which arc does P lie?]
  ]

  #h3[Equal angles and the semicircle]

  Move P along one arc without crossing A or B. The opposite arc stays fixed, so the central angle stays fixed. Every inscribed angle on that same side of the chord is half the same central angle. This is the *same segment theorem*.

  #diagram(58,(edge,mark,dot,arrow,arc,polar)=>{
    let o=(56,29)
    ring(o,24)
    let a=(32,29)
    let b=(80,29)
    edge(a,b)
    dot(o)
    for (t,id) in ((130,[P]),(55,[Q])) {
      let p=polar(o,24,t)
      edge(a,p)
      edge(b,p)
      let u=polar(p,4,180+t/2)
      let v=polar(p,4,270+t/2)
      let w=polar(u,4,270+t/2)
      edge(u,w,c:accent)
      edge(v,w,c:accent)
      mark(polar(o,30,t),id)
    }
    mark((28,29),[A])
    mark((84,29),[B])
    mark((56,33),[O])
  })

  If AB is a diameter, either intercepted semicircle has a central angle of $180 degree$. The inscribed angle is therefore $90 degree$. This result is often called *Thales' theorem*.

  #block(breakable: false)[
    #example("4.14", title: "A right angle without a set square", solution: [
      Draw AB of length 10 cm and bisect it at O. Draw the circle with centre O and radius 5 cm. With centre A and radius 6 cm mark an intersection P on this circle. Since AB is a diameter, APB is right-angled at P. Hence $P B=sqrt(10^2-6^2)=8$ cm.
    ])[Construct a right triangle with hypotenuse AB of length 10 cm and leg AP of length 6 cm. Explain why the construction works and calculate PB.]
  ]

  #block(breakable: false)[
    #activity([4.14])[Two points P and Q lie on the same side of chord AB on a circle. If $angle A P B=43 degree$, find $angle A Q B$. Move Q to the other arc. What does the angle become? Could AB be a diameter?]
  ]

  #h3[Four points on one circle]

  A *cyclic quadrilateral* has all four vertices on one circle. Label the vertices A, B, C and D in boundary order. Draw diagonal BD. Which arc does the angle at A intercept? Which arc does the angle at C intercept?

  #diagram(66,(edge,mark,dot,arrow,arc,polar)=>{
    let o=(56,33)
    let pts=(155,65,-10,-80).map(t=>polar(o,26,t))
    ring(o,26)
    for (i,p) in pts.enumerate() {
      edge(p,pts.at(calc.rem(i+1,4)))
      mark(polar(o,32,(155,65,-10,-80).at(i)),("A","B","C","D").at(i))
    }
    edge(pts.at(1),pts.at(3),dashed:true)
    arc(o,26,-80,65)
  })

  Angle BAD intercepts arc BCD, highlighted in the diagram. Angle BCD intercepts the remaining arc BAD. Together the arcs make a full circle. Taking half of their central angles gives
  $ angle B A D+angle B C D=360 degree/2=180 degree. $
  The same reasoning with diagonal AC shows that the angles at B and D also add to $180 degree$. Thus opposite angles of a cyclic quadrilateral are supplementary.

  #block(breakable: false)[
    #example("4.15", title: "Using the opposite pair", solution: [
      The angles at A and C are opposite, so $(3x+5)+(2x+15)=180$. Hence $5x=160$ and $x=32$. The angles are $101 degree$ and $79 degree$. The angle at D is $180 degree-82 degree=98 degree$. All four add to $360 degree$, as required.
    ])[In a cyclic quadrilateral ABCD the angles at A and C measure $(3x+5) degree$ and $(2x+15) degree$. The angle at B is $82 degree$. Find the remaining angles.]
  ]

  #block(breakable: false)[
    #activity([4.15])[Could a parallelogram with a $70 degree$ interior angle be cyclic? Use the fact that opposite angles in a parallelogram are equal to determine which parallelograms can be cyclic. Explain how to draw a circle through the corners of a rectangle.]
  ]

  #pagebreak(weak:true)
  #h2(numbered: false)[Summary of Section 4]

  Draw the centre and mark the radius before calculating. A chord is straight, an arc is curved, and a segment is the region between them. For an arc and its sector use the same fraction $f=theta/(360 degree)$ of a full turn.

  #align(center)[#data-table(columns:(1.5fr,1fr,1fr),
    [Quantity],[Formula],[Unit type],
    [Circumference],[$2 pi r$],[Length],
    [Disc area],[$pi r^2$],[Area],
    [Arc length],[$f times 2 pi r$],[Length],
    [Sector area],[$f times pi r^2$],[Area],
  )]

  A tangent is perpendicular to the radius at contact. For an inscribed angle, mark the arc that does not contain its vertex. The central angle on that arc is twice the inscribed angle. This explains equal angles in the same segment, right angles in a semicircle and supplementary opposite angles in a cyclic quadrilateral.

  #h2(numbered: false)[Exercises for Section 4]

  #block(breakable: false)[
    #prompt([4.1])[On a circle of radius 13 cm, a chord AB is 24 cm long. The perpendicular from O meets AB at M. Explain why M is the midpoint and find OM. How long is the shortest segment from M to the circle?]
  ]

  #block(breakable: false)[
    #prompt([4.2])[A bicycle wheel has diameter 68 cm. How far does it travel in 250 complete turns without slipping? Give an exact distance in metres and round to the nearest metre. How many complete turns are needed to reach or pass 1 km?]
  ]

  #block(breakable: false)[
    #prompt([4.3])[An annular path surrounds a circular pool of diameter 10 m. The path is 1.5 m wide everywhere. Find the path area and the combined length of edging for both boundaries. Keep $pi$ in your answers.]
  ]

  #block(breakable: false)[
    #prompt([4.4])[A sector of radius 18 cm has arc length $15 pi$ cm. Find the central angle in degrees, the sector area and the perimeter. Express the angle in radians as a check.]
  ]

  #block(breakable: false)[
    #prompt([4.5])[Two radii of length 8 cm enclose an angle of $60 degree$. Find the exact area of the minor segment. Explain why the triangle formed by the radii and the chord is equilateral.]
  ]

  #block(breakable: false)[
    #prompt([4.6])[From a point P outside a circle of radius 7 cm, the tangent PT measures 24 cm. The line through P and O cuts the circle first at A and then at B. Find PA and PB. Compare their product with $P T^2$. Does the same calculation work for any external P?]
  ]

  #pagebreak(weak:true)
  #block(sticky:true)[*Angles and constructions*]

  #diagram(64,(edge,mark,dot,arrow,arc,polar)=>{
    let o=(56,32)
    let pts=(180,110,0,-70).map(t=>polar(o,25,t))
    ring(o,25)
    for (i,p) in pts.enumerate() {
      mark(polar(o,31,(180,110,0,-70).at(i)),("A","B","C","D").at(i))
      edge(p,pts.at(calc.rem(i+1,4)))
    }
    edge(pts.first(),pts.at(2),c:accent)
    edge(pts.at(1),pts.at(3),dashed:true)
    dot(o)
    mark((51,36),[O])
  })

  #block(breakable: false)[
    #prompt([4.7])[In the diagram AC and BD are diameters. Given $angle B A C=55 degree$, find $angle A B C$, $angle B C A$, $angle B D C$ and the smaller $angle B O C$. Give a reason for each answer.]
  ]

  #block(breakable: false)[
    #prompt([4.8])[In a different cyclic quadrilateral ABCD, the angle at A is $104 degree$ and the angle at B is $73 degree$. Find the other two angles. Extend BC beyond C to E. Explain why the exterior angle DCE equals the interior angle at A.]
  ]

  #block(breakable: false)[
    #prompt([4.9])[Draw a circle of radius 3 cm and mark P at distance 7 cm from O. Construct a second circle with OP as diameter. Join P to the two intersections of the circles. Prove that both lines are tangents to the first circle and calculate each tangent length.]
  ]

  #block(breakable: false)[
    #prompt([4.10])[The window wiper now covers only the part between 8 cm and 30 cm from the pivot and turns through $120 degree$. Find the exact area swept and the perimeter of the swept region. Compare the area with that swept by the full blade in Example 4.9.]
  ]
]
