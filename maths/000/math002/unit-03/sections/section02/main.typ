#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink = rgb("#18654e")
#let rust = rgb("#be562c")
#let pale = rgb("#e3f3eb")
#let seg(a,b,hidden:false,c:ink) = place(top+left,line(start:a,end:b,stroke:if hidden { (paint:c,thickness:0.85pt,dash:"dashed") } else {1.15pt+c}))
#let tag(x,y,t) = place(top+left,dx:x,dy:y,text(size:10pt,t))

#let edge(x,y,u,v,col:ink,dash:false) = seg((x*1mm,y*1mm),(u*1mm,v*1mm),c:col,hidden:dash)
#let mark(x,y,t) = tag(x*1mm,y*1mm,t)
#let square(x,y) = {
  edge(x - 3,y,x - 3,y - 3)
  edge(x - 3,y - 3,x,y - 3)
}
#let tri(x,y,w,h) = {
  edge(x,y,x+w,y)
  edge(x+w,y,x+w,y - h,col:rust)
  edge(x+w,y - h,x,y)
  square(x+w,y)
}
#let diagram(w,h,body) = align(center,block(width:w*1mm,height:h*1mm,body))

#with-margin-notes(enabled: true)[
  #h1(new-page:false)[#show regex("Trigonometry of Right-Angled Triangles"): it => context text(size:calc.min(19pt,text.size),it)
    Trigonometry of Right-Angled Triangles]

  Look again at the harbour light. We know the horizontal distance to the tower and the angle at which we see the lamp. How can a small triangle on a sheet of paper tell us anything about a tower 80 metres away?

  #h2[Ratios and similar triangles]

  Draw a horizontal line from A. Draw a second ray rising from A. At two points B and D on the horizontal line, draw perpendiculars until they meet the rising ray at C and E. Start with the measurements below, then try a different pair of distances along the horizontal.

  #diagram(91,51,{
    tri(7,42,72,36)
    edge(43,42,43,24,col:rust)
    square(43,42)
    mark(2,41,[A])
    mark(42,44,[B])
    mark(39,19,[C])
    mark(78,44,[D])
    mark(80,2,[E])
    mark(22,44,[4])
    mark(60,44,[4])
    mark(45,31,[2])
    mark(81,22,[4])
    mark(21,36,[$theta$])
  })

  The triangles ABC and ADE share the angle $theta$ at A. Both have a right angle. They are similar by the angle–angle criterion from Unit 2. In this drawing the large triangle is twice the size of the small one in every length. Compare the two rises per unit of horizontal distance,
  $ (B C)/(A B)=2/4=1/2 quad "and" quad (D E)/(A D)=4/8=1/2. $

  Why does the size disappear? If the lengths of two sides are $a$ and $b$, enlarging by a factor $k>0$ gives $(k a)/(k b)=a/b$. The same cancellation works for any pair of corresponding lengths taken in the same order.

  #block(breakable: false)[
    #example("2.1", title: "Extending the sight line", solution: [
      The rise is half the horizontal run, so the new height is $14/2=7$ cm. A height of 8 cm would give $8/14=4/7>1/2$, placing the new point above the ray.
    ])[A third perpendicular meets the rising ray 14 cm horizontally from A. Find the height of this new triangle. Could a height of 8 cm give the same angle at A?]
  ]

  #block(breakable: false)[
    #activity([2.1])[A student draws three right triangles with horizontal and vertical legs $(6,9)$, $(10,15)$ and $(12,16)$ in centimetres. Which two have the same angle above the horizontal? Explain without measuring an angle.]
  ]

  #h3[Choosing a reference angle]

  Turn your paper so that the longest side looks horizontal. The names of the sides must still work. Choose one acute angle as your reference and find the right angle before naming any side.

  #diagram(98,52,{
    tri(12,42,60,36)
    mark(7,41,[A])
    mark(73,42,[B])
    mark(73,2,[C])
    mark(25,36,[$theta$])
    mark(66,16,[$phi$])
    mark(30,44,[adjacent])
    mark(75,24,[opposite])
    mark(18,17,[hypotenuse])
  })

  #definition("Names relative to an acute angle")[
    The *hypotenuse* is opposite the right angle. The *opposite* side is the leg across from the chosen angle. The *adjacent* side is the leg touching that angle. The hypotenuse also touches it, so take care to select the leg.
  ]

  #block(breakable: false)[
    #example("2.2", title: "Changing the viewpoint", solution: [
      For $theta$, the opposite leg is BC and the adjacent leg is AB. For $phi$ they exchange roles. AC stays opposite the right angle, with length $sqrt(15^2+9^2)=sqrt(306)=3 sqrt(34)$.
    ])[In the diagram, $A B=15$, $B C=9$. Name the sides for $theta$ and then for $phi$. Find the hypotenuse.]
  ]

  #block(breakable: false)[
    #activity([2.2])[Draw a triangle PQR with a right angle at P, $P Q=5$ and $P R=12$. Find the hypotenuse. For each acute angle give the ratio of the opposite side to the hypotenuse.]
  ]

  #h2[The sine function]

  Imagine a straight gangway of fixed length. You raise one end while the other remains on the quay. What fraction of the length becomes vertical height? A horizontal gangway gives no rise. As the gangway approaches the vertical, the rise approaches the entire length.

  #definition("Sine of an acute angle")[
    For $0 degree < theta < 90 degree$, the *sine* of $theta$ is
    $ sin theta = "opposite"/"hypotenuse". $
    Similarity makes this a function. Each acute angle determines exactly one value of the ratio, however large a triangle you draw.
  ]

  #block(breakable: false)[
    #example("2.3", title: "Finding the rise", solution: [
      The 6 m length is the hypotenuse. The rise $h$ is opposite the angle, so $sin 20 degree=h/6$. Multiplying by 6 gives $h=6 sin 20 degree approx 2.05$ m. This is less than half the gangway length, as a shallow angle suggests.
    ])[A gangway 6 m long rises at $20 degree$ to the horizontal. How high is its upper end above its lower end?]
  ]

  #block(breakable: false)[
    #activity([2.3])[A straight 15 m cable makes an angle of $32 degree$ with level ground. Its lower end is 1.2 m above the ground. How high is the other end? Draw the horizontal through the lower end before calculating.]
  ]

  #h3[Keeping the hypotenuse fixed]

  Both sloping segments below have the same length. Their ends lie on a circle about the left endpoint. Follow the ends as the angle increases. The vertical leg grows while the hypotenuse stays fixed, so sine increases throughout the acute range.

  #diagram(81,58,{
    let x=9
    let y=51
    let r=50
    for i in range(90) {
      edge(x+r*calc.cos(i*1deg),y - r*calc.sin(i*1deg),x+r*calc.cos((i+1)*1deg),y - r*calc.sin((i+1)*1deg),col:rgb("#99b9ac"))
    }
    for a in (30deg,60deg) {tri(x,y,r*calc.cos(a),r*calc.sin(a))}
    mark(2,50,[O])
    mark(27,1,[B])
    mark(54,23,[A])
    mark(20,46,[$30 degree$])
    mark(25,32,[$60 degree$])
  })

  Both angles are measured from the horizontal, with OA at $30 degree$ and OB at $60 degree$. For every acute angle the opposite side is positive and shorter than the hypotenuse, so $0<sin theta<1$.

  #block(breakable: false)[
    #example("2.4", title: "Finding a length from a required rise", solution: [
      Here the unknown is in the denominator. From $sin 25 degree=4/L$ we get $L sin 25 degree=4$, hence $L=4/(sin 25 degree) approx 9.46$ m. Multiplication by the sine would give a track shorter than the rise.
    ])[A straight track rises 4 m and makes a $25 degree$ angle with the horizontal. Find the track length $L$.]
  ]

  #block(breakable: false)[
    #activity([2.4])[Two tracks rise 3 m, one at $20 degree$ and the other at $40 degree$. Predict which is longer, then calculate both lengths to the nearest centimetre.]
  ]

  #h2[The cosine function]

  A gangway also takes up horizontal space. To check whether it reaches the edge of a pontoon, you need the horizontal leg of the triangle. This is the adjacent leg when you measure the angle from the horizontal.

  #definition("Cosine of an acute angle")[
    The *cosine* of $theta$ is
    $ cos theta = "adjacent"/"hypotenuse". $
    For acute angles $0<cos theta<1$. With the hypotenuse fixed, the horizontal reach decreases as the angle above the horizontal increases.
  ]

  #block(breakable: false)[
    #example("2.5", title: "Will the gangway reach?", solution: [
      Draw the horizontal through the hinge. The adjacent length is $6 cos 20 degree approx 5.638$ m. The gangway falls short horizontally by about $5.70-5.638=0.062$ m, or 6.2 cm.
    ])[The edge of a pontoon is 5.70 m horizontally from a hinge. A gangway 6 m long slopes down at $20 degree$ from the horizontal. Is its horizontal reach sufficient?]
  ]

  #block(breakable: false)[
    #activity([2.5])[A boom rises at $35 degree$ above the horizontal. Its tip is 8 m horizontally from the pivot. Find the boom length, then the rise. Check with Pythagoras.]
  ]

  #h3[Two angles, one ratio]

  In the triangle ABC above, $theta+phi=90 degree$. The two acute angles are *complementary*. The leg opposite $theta$ is adjacent to $phi$, and the hypotenuse is common. Reading the same fraction from the two corners gives
  $ sin theta=cos(90 degree-theta), quad cos theta=sin(90 degree-theta). $

  #block(breakable: false)[
    #example("2.6", title: "An angle measured from the vertical", solution: [
      The horizontal distance is opposite the angle at the mast. It is $5 sin 28 degree approx 2.35$ m. From the lower fixing the stay makes $62 degree$ with the horizontal, giving the identical expression $5 cos 62 degree$.
    ])[A straight 5 m stay makes an angle of $28 degree$ with a vertical mast. How far horizontally from the mast is its lower fixing?]
  ]

  #block(breakable: false)[
    #activity([2.6])[In a right triangle $sin alpha=7/25$. Let $beta$ be the other acute angle. Find $cos beta$, $cos alpha$ and $sin beta$ exactly, without finding either angle.]
  ]

  #h2[The tangent function]

  We can now describe the vertical and horizontal components of a fixed length. At the harbour we have a different pair of measurements. We know the horizontal distance to the tower and want the vertical rise to the lamp. Neither is the hypotenuse.

  #definition("Tangent of an acute angle")[
    The *tangent* of $theta$ is
    $ tan theta="opposite"/"adjacent". $
    For a line rising to the right at angle $theta$ above the horizontal, this is the rise per unit of horizontal run, or the slope from Unit 1.
  ]

  #block(breakable: false)[
    #example("2.7", title: "Reading a gradient", solution: [
      The slope is $1.8/24=0.075$, so the gradient is 7.5%. The additional rise is $40 times 0.075=3$ m. The percentage describes a ratio of lengths. It does not give an angle of $7.5 degree$.
    ])[A path rises 1.8 m over a horizontal distance of 24 m. Find its gradient as a ratio and a percentage. How high would it rise over a further 40 m horizontally at this gradient?]
  ]

  #block(breakable: false)[
    #activity([2.7])[A roof rises 3 m for each 2 m of horizontal run. Find the tangent of its angle to the horizontal. Could the same number be a sine or cosine of an acute angle? What is the slope of the other side of a symmetric roof as you move right?]
  ]

  #h3[Eliminating the hypotenuse]

  Write $o$, $a$ and $h$ for the opposite side, adjacent side and hypotenuse. Dividing sine by cosine cancels the common hypotenuse,
  $ (sin theta)/(cos theta)=(o/h)/(a/h)=o/h dot h/a=o/a=tan theta. $
  This division is valid because the adjacent leg is positive. As the angle approaches a right angle, the adjacent leg of a fixed-length triangle becomes very short. Tangent can therefore grow far beyond 1.

  #block(breakable: false)[
    #example("2.8", title: "The lamp across the harbour", solution: [
      Let $y$ be the rise from eye level. Then $y/80=tan 18 degree$, so $y=80 tan 18 degree approx 25.99$ m. The height above the water is $1.6+80 tan 18 degree approx 27.6$ m. The extra 1.6 m belongs outside the triangle.
    ])[The lamp is seen at an angle of $18 degree$ above the horizontal. The tower is 80 m away horizontally. Suppose your eyes are 1.6 m above the water. How high is the lamp above the water?]
  ]

  #diagram(108,47,{
    edge(3,42,102,42,col:rgb("#5898ae"))
    edge(11,34,91,34,dash:true)
    edge(91,42,91,8,col:rust)
    edge(11,34,91,8)
    edge(11,34,11,42)
    edge(88,34,88,31)
    edge(88,31,91,31)
    mark(2,28,[eye])
    mark(92,4,[lamp])
    mark(93,19,[$y$])
    mark(46,35,[80 m])
    mark(33,29,[$18 degree$])
    mark(13,36,[1.6 m])
  })

  The vertical offset below eye level is exaggerated for clarity. The horizontal through the eye is the baseline for the measured angle. The waterline is the baseline for the requested height.

  #block(breakable: false)[
    #activity([2.8])[A second observer stands with eyes 2 m above the water. A different lamp is 22 m above the water and appears at $25 degree$ above the horizontal. Find the horizontal distance. Check the tangent value using sine and cosine.]
  ]

  #pagebreak(weak:true)
  #h2[Exact trigonometric values]

  A calculator displays a finite string of digits. A geometric construction can give the exact value behind those digits. Two triangles supply all three ratios for three particularly useful angles.

  #h3[Cutting a square in half]

  Draw a square of side 1 and join opposite corners. Each half is a right triangle with equal legs. The acute angles must be equal, so each is $45 degree$. The diagonal has length $sqrt(1^2+1^2)=sqrt(2)$.

  #diagram(54,51,{
    tri(8,42,36,36)
    edge(8,42,8,6,dash:true)
    edge(8,6,44,6,dash:true)
    mark(25,44,[1])
    mark(46,23,[1])
    mark(16,19,[$sqrt(2)$])
    mark(20,36,[$45 degree$])
    mark(35,18,[$45 degree$])
  })

  Reading from either acute corner gives
  $ sin 45 degree=cos 45 degree=1/sqrt(2)=sqrt(2)/2, quad tan 45 degree=1. $
  The second form of the fraction comes from multiplying numerator and denominator by $sqrt(2)$.

  #block(breakable: false)[
    #example("2.9", title: "A diagonal brace", solution: [
      The side is $3 cos 45 degree=(3 sqrt(2))/2$ m, approximately 2.12 m. The exact value squares to $9/2$, so two squared sides give 9 as required.
    ])[A brace 3 m long crosses a square from corner to corner. Find the side length exactly and to the nearest centimetre.]
  ]

  #block(breakable: false)[
    #activity([2.9])[A square platform has diagonal 10 m. Find its area exactly. What area would you get if you rounded the side to 7.1 m first?]
  ]

  #pagebreak(weak:true)
  #h3[Bisecting an equilateral triangle]

  Draw a segment of length 2. With the same compass opening draw arcs from both endpoints and join their intersection to the endpoints. All three sides are equal. Drop a perpendicular from the apex to the base. The two right triangles have equal hypotenuses and a shared leg, so they are congruent. The perpendicular halves both the base and the apex angle.

  #diagram(75,61,{
    let h=28*calc.sqrt(3)
    tri(8,54,28,h)
    edge(36,54 - h,64,54)
    edge(36,54,64,54)
    mark(20,55,[1])
    mark(50,55,[1])
    mark(17,27,[2])
    mark(54,27,[2])
    mark(38,32,[$sqrt(3)$])
    mark(18,48,[$60 degree$])
    mark(28,22,[$30 degree$])
  })

  The altitude is $sqrt(2^2-1^2)=sqrt(3)$. Look from the $30 degree$ corner. The opposite side is 1 and the adjacent side is $sqrt(3)$. Looking from the $60 degree$ corner exchanges them.

  #align(center,table(columns:5,align:center,inset:6pt,stroke:0.45pt+ink,
    table.header([*Degrees*],[*Radians*],[$sin theta$],[$cos theta$],[$tan theta$]),
    [$30 degree$],[$pi/6$],[$1/2$],[$sqrt(3)/2$],[$sqrt(3)/3$],
    [$45 degree$],[$pi/4$],[$sqrt(2)/2$],[$sqrt(2)/2$],[$1$],
    [$60 degree$],[$pi/3$],[$sqrt(3)/2$],[$1/2$],[$sqrt(3)$]))

  #block(breakable: false)[
    #example("2.10", title: "Checking a table entry", solution: [
      Multiply by $sqrt(3)/sqrt(3)$ to obtain $sqrt(3)/3$. Both expressions are exact. The number 0.577 is only an approximation. Multiplying the exact result by $tan 60 degree=sqrt(3)$ gives 1.
    ])[Why does the table give $sqrt(3)/3$ for $tan 30 degree$ when the drawing gives $1/sqrt(3)$?]
  ]

  #block(breakable: false)[
    #activity([2.10])[A wire 16 m long makes an angle of $pi/3$ rad with horizontal ground. Find its vertical and horizontal components exactly. Check their squares add to the square of the wire length.]
  ]

  #pagebreak(weak:true)
  #h2[Solving right-angled triangles]

  To *solve* a triangle is to find all the missing sides and angles. Start with a sketch, even if the sketch is rough. Mark the right angle, choose your reference angle and label the sides relative to it. Circle the quantities you know and underline the one you want.

  #align(center,table(columns:2,stroke:0.45pt+ink,inset:5pt,
    [*Which sides are involved?*],[*Useful ratio*],
    [Opposite and hypotenuse],[$sin theta=o/h$],
    [Adjacent and hypotenuse],[$cos theta=a/h$],
    [Opposite and adjacent],[$tan theta=o/a$]))

  If you know two sides and want only the third, Pythagoras is often the shortest route. If you have only angles, every enlargement fits the data. You need at least one length to establish the scale.

  #block(breakable: false)[
    #example("2.11", title: "One leg and an angle", solution: [
      The angle at C is $90 degree-37 degree=53 degree$. From A, AB is adjacent and BC is opposite. Thus $B C=12 tan 37 degree approx 9.04$ cm. For the hypotenuse, $cos 37 degree=12/(A C)$, so $A C=12/(cos 37 degree) approx 15.03$ cm. The hypotenuse is the longest side.
    ])[A triangle has a right angle at B, $A B=12$ cm and angle A equal to $37 degree$. Find the remaining angle and sides.]
  ]

  #block(breakable: false)[
    #activity([2.11])[A right triangle has an acute angle of $35 degree$ and the side opposite it measures 7 cm. Solve the triangle. Explain why multiplying 7 by the sine would give an impossible hypotenuse.]
  ]

  #pagebreak(weak:true)
  #h3[Recovering an angle from a ratio]

  Suppose that the rise of a path is 3 m and its run is 8 m. The ratio $3/8$ is a slope. What angle has that tangent? This is an inverse-function question of the kind you met in Unit 1.

  On the acute interval, sine and tangent increase as the angle grows, while cosine decreases. Each possible ratio for a given function therefore corresponds to just one acute angle.

  #definition("Inverse trigonometric functions for right triangles")[
    For a right triangle with positive lengths,
    $ theta=arcsin(o/h), quad theta=arccos(a/h), quad theta=arctan(o/a). $
    The inputs for arcsine and arccosine lie strictly between 0 and 1 here. The input for arctangent can be any positive number.
  ]

  Calculator keys often read $sin^(-1)$, $cos^(-1)$ and $tan^(-1)$. In this context the superscript denotes an inverse function. For example, $sin^(-1)(1/2)$ asks for an angle. The reciprocal $1/(sin 30 degree)$ is the number 2.

  #block(breakable: false)[
    #example("2.12", title: "Reading the angle of a path", solution: [
      In DEG mode, $arctan(3/8) approx 20.56 degree$. In RAD mode the same operation gives approximately 0.359 rad. Multiplying the radian result by $180/pi$ recovers the degree measure to rounding accuracy.
    ])[Find the angle above the horizontal of the path with rise 3 m and run 8 m. Interpret the result in both calculator modes.]
  ]

  #block(breakable: false)[
    #activity([2.12])[A right triangle has legs 9 cm and 12 cm. Find the angle opposite the 9 cm side in three different ways, then find the second acute angle. Give answers to one decimal place.]
  ]

  #pagebreak(weak:true)
  #h3[Looking up and looking down]

  An *angle of elevation* is measured upwards from the observer's horizontal. An *angle of depression* is measured downwards from it. Draw the horizontal through each observer. On the scale of the harbour we treat these lines as parallel. The line of sight cuts them, so the alternate interior angles are equal.

  #diagram(106,54,{
    edge(7,45,94,45)
    edge(7,9,94,9,dash:true)
    edge(7,45,94,9,col:rust)
    edge(94,9,94,45)
    square(94,45)
    mark(4,47,[boat])
    mark(82,2,[lookout])
    mark(25,39,[$alpha$])
    mark(70,11,[$alpha$])
    mark(96,24,[$h$])
    mark(45,47,[$d$])
  })

  #block(breakable: false)[
    #example("2.13", title: "From the lookout to a boat", solution: [
      At the boat, the angle of elevation is also $22 degree$. Then $tan 22 degree=24/d$, giving $d=24/(tan 22 degree) approx 59.4$ m. The angle between the line of sight and the vertical at the lookout is $68 degree$, so using $22 degree$ there would swap the legs.
    ])[A lookout is 24 m above water. The angle of depression to the waterline of a boat is $22 degree$. How far is the boat horizontally from the point directly below the lookout?]
  ]

  #block(breakable: false)[
    #activity([2.13])[The boat moves directly towards the lookout until the angle of depression is $35 degree$. How far has the boat travelled? Work with the original expressions before rounding.]
  ]

  #pagebreak(weak:true)
  #h3[Two observations and an inaccessible base]

  What if the chart gives no distance to the tower? You can measure a baseline on the quay and sight the lamp twice. Choose two points in line with the tower, with both observations made at the same eye level. Label the unknown horizontal distance from the nearer point $x$ and the rise above eye level $y$.

  #diagram(110,57,{
    tri(50,46,40,40)
    edge(10,46,50,46)
    edge(10,46,90,6,col:rust)
    mark(8,48,[A])
    mark(49,48,[B])
    mark(90,48,[C])
    mark(91,2,[L])
    mark(28,48,[20 m])
    mark(69,48,[$x$])
    mark(92,24,[$y$])
    mark(25,40,[$alpha$])
    mark(60,39,[$45 degree$])
  })

  #block(breakable: false)[
    #example("2.14", title: "Using the same height twice", solution: [
      From B, $y/x=tan 45 degree=1$, so $y=x$. From A, $y/(x+20)=1/2$, giving $2y=x+20$. Substituting $y=x$ gives $2x=x+20$. Thus $x=20$ m and $y=20$ m. Check that the farther observation gives $20/40=1/2$.
    ])[From A the sight line has $tan alpha=1/2$. After walking 20 m towards the tower to B, the angle is $45 degree$. Find $x$ and $y$.]
  ]

  #block(breakable: false)[
    #activity([2.14])[Keep the same alignment and a baseline of 20 m. This time the tangent at A is $1/3$ and the tangent at B is $1/2$. Find the distance from B to the tower and the height of the lamp above water if both observers' eyes are 1.6 m above water.]
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 2]

  Similar right triangles have the same ratios of corresponding lengths. Fixing an acute angle therefore fixes three ratios. The hypotenuse is always opposite the right angle. The names of the legs depend on the chosen acute angle.

  #align(center,table(columns:3,stroke:0.45pt+ink,inset:6pt,
    [*Ratio*],[*From the sides*],[*Recover the angle*],
    [$sin theta$],[$"opposite"/"hypotenuse"$],[$arcsin(o/h)$],
    [$cos theta$],[$"adjacent"/"hypotenuse"$],[$arccos(a/h)$],
    [$tan theta$],[$"opposite"/"adjacent"$],[$arctan(o/a)$]))

  Exchanging the acute angles exchanges sine and cosine. Dividing sine by cosine gives tangent. To reconstruct the exact values, draw half a square with sides 1 or half an equilateral triangle with sides 2.

  Measure elevation and depression from the horizontal. Check the calculator mode, keep unrounded values during the calculation and compare your result with the drawing. The hypotenuse must exceed either leg and the two acute angles must add to $90 degree$.

  #h2(numbered:false)[Exercises for Section 2]

  Sketch each situation. Give exact answers when possible. Otherwise give lengths to two decimal places and angles to one decimal place.

  #block(breakable: false)[
    #prompt([2.1])[Triangle ABC has a right angle at C, $A C=8$ cm and $B C=15$ cm. Find all three ratios for A and for B. Which ratio for A equals the cosine of B?]
  ]

  #block(breakable: false)[
    #prompt([2.2])[A second right triangle has the same acute angle as A in Exercise 2.1 and hypotenuse 51 cm. Find its legs. A student doubles the shorter leg alone. Does the angle stay the same?]
  ]

  #block(breakable: false)[
    #prompt([2.3])[Given $cos theta=5/13$ for an acute angle, find $sin theta$ and $tan theta$. Check the quotient of sine and cosine.]
  ]

  #block(breakable: false)[
    #prompt([2.4])[A cable makes a $30 degree$ angle with a vertical pole. Its ground fixing is 6 m horizontally from the pole. Find the cable length and the attachment height exactly on level ground.]
  ]

  #block(breakable: false)[
    #prompt([2.5])[An equilateral triangle has perimeter 36 cm. Derive its altitude and area exactly. Explain which trigonometric ratio gives the altitude from one side.]
  ]

  #pagebreak(weak:true)
  #block(breakable: false)[
    #prompt([2.6])[A path marked 12% rises steadily over a horizontal distance of 250 m. Find its rise, length and angle of elevation. Explain why the angle is smaller than $12 degree$.]
  ]

  #block(breakable: false)[
    #prompt([2.7])[A 9 m beam has horizontal projection 7 m. Find its angle above the horizontal and the height of its raised end relative to the lower end. If the calculator displays 0.680, what does this represent?]
  ]

  #block(breakable: false)[
    #prompt([2.8])[A right triangle has a hypotenuse of 14 cm and one acute angle of $pi/6$ rad. Solve it exactly. How would you enter the angle on a calculator in DEG mode?]
  ]

  #h3(numbered:false)[Surveying the harbour]

  A camera 18 m above water observes two buoys on the same straight line from the foot of the tower, both on the same side. The angles of depression to their waterlines are $30 degree$ and $60 degree$.

  #block(breakable: false)[
    #prompt([2.9])[Which buoy is nearer? Find the horizontal distance between the buoys exactly. Draw both sight lines and show where the angles of elevation occur.]
  ]

  #block(breakable: false)[
    #prompt([2.10])[At a different tower the camera height is unknown. A surveyor measures the separation of two new buoys on the same ray as 40 m. The angles of depression are $45 degree$ and $30 degree$. Find the camera height exactly and check the answer using the two horizontal distances.]
  ]

]
