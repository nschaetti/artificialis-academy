#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "../geometry.typ": diagram, accent

#let tri(edge,a,b,c) = {
  edge(a,b)
  edge(b,c)
  edge(c,a)
}

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[#show regex("Triangles, Congruence and Similarity"): it => context text(size: calc.min(20pt, text.size), it)
    Triangles, Congruence and Similarity]

  Make a rectangle from four strips of card joined by paper fasteners at the corners. Hold the bottom strip still and push the top one sideways. The rectangle leans even though the lengths of the strips stay the same. Now fasten a fifth strip across a diagonal. Try the same push.

  The carpenter building the landing stage faces the same problem. A diagonal brace divides the frame into two triangles. What makes a triangle rigid? How long should the brace be? And what can a small drawing tell us about the full-sized frame?

  #h2[Classification of triangles]

  Choose three non-collinear points A, B and C. Joining each pair by a segment forms the *triangle* $triangle A B C$. The points are its vertices. Each side lies opposite one vertex. For example, BC is the side that does not touch A, so it lies opposite the angle at A.

  #diagram(39,(edge,mark,dot,arrow,arc,polar)=>{
    for (x,h,s,id) in ((19,12*calc.sqrt(3),0,[I]),(56,26,0,[II]),(93,18,-6,[III])) {
      let a=(x - 12,30)
      let b=(x+12,30)
      let c=(x+s,30 - h)
      tri(edge,a,b,c)
      mark((x,35),id)
      if s==0 {
        for t in (-1,1) {
          edge((x+6*t - 2,30 - h/2 - t),(x+6*t+2,30 - h/2+t),c:accent)
        }
        if x==19 { edge((x,28),(x,32),c:accent) }
      }
    }
  })

  Matching ticks indicate equal lengths. In II only the two marked sides are equal. The three sides in III are given to be different. The drawings illustrate three descriptions that we can make using side lengths.

  #block(breakable: false)[
    #definition("Classifying by sides")[
      An *equilateral* triangle has three equal sides. An *isosceles* triangle has at least two equal sides. A *scalene* triangle has three different side lengths. We use the inclusive convention, so every equilateral triangle is also isosceles.
    ]
  ]

  #block(breakable: false)[
    #example("2.1", title: "Choosing a base", solution: [
      The equal sides meet at P. Calling QR the base makes P the apex, and the base angles are at Q and R. Since PQ and PR have equal lengths, the triangle is isosceles. Nothing changes if the drawing is turned so that QR is vertical.
    ])[In triangle PQR, $P Q=P R=5$ cm and $Q R=6$ cm. Classify the triangle and identify the side opposite the meeting point of the equal sides.]
  ]

  #block(breakable: false)[
    #activity([2.1])[Classify triangles with side lengths (a) 7, 7, 7, (b) 7, 8, 7 and (c) 7, 8, 9 in centimetres. Give every applicable side classification. In (b), which length would you use as the base when describing the equal sides?]
  ]

  #h3[Classifying by angles]

  Use the widest interior angle to make a second classification. A triangle is *acute* if all three angles are acute, *right-angled* if one angle is right, and *obtuse* if one angle is obtuse. An angle classification can be combined with a side classification.

  #diagram(34,(edge,mark,dot,arrow,arc,polar)=>{
    tri(edge,(4,25),(32,25),(15,4))
    tri(edge,(45,25),(66,25),(45,4))
    edge((45,21),(49,21),c:accent)
    edge((49,21),(49,25),c:accent)
    edge((43,14),(47,14),c:accent)
    edge((55,23),(55,27),c:accent)
    tri(edge,(76,25),(108,25),(87,16))
    for (x,id) in ((18,[Acute]),(55,[Right]),(92,[Obtuse])) { mark((x,30),id) }
  })

  #block(breakable: false)[
    #example("2.2", title: "Two descriptions of one corner", solution: [
      A diagonal joins two opposite corners. Each resulting triangle contains two adjacent sides of the square. They have equal lengths and enclose a right angle. Both triangles are therefore right-angled and isosceles.
    ])[Cut a square card along one diagonal. Classify each piece in two ways using the properties of the square.]
  ]

  #block(breakable: false)[
    #activity([2.2])[Draw a right angle at O. Mark A and B on different arms with $O A=3$ cm and $O B=4$ cm. Join A to B and measure AB. Classify the triangle. Which part of your answer uses a measurement?]
  ]

  #h2[Fundamental properties of triangles]

  Draw a large triangle and tear off its three corners. Place the corners side by side with their vertices together. The outside arms appear to make a straight line. A drawing with parallel lines explains why this works for every triangle in a plane.

  #diagram(53,(edge,mark,dot,arrow,arc,polar)=>{
    edge((8,11),(104,11))
    edge((17,44),(103,44))
    for y in (11,44) { arrow((26,y),0) }
    edge((17,44),(48,11))
    edge((48,11),(88,44))
    for (p,id) in (((13,48),[A]),((88,49),[B]),((48,6),[C]),((104,48),[D]),((36,16),[$alpha$]),((61,16),[$beta$]),((48,21),[$gamma$]),((30,39),[$alpha$]),((74,39),[$beta$])) { mark(p,id) }
    arc((17,44),8,0,46.8)
    arc((88,44),8,140.5,180)
    arc((48,11),8,180,226.8)
    arc((48,11),8,320.5,360)
    arc((48,11),6,226.8,320.5)
  })

  Draw the line through C parallel to AB. Treat AC and BC as transversals in turn. By alternate interior angles, the angles beside the top corner equal the base angles $alpha$ and $beta$. Together with $gamma$ they fill a straight angle. Thus
  $ alpha+beta+gamma=180 degree. $
  In particular, two right angles would leave nothing for the third corner. This explains why a triangle can have at most one angle of $90 degree$ or more.

  #block(breakable: false)[
    #example("2.3", title: "Using the sum to classify a triangle", solution: [
      The remaining angle is $180 degree-38 degree-47 degree=95 degree$. It exceeds a right angle by $5 degree$, so the triangle is obtuse. An accurate sketch would make that small difference hard to judge by eye.
    ])[Two interior angles measure $38 degree$ and $47 degree$. Find the third and classify the triangle by its angles.]
  ]

  #block(breakable: false)[
    #activity([2.3])[In another triangle the angles are in the ratio $2:3:4$. Find all three angles and classify the triangle. Why is the total here different from the total for three gaps around a point?]
  ]

  #h3[Looking outside the triangle]

  Extend AB beyond B to D as in the figure. The *exterior angle* CBD and the interior angle at B are supplementary. Subtracting the interior angle at B from the angle sum leaves the other two interior angles. Consequently
  $ angle C B D=180 degree-beta=alpha+gamma. $
  This gives two ways to calculate the same exterior angle.

  #block(breakable: false)[
    #example("2.4", title: "Recovering two missing angles", solution: [
      The interior angle at B is $180 degree-126 degree=54 degree$. The two remote angles add to $126 degree$, so the angle at C is $126 degree-49 degree=77 degree$. The check is $49+54+77=180$.
    ])[In a new triangle with AB extended through B, the exterior angle is $126 degree$ and the angle at A is $49 degree$. Find the interior angles at B and C.]
  ]

  #block(breakable: false)[
    #activity([2.4])[An exterior angle is $132 degree$. The two remote interior angles are in the ratio $5:6$. Find all three interior angles. Is the exterior angle greater than each remote angle? Explain why this must always happen.]
  ]

  #h3[Can three lengths close up?]

  Put two pins 8 cm apart. Can strips of length 3 cm and 4 cm pivoting about the pins meet? Even pointing directly towards one another, they leave a gap of 1 cm. Replacing the second strip by a 5 cm strip merely brings the tips together on the line.

  #diagram(65,(edge,mark,dot,arrow,arc,polar)=>{
    for (y,r) in ((9,32),(25,40),(55,48)) {
      edge((22,y),(86,y),dashed:true)
      arc((22,y),24,-12,if y==55 {44} else {15})
      arc((86,y),r,if y==55 {155} else {168},190)
      dot((22,y))
      dot((86,y))
      mark((10,y),[3, #str(int(r/8)), 8])
      if y==55 {
        let x=(64*64+24*24-48*48)/128
        let p=(22+x,y - calc.sqrt(24*24-x*x))
        edge((22,y),p)
        edge((86,y),p)
        dot(p)
      }
    }
  })

  #block(breakable: false)[
    #definition("Triangle inequality")[
      In a triangle the sum of any two side lengths exceeds the third. For three positive lengths it suffices to check that the two shortest add to more than the longest. Equality gives a straight, collapsed figure.
    ]
  ]

  #block(breakable: false)[
    #example("2.5", title: "Constructing a triangle from three lengths", solution: [
      Since $3+6>8$, the lengths work. Draw AB of length 8 cm. Draw an arc of radius 3 cm about A and one of radius 6 cm about B. Join either crossing C to A and B. The two choices of C lie on opposite sides of AB and give mirror images.
    ])[Construct a triangle with sides 3 cm, 6 cm and 8 cm. Why can you choose a crossing on either side of the base?]
  ]

  #block(breakable: false)[
    #activity([2.5])[Two sides measure 5 cm and 9 cm. Find the full range of possible lengths $x$ for the third side. Explain what happens at both endpoints and list the possible whole numbers of centimetres.]
  ]

  #h2[Congruence]

  Trace one of the two triangles you constructed on the 8 cm base. Turn the tracing paper over about the base. The traced corner falls on the other crossing, and the three sides match. This is the sense in which the triangles are identical in shape and size.

  #block(breakable: false)[
    #definition("Congruent triangles")[
      Two triangles are *congruent* if one can be made to coincide with the other by sliding, turning or reflecting it, or by combining these movements. In $triangle A B C ≅ triangle P Q R$ the order pairs A with P, B with Q and C with R.
    ]
  ]

  #diagram(43,(edge,mark,dot,arrow,arc,polar)=>{
    tri(edge,(10,35),(46,35),(19,8))
    tri(edge,(101,35),(65,35),(92,8))
    for (p,id) in (((6,38),[A]),((49,38),[B]),((19,4),[C]),((105,38),[P]),((62,38),[Q]),((92,4),[R])) { mark(p,id) }
    for x in (28,83) { edge((x,33),(x,37),c:accent) }
    for y in (20,23) {
      let x=10+(35 - y)/3
      edge((x - 2,y - 0.7),(x+2,y+0.7),c:accent)
      edge((109 - x,y+0.7),(113 - x,y - 0.7),c:accent)
    }
  })

  #block(breakable: false)[
    #example("2.6", title: "Matching the corners", solution: [
      The single marks pair AB with PQ. The double marks pair AC with PR. Their shared endpoint A therefore matches P. The remaining side BC matches QR, and the angle ACB matches PRQ. We used the stated congruence for the unmarked side.
    ])[The two triangles shown are congruent. Use the marks to explain the correspondence. Which side matches BC and which angle matches ACB?]
  ]

  #block(breakable: false)[
    #activity([2.6])[Write the same congruence starting with $triangle C A B$. In another pair with the same correspondence, if $angle P Q R=52 degree$ and $A C=7$ cm, give the matching angle and length. Would the two pairs of ticks alone establish congruence?]
  ]

  #h3[Which measurements fix the triangle?]

  Imagine sending construction instructions to a friend. The test of the instructions is whether every successful construction produces the same triangle up to congruence.

  #align(center)[#data-table(columns:(0.7fr,1.5fr,2fr),
    [Test],[Matching data],[Why the shape is fixed],
    [SSS],[Three sides],[Two compass arcs locate the third vertex up to reflection.],
    [SAS],[Two sides and the included angle],[Draw the angle and mark the two distances along its arms.],
    [ASA],[Two angles and the side between them],[Draw the side. The two prescribed rays meet at one point.],
    [AAS],[Two angles and another side],[Find the third angle from the sum, then use ASA.],
  )]

  In SAS the *included angle* is where the two given sides meet. To see why the word matters, draw a ray from A making $30 degree$ with an 8 cm base AB. A circle of radius 5 cm centred at B meets the ray twice. Either crossing can be C.

  #diagram(49,(edge,mark,dot,arrow,arc,polar)=>{
    let a=(10,42)
    let b=(74,42)
    edge(a,b)
    edge(a,polar(a,83,30))
    arc(b,40,48,168)
    arc(a,13,0,30)
    mark((31,37),[$30 degree$])
    for (s,id) in ((-1,[C]),(1,[$C'$])) {
      let p=polar(a,32*calc.sqrt(3)+s*24,30)
      edge(b,p,dashed:s==1)
      dot(p)
      mark((p.first() - 3,p.last() - 4),id)
    }
    mark((7,45),[A])
    mark((77,45),[B])
  })

  #block(breakable: false)[
    #example("2.7", title: "One angle in two different places", solution: [
      In the diagram AB and BC are fixed but the angle at A is opposite BC. The two crossings give different lengths AC, so the information is insufficient. If the $30 degree$ angle is at B instead, it lies between BA and BC. SAS fixes the triangle.
    ])[Compare the data $A B=8$ cm, $B C=5$ cm and $angle B A C=30 degree$ with the same lengths and $angle A B C=30 degree$. Which instructions guarantee congruence?]
  ]

  #block(breakable: false)[
    #activity([2.7])[Two triangles each have angles of $48 degree$ and $72 degree$. In both triangles the side opposite the $48 degree$ angle is 6 cm long. Explain why they are congruent. What changes if the side length is omitted?]
  ]

  #h3[Using congruence to prove a property]

  A drawing can suggest a result even when it cannot establish it. In the next figure the tick marks are the information we may use. We want to prove that the two base angles are equal.

  #diagram(48,(edge,mark,dot,arrow,arc,polar)=>{
    tri(edge,(26,39),(86,39),(56,7))
    edge((56,7),(56,39),dashed:true)
    for (p,id) in (((56,3),[A]),((23,43),[B]),((89,43),[C]),((56,44),[M])) { mark(p,id) }
    edge((39,21),(43,25),c:accent)
    edge((69,25),(73,21),c:accent)
    for x in (40,42,70,72) { edge((x,37),(x,41),c:accent) }
  })

  #block(breakable: false)[
    #example("2.8", title: "The base angles of an isosceles triangle", solution: [
      Compare ABM with ACM. We have $A B=A C$ by assumption and $B M=C M$ because M is the midpoint. The side AM belongs to both triangles. By SSS they are congruent, with B corresponding to C. Hence $angle A B M=angle A C M$. These are the base angles of ABC.
    ])[Given $A B=A C$ and M the midpoint of BC, prove that the angles at B and C are equal.]
  ]

  #block(breakable: false)[
    #activity([2.8])[Use the same congruence to show that AM bisects the angle at A and that AM is perpendicular to BC. Which step needs the fact that B, M and C are collinear?]
  ]

  #h2[Similarity]

  Enlarge a photograph of a triangular frame. The angles stay the same while every length increases by the same factor. Now stretch just the width. Which corners still match the photograph? Try the two changes on squared paper.

  #block(breakable: false)[
    #definition("Similar triangles")[
      In $triangle A B C ∼ triangle D E F$, corresponding angles are equal and corresponding lengths are proportional. The *scale factor* from ABC to DEF is
      $ k=(D E)/(A B)=(E F)/(B C)=(D F)/(A C). $
      The order of the letters matters. A scale factor of 1 gives congruence.
    ]
  ]

  #diagram(48,(edge,mark,dot,arrow,arc,polar)=>{
    tri(edge,(8,39),(36,39),(12,29))
    tri(edge,(48,39),(104,39),(56,19))
    for (p,id) in (((5,43),[A]),((36,43),[B]),((12,25),[C]),((47,43),[D]),((105,43),[E]),((56,15),[F]),((22,43),[7]),((76,43),[14])) { mark(p,id) }
  })

  #block(breakable: false)[
    #example("2.9", title: "Choosing a direction for the ratio", solution: [
      From the smaller to the larger triangle the factor is $14/7=2$. Thus $E F=2 times 6.5=13$ cm. In the reverse direction use $1/2$. A point 4 cm along DF from D corresponds to a point 2 cm along AC from A.
    ])[The diagram shows similar triangles with AB and DE labelled in centimetres. Given $B C=6.5$ cm, find EF and the reverse scale factor. Locate the point on AC corresponding to a point 4 cm from D along DF.]
  ]

  #block(breakable: false)[
    #activity([2.9])[Two similar triangular panels have corresponding sides 12 cm and 9 cm. The larger has perimeter 40 cm. Find the scale factor from larger to smaller and the smaller perimeter. Explain why the same factor applies to the perimeter.]
  ]

  #h3[Recognising and constructing similar triangles]

  Three tests let us recognise similarity from partial information.

  - *AA.* Two pairs of equal angles fix the third pair by the angle sum.
  - *SAS similarity.* Two pairs of sides are in the same ratio and the angles between them agree.
  - *SSS similarity.* All three pairs of corresponding sides are in the same ratio.

  To see why AA works, enlarge or reduce one triangle until the side between its two known angles matches the corresponding side of the other. ASA now gives congruence. The same rescaling turns the other two tests into the SAS and SSS congruence tests.

  #diagram(54,(edge,mark,dot,arrow,arc,polar)=>{
    tri(edge,(20,47),(92,47),(44,7))
    edge((32,27),(68,27))
    for y in (27,47) { arrow((53,y),0) }
    for (p,id) in (((44,3),[A]),((17,49),[B]),((95,49),[C]),((28,26),[D]),((72,26),[E])) { mark(p,id) }
  })

  #block(breakable: false)[
    #example("2.10", title: "A parallel cut", solution: [
      The triangles ADE and ABC share the angle at A. Since DE is parallel to BC, the angles ADE and ABC correspond and are equal. AA gives similarity. The factor from ABC to ADE is $(A D)/(A B)=1/2$. Hence $A E=(A C)/2$ and $D E=(B C)/2$. For a 9 cm base, DE measures 4.5 cm.
    ])[Draw ABC. Construct the midpoint D of AB. Through D draw a parallel to BC meeting AC at E. Explain why E is the midpoint of AC and find DE when BC is 9 cm.]
  ]

  #block(breakable: false)[
    #activity([2.10])[Instead choose D one third of the way from A to B. With DE parallel to BC, find AE and DE when AC is 12 cm and BC is 9 cm. A second triangle has sides 4, 6 and 8 cm. Is it similar to one with sides 6, 9 and 13 cm?]
  ]

  #h2[The Pythagorean theorem]

  The rectangular frame is 4.8 m long and 1.6 m wide. Its diagonal is longer than either edge, but shorter than walking along both edges. That gives a range from 4.8 m to 6.4 m. A right angle lets us do much better.

  #block(breakable: false)[
    #definition("The sides of a right-angled triangle")[
      The two sides forming the right angle are the *legs*. The side opposite the right angle is the *hypotenuse*. If the legs have lengths $a$ and $b$ and the hypotenuse has length $c$, the *Pythagorean theorem* states that
      $ a^2+b^2=c^2. $
    ]
  ]

  #diagram(78,(edge,mark,dot,arrow,arc,polar)=>{
    let a=(48,46)
    let b=(72,46)
    let c=(48,28)
    tri(edge,a,b,c)
    for pts in ((a,(48,70),(72,70),b),(a,(30,46),(30,28),c),(c,(66,4),(90,22),b)) {
      for (p,q) in pts.slice(0,-1).zip(pts.slice(1)) { edge(p,q,c:accent) }
    }
    edge((48,42),(52,42))
    edge((52,42),(52,46))
    mark((39,37),[$3^2$])
    mark((60,58),[$4^2$])
    mark((69,25),[$5^2$])
  })

  Each square is drawn on a side of the triangle. If the lengths are in centimetres, the squares have areas 9, 16 and 25 square centimetres. Adding the two smaller areas gives exactly the largest. The next construction shows why the same relationship holds for any right-angled triangle.

  #block(breakable: false)[
    #example("2.11", title: "From area back to length", solution: [
      The area on the hypotenuse is $6^2+8^2=36+64=100$ square centimetres. A square of area 100 has side length $sqrt(100)=10$ cm. We take the positive square root because we need a length.
    ])[Two legs measure 6 cm and 8 cm. Find the area of the square on the hypotenuse and then the hypotenuse itself.]
  ]

  #block(breakable: false)[
    #activity([2.11])[A right-angled triangle has legs 1 m and 100 cm. Convert to one unit before calculating. Give the hypotenuse exactly in metres and to the nearest centimetre. Why would $1^2+100^2$ be inappropriate?]
  ]

  #h3[Four pieces and two arrangements]

  Cut four copies of one right-angled triangle from paper. Use legs of 3 cm and 4 cm if you would like a concrete example. Label the legs $a$ and $b$ and the hypotenuse $c$. On two sheets draw identical squares of side $a+b$.

  #diagram(61,(edge,mark,dot,arrow,arc,polar)=>{
    for x in (5,64) {
      let corners=((x,9),(x+42,9),(x+42,51),(x,51),(x,9))
      for (p,q) in corners.slice(0,-1).zip(corners.slice(1)) { edge(p,q) }
      mark((x+9,5),[$a$])
      mark((x+30,5),[$b$])
    }
    let inner=((23,9),(47,27),(29,51),(5,33),(23,9))
    for (p,q) in inner.slice(0,-1).zip(inner.slice(1)) { edge(p,q,c:accent) }
    mark((26,30),[$c^2$])
    edge((82,9),(82,51),c:accent)
    edge((64,27),(106,27),c:accent)
    edge((82,9),(106,27))
    edge((64,27),(82,51))
    mark((73,18),[$a^2$])
    mark((94,39),[$b^2$])
    mark((26,56),[I])
    mark((85,56),[II])
  })

  In I place one right angle at each outer corner. The four hypotenuses bound the central gap. Its sides all have length $c$. At each corner of the gap, one neighbouring piece contributes the smaller acute angle and the other contributes the larger one, or both contribute $45 degree$ in the isosceles case. These angles and the gap angle lie on a straight line. Together the acute angles make $90 degree$, leaving $90 degree$ for the gap angle. The gap is a square.

  In II pair the same four triangles to make two rectangles of sides $a$ and $b$. Place these in opposite corners as shown. The uncovered squares have sides $a$ and $b$. The outer area and the four pieces are unchanged, so the uncovered areas are equal. This proves $c^2=a^2+b^2$.

  #block(breakable: false)[
    #example("2.12", title: "Checking the uncovered area", solution: [
      The outer square has area $7^2=49$ square centimetres. Each pair of triangles covers a rectangle of area $3 times 4=12$. The uncovered area is $49-2 times 12=25$ square centimetres, agreeing with $3^2+4^2$.
    ])[For the 3 cm and 4 cm paper pieces, calculate the gap area from the outer square and the rectangles without using the hypotenuse.]
  ]

  #block(breakable: false)[
    #activity([2.12])[Repeat the area check with legs of 5 cm and 12 cm. Deduce the hypotenuse. Why would four equal sides alone be insufficient to identify the central gap in I as a square?]
  ]

  #h3[Finding a leg and testing a corner]

  The hypotenuse is always the longest side since its square exceeds the square of either positive leg. If the missing length is a leg, subtract the square of the known leg from the square of the hypotenuse before taking a square root.

  #block(breakable: false)[
    #example("2.13", title: "The missing horizontal distance", solution: [
      The cable lies opposite the right angle between the mast and the level ground. If the horizontal distance is $x$ metres, then
      $ x^2+8^2=10^2, quad x^2=100-64=36. $
      Thus $x=6$ m. Adding the squares would give an answer longer than the cable, which is impossible.
    ])[A taut 10 m cable runs from the top of an 8 m vertical mast to a ground anchor. The ground is level. Find the distance from the mast foot to the anchor.]
  ]

  #block(breakable: false)[
    #activity([2.13])[The hypotenuse of a right-angled triangle is 15 cm and one leg is 9 cm. Find the other leg. Compare the three lengths with those in the diagram at the start of Subsection 2.5.]
  ]

  #h3[The converse and Pythagorean triples]

  Suppose we know the three lengths but have no right-angle mark. The *converse* says that if $a^2+b^2=c^2$, the angle opposite $c$ is right. To justify this, construct a new right-angled triangle with legs $a$ and $b$. The theorem gives its hypotenuse as $sqrt(a^2+b^2)=c$. By SSS the original triangle is congruent to this new one. Its corresponding angle must therefore be right.

  A *Pythagorean triple* consists of three positive integers satisfying the equation. Multiplying all three by the same positive integer gives another triple, since every squared term acquires the same factor.

  #block(breakable: false)[
    #example("2.14", title: "Checking a frame with a tape measure", solution: [
      The diagonal is the longest side. In centimetres, $7^2+24^2=49+576=625=25^2$. By the converse, the angle between the short sides is right. With a diagonal of 26 cm the square would be 676, so those exact lengths could not form a right angle.
    ])[Two adjacent sides of a proposed rectangular frame measure 7 cm and 24 cm. Test proposed diagonal lengths of 25 cm and 26 cm. Which is consistent with a right angle?]
  ]

  #block(breakable: false)[
    #activity([2.14])[Test 8, 15, 17 and 6, 8, 11 as possible Pythagorean triples. Use the successful triple to produce a new one whose shortest side is 40.]
  ]

  #h2[Applications of triangle geometry]

  A flagpole stands on the level shore. Its top is out of reach, but its shadow ends beside the path. Place a vertical measuring stick nearby. The two verticals are parallel and the sunlight reaches both objects from effectively the same direction.

  #diagram(57,(edge,mark,dot,arrow,arc,polar)=>{
    for (x,h,w) in ((7,42,63),(82,14,21)) {
      tri(edge,(x,48),(x,48 - h),(x+w,48))
      edge((x,45),(x+3,45),c:accent)
      edge((x+3,45),(x+3,48),c:accent)
      arc((x+w,48),8,146.31,180)
    }
    mark((13,26),[$H$])
    mark((38,53),[9 m])
    mark((74,41),[2 m])
    mark((93,53),[3 m])
  })

  #block(breakable: false)[
    #example("2.15", title: "Measuring a height indirectly", solution: [
      Both triangles have a right angle at the ground and equal angles at the shadow tips because the light rays are parallel. AA gives similarity. The scale factor from the stick to the pole is $9/3=3$. Hence $H=3 times 2=6$ m. The height is shorter than the shadow, as it is for the stick.
    ])[At the same instant a 2 m stick casts a 3 m shadow and the pole casts a 9 m shadow. Find the height of the pole and state the geometric reason for your calculation.]
  ]

  #block(breakable: false)[
    #activity([2.15])[A vertical 1.5 m stick casts a shadow 2 m long. At the same time a tree casts an 11 m shadow on the same level ground. Estimate the height of the tree if its top is directly above its base. Why might a measurement of the stick made an hour later spoil the estimate?]
  ]

  #h3[Returning to the landing stage]

  The frame measures 4.8 m by 1.6 m. A scale of $1:40$ means that 1 cm on paper represents 40 cm on the frame. Draw a 12 cm segment. Construct a perpendicular at one end, mark off 4 cm, and complete the rectangle with parallels. Draw the diagonal and measure it before reading the calculation.

  #diagram(46,(edge,mark,dot,arrow,arc,polar)=>{
    edge((11,8),(101,8))
    edge((101,8),(101,38))
    edge((101,38),(11,38))
    edge((11,38),(11,8))
    edge((11,38),(101,8),c:accent)
    edge((11,12),(15,12))
    edge((15,12),(15,8))
    for (p,id) in (((7,6),[A]),((105,6),[B]),((105,40),[C]),((7,40),[D]),((56,4),[4.8 m]),((5,23),[1.6 m])) { mark(p,id) }
  })

  #block(breakable: false)[
    #example("2.16", title: "Sizing the diagonal brace", solution: [
      Triangle DAB is right-angled at A. The required distance is
      $ D B=sqrt(4.8^2+1.6^2) " m"=sqrt(25.6) " m" approx 5.060 " m". $
      The drawing gives $sqrt(12^2+4^2) approx 12.65$ cm. Multiplication by 40 gives about 506 cm. Both routes agree. The other triangle has sides 4.8 m, 1.6 m and the same diagonal. SSS fixes both shapes, so the fastened frame cannot lean as it did at the start.
    ])[Find the distance between the opposite corner pins D and B to the nearest millimetre. Check it using the scale drawing. Explain why the brace prevents the frame changing shape.]
  ]

  The distance between pins is a geometric length. A workshop cutting list would also need details of how the ends are attached. A ruler error of 1 mm on this drawing would represent 40 mm on the frame.

  #block(breakable: false)[
    #activity([2.16])[An otherwise identical frame has twice the length and twice the width. Find the new diagonal using similarity. Would doubling the length alone double the diagonal? Check by calculation.]
  ]

  #h2(numbered: false)[Summary of Section 2]

  Classify a triangle by its sides and by its angles. Its interior angles add to $180 degree$, and an exterior angle is the sum of the two remote interior angles. Before constructing a triangle, check that the two shortest sides together exceed the longest.

  #align(center)[#data-table(columns:(1.2fr,1.6fr,1.5fr),
    [Question],[Evidence],[Conclusion],
    [Can the triangles coincide?],[SSS, SAS, ASA or AAS with equal measurements],[Corresponding lengths and angles agree.],
    [Is one a scaled copy?],[AA, proportional SSS or proportional SAS with equal included angles],[One factor relates all corresponding lengths.],
    [Is the corner right?],[For longest side $c$, check $a^2+b^2=c^2$.],[The angle opposite $c$ is right if equality holds.],
  )]

  When a length is missing, first locate the right angle or identify corresponding vertices. Write the equation before substituting lengths in a common unit. A scale drawing gives a useful check on the size of an answer.

  #h2(numbered: false)[Exercises for Section 2]

  #block(breakable: false)[
    #prompt([2.1])[The angles of a triangle are $x$, $x$ and $4x$. Find them and classify the triangle by its angles. Explain why the equal angles imply equal opposite sides by comparing the triangle with itself in reverse order.]
  ]

  #block(breakable: false)[
    #prompt([2.2])[The exterior angle at C is $116 degree$. The interior angle at A is $14 degree$ greater than the one at B. Find all three interior angles and check the sum.]
  ]

  #block(breakable: false)[
    #prompt([2.3])[Two rods have lengths 6 cm and 10 cm. A third rod has an even whole number of centimetres. List all lengths that close a triangle. Which give an isosceles triangle? Construct one possible scalene triangle with a ruler and compasses.]
  ]

  #block(breakable: false)[
    #prompt([2.4])[Two triangles have AB and DE equal, BC and EF equal, and angles ABC and DEF equal. State a congruence criterion and give the angle corresponding to BCA. Would replacing the angle information by equality at A and D still guarantee congruence?]
  ]

  #block(breakable: false)[
    #prompt([2.5])[In triangle ABC, D is on AB and E on AC. DE is parallel to BC. Given $A D=6$ cm, $D B=4$ cm, $A E=9$ cm and $D E=7.2$ cm, calculate EC and BC. State the similarity test and the direction of your scale factor.]
  ]

  #block(breakable: false)[
    #prompt([2.6])[The sides of one triangle are 6, 8 and 10 cm. Another has sides 12, 15 and 9 cm. Decide whether they are congruent, similar or neither. Test whether the second triangle is right-angled in two ways.]
  ]

  #block(breakable: false)[
    #prompt([2.7])[The diagonal of a rectangular screen is 65 cm and its width is 56 cm. Find the height. A drawing uses the scale $1:5$. Give the three corresponding lengths on the drawing and check the squared lengths there.]
  ]

  #block(breakable: false)[
    #prompt([2.8])[A vertical post 1.2 m tall casts a shadow 75 cm long. A tower casts an 18 m shadow at the same time on level ground. Find the height of the tower and the straight-line distance from its top to its shadow tip. Round only the final distance to one decimal place.]
  ]

  #pagebreak(weak:true)
  #block(sticky:true)[*A construction and a proof*]

  In Section 1 a fold suggested why the compass construction finds a midpoint. Use the marked lengths below to turn that observation into a proof. Keep the two stages separate. First establish which angles match, then use that information to compare the smaller triangles.

  #diagram(60,(edge,mark,dot,arrow,arc,polar)=>{
    let a=(56,6)
    let b=(24,30)
    let c=(88,30)
    let d=(56,54)
    tri(edge,b,a,c)
    edge(b,d)
    edge(d,c)
    edge(a,d,dashed:true)
    for (p,id) in (((56,2),[A]),((20,30),[B]),((92,30),[C]),((56,58),[D]),((61,34),[M])) { mark(p,id) }
    for x in (40,72) {
      for y in (18,42) {
        let s=if (x==40)==(y==18) {1} else {-1}
        edge((x - 1.5,y - 2*s),(x+1.5,y+2*s),c:accent)
      }
    }
  })

  #block(breakable: false)[
    #prompt([2.9])[Draw BC of length 8 cm. With radius 5 cm draw arcs from B and C meeting above at A and below at D. Mark $M$ where AD meets BC. Prove that AD bisects BC at right angles. Then calculate AD. Explain the link with the midpoint construction in Section 1.]
  ]

  #block(breakable: false)[
    #prompt([2.10])[Keep BC fixed and repeat the construction with radius 6 cm. Does M move? Are the new and original upper triangles similar? Find the new distance AD exactly. What happens if the radius falls to 4 cm?]
  ]
]
