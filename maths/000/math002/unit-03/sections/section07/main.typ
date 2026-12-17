#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink = rgb("#18654e")
#let rust = rgb("#be562c")
#let pale = rgb("#e3f3eb")
#let seg(a,b,hidden:false,c:ink) = place(top+left,line(start:a,end:b,stroke:if hidden { (paint:c,thickness:0.85pt,dash:"dashed") } else {1.15pt+c}))
#let tag(x,y,t) = place(top+left,dx:x,dy:y,text(size:10pt,t))

#let edge(x,y,u,v,col:ink,dash:false) = seg((x*1mm,y*1mm),(u*1mm,v*1mm),c:col,hidden:dash)
#let mark(x,y,t) = tag(x*1mm,y*1mm,t)
#import "../section04/graphs.typ" as curves
#let diagram(w,h,body)=align(center,block(breakable:false,width:w*1mm,height:h*1mm,body))
#let altitude(outside:false)=diagram(112,57,{
  let a=if outside {34} else {9}
  let d=if outside {10} else {44}
  edge(a,47,102,47)
  edge(a,47,d,7)
  edge(d,7,102,47)
  if outside {edge(d,47,a,47,dash:true)}
  edge(d,7,d,47,col:rust,dash:true)
  edge(d,44,d+3,44)
  edge(d+3,44,d+3,47)
  mark(a - 2,49,[A])
  mark(102,49,[B])
  mark(d - 1,1,[C])
  mark(d - 1,49,[H])
  mark(d+2,29,[$h$])
  mark((d+a)/2 - 6,22,[$b$])
  mark((d+102)/2+2,21,[$a$])
  mark((a+102)/2,49,[$c$])
})

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[#show regex("General Triangles and Applications"): it => context text(size:calc.min(19pt,text.size),it)
    General Triangles and Applications]

  Two surveyors stand 80 m apart on a straight quay. Each measures the angle between the line to the other surveyor and the line to a buoy. The angles are $40 degree$ and $65 degree$. How far is the buoy from each observer? Neither line of sight is perpendicular to the quay.

  #h2[Beyond right-angled triangles]

  Label the observers A and B and the buoy C. We draw the situation in plan view. The letters A, B and C also denote the interior angles at those vertices. Use the corresponding lower-case letter for the side *opposite* each angle. Thus $a=B C$, $b=C A$ and $c=A B$.

  #altitude()

  The sketch shows the construction rather than the measured angles. Drop a perpendicular from C to the line AB. Its foot H creates two right triangles with a common height $h$. Cover one half of the sketch at a time. From A the hypotenuse is $b$. From B it is $a$.

  #block(breakable: false)[
    #example("7.1", title: "A height and two horizontal distances", solution: [
      The baseline is $c=9+5=14$ m. Pythagoras gives $b=sqrt(9^2+12^2)=15$ m and $a=sqrt(5^2+12^2)=13$ m. The longest side is opposite B, even though the baseline might look longest in the sketch.
    ])[Suppose $A H=9$ m, $H B=5$ m and $C H=12$ m, with H between A and B. Find all three sides of ABC.]
  ]

  #block(breakable: false)[
    #activity([7.1])[In a different triangle $c=21$ cm, $b=13$ cm and $h=12$ cm. H lies between A and B. Find AH, HB and $a$. How would HB change if H lay beyond A instead?]
  ]

  #h3[What do the measurements determine?]

  Try drawing a triangle with angles $40 degree$, $65 degree$ and $75 degree$. Now redraw it with twice the baseline. Both drawings satisfy all three angle measurements. The angles fix the shape by similarity, but no length fixes the scale.

  Recall the congruence tests from Unit 2. For consistent measurements, two angles and one side fix the triangle up to congruence. So do two sides with their included angle, or three sides satisfying the strict triangle inequalities. A mirror image counts as the same shape and size.

  #block(breakable: false)[
    #example("7.2", title: "Is there enough information?", solution: [
      Sides AC and AB meet at A. The first plan gives their included angle, so it fixes the triangle. In the second, the given angle is opposite the known side $b$. The side–angle–side test does not apply. We must investigate whether the measurements even fit together.
    ])[A plan lists $b=7$ cm, $c=10$ cm and $A=50 degree$. A second plan lists the same sides but gives $B=50 degree$. Which plan immediately satisfies the side–angle–side test?]
  ]

  #block(breakable: false)[
    #activity([7.2])[Decide whether each data set gives one triangle, no triangle or infinitely many non-congruent triangles. Use sides 4, 6 and 10 in the first case, angles $35 degree$ and $65 degree$ with their included side 8 in the second, and angles $35 degree$, $65 degree$, $80 degree$ alone in the third.]
  ]

  #pagebreak(weak:true)
  #h2[The sine rule]

  Return to the perpendicular CH. The same height can be calculated from either observer,
  $ sin A=h/b, quad sin B=h/a, quad "so" quad b sin A=a sin B. $
  Every interior angle of a non-degenerate triangle is strictly between $0 degree$ and $180 degree$. Its sine is positive, so dividing by $sin A sin B$ is legitimate. Drawing a second altitude gives the corresponding relation involving C.

  #definition("The sine rule")[
    In any triangle with sides labelled opposite their angles,
    $ a/(sin A)=b/(sin B)=c/(sin C). $
    Look for a known side and its opposite angle. Their ratio supplies the scale for the other two pairs.
  ]

  What if A is obtuse? Extend the baseline past A to reach H. The acute angle at A in triangle AHC is $180 degree-A$. Section 5 gives $sin(180 degree-A)=sin A$, so the height calculation still works. For $A=90 degree$, H coincides with A and $h=b$.

  #altitude(outside:true)

  #pagebreak(weak:true)
  #h3[Measuring from a baseline]

  On the quay, measure the distance AB and the two interior angles. The sum of those angles must be less than $180 degree$. Once the remaining angle is known, pair it with AB. Keep the original angle values in the calculation until the final step.

  #block(breakable: false)[
    #example("7.3", title: "Locating the buoy", solution: [
      The third angle is $C=180 degree-40 degree-65 degree=75 degree$. Use the known pair $c,C$,
      $ a=(80 sin 40 degree)/(sin 75 degree) approx 53.24, quad b=(80 sin 65 degree)/(sin 75 degree) approx 75.06. $
      The buoy is about 75.06 m from A and 53.24 m from B. Matching each distance to its observer is the last step.
    ])[Use the opening measurements $c=80$ m, $A=40 degree$ and $B=65 degree$ to find both sight distances.]
  ]

  #block(breakable: false)[
    #activity([7.3])[A second baseline is 60 m long with angles $45 degree$ at A and $75 degree$ at B. Find C and the distance from B to the target exactly. Which observer is nearer?]
  ]

  #panel([An independent check])[
    In the opening survey, the horizontal projections of the two sight lines should add to the baseline. Using the unrounded lengths gives $b cos 40 degree+a cos 65 degree=80$ m. The perpendicular distance to the quay can likewise be found from either side, $b sin 40 degree=a sin 65 degree approx 48.25$ m.
  ]

  #pagebreak(weak:true)
  #h3[When a sine gives two possible angles]

  Suppose we know $A$, $a$ and $b$. Rearranging gives $sin B=(b sin A)/a$. If the result lies strictly between 0 and 1, Section 6 gives two candidates between $0 degree$ and $180 degree$. For each candidate check that $A+B<180 degree$.

  Construct the triangle yourself. Draw the ray AB. Fix C at distance $b$ from A along a ray making angle A with AB. B must lie both on the first ray and on the circle of radius $a$ centred at C. The diagram uses $A=30 degree$, $b=10$ and $a=6$.

  #diagram(120,81,{
    let u=8+30*calc.sqrt(3)
    let d=6*calc.sqrt(11)
    place(top+left,dx:(u - 36)*1mm,dy:3mm,circle(radius:36mm,stroke:0.8pt+rgb("#92aaa2")))
    edge(8,69,114,69)
    edge(8,69,u,39)
    edge(u,39,u,69,dash:true)
    for x in (u - d,u+d) {edge(u,39,x,69,col:rust)}
    mark(3,69,[A])
    mark(u - 1,33,[C])
    mark(u - d - 2,71,[$B_1$])
    mark(u+d - 2,71,[$B_2$])
    mark(u - 1,71,[H])
    mark(20,63,[$30 degree$])
    mark(28,51,[10])
    mark(u+2,56,[5])
    mark(u+13,51,[6])
  })

  #block(breakable: false)[
    #example("7.4", title: "Two triangles from three measurements", solution: [
      We have $sin B=(10 sin 30 degree)/6=5/6$. The candidates are $56.44 degree$ and $123.56 degree$ approximately. Both leave a positive third angle. The foot H gives $A H=5 sqrt(3)$ and $H B=sqrt(6^2-5^2)=sqrt(11)$. Thus $A B_1 approx 5.34$ with the obtuse B, and $A B_2 approx 11.98$ with the acute B.
    ])[Find both possible angles B and the corresponding lengths AB in the construction.]
  ]

  #block(breakable: false)[
    #activity([7.4])[Keep $A=30 degree$ and $b=10$. How many triangles result when $a$ is 4, 5, 8 or 12? Explain by moving the compass point along the ray or comparing the radius with the height.]
  ]

  #pagebreak(weak:true)
  #h3[Deciding whether a triangle exists]

  For acute A the foot H lies on the forward ray. The critical distances from C are the height $h=b sin A$ and the distance $b$ back to the starting point A. As the circle grows, count only intersections strictly ahead of A.

  #align(center,table(columns:3,inset:5pt,stroke:0.45pt+ink,
    table.header([*Given angle*],[*Condition*],[*Triangles*]),
    [Acute],[$a<h$],[0],
    [Acute],[$a=h$],[1],
    [Acute],[$h<a<b$],[2],
    [Acute],[$a>=b$],[1],
    [Right or obtuse],[$a<=b$],[0],
    [Right or obtuse],[$a>b$],[1]))

  If $a=b$ with acute A, one intersection is A itself. A zero-length baseline is inadmissible. For right or obtuse A the distance from C increases as you move along the ray away from A. It starts at $b$, explaining the final two rows.

  #block(breakable: false)[
    #example("7.5", title: "Returning to the doubtful plan", solution: [
      The opposite side is now $b$. The required height is $10 sin 50 degree approx 7.66$, which exceeds 7. Equivalently $sin C=(10 sin 50 degree)/7 approx 1.094$. There is no real angle C with this sine.
    ])[The second plan in Example 7.2 gave $b=7$, $c=10$ and $B=50 degree$. Can it be built?]
  ]

  #block(breakable: false)[
    #activity([7.5])[With $A=120 degree$ and $b=8$, test $a=7$, $a=8$ and $a=10$. For the possible case explain why only the principal arcsine candidate for B can work.]
  ]

  #pagebreak(weak:true)
  #h2[The cosine rule]

  Suppose we know two sides and the angle between them. No complete opposite pair is available for the sine rule. Instead put A at the origin, B at $(c,0)$ and C at $(b cos A,b sin A)$. These coordinates work even when C is to the left of A.

  Apply the distance formula from B to C and use the circle identity,
  $ a^2 &=(b cos A-c)^2+(b sin A)^2 \
        &=b^2(cos^2 A+sin^2 A)+c^2-2b c cos A \
        &=b^2+c^2-2b c cos A. $

  #definition("The cosine rule")[
    The square of the side opposite the included angle A is
    $ a^2=b^2+c^2-2b c cos A. $
    Relabel the vertices as needed. At a right angle the cosine term vanishes, giving Pythagoras. An obtuse angle has negative cosine, so its opposite side is longer than the corresponding right-triangle hypotenuse.
  ]

  #block(breakable: false)[
    #example("7.6", title: "Two ropes from the same ring", solution: [
      Use the included angle. The squared distance is $5^2+8^2-2 times 5 times 8 cos 120 degree=89+40=129$. The distance is $sqrt(129) approx 11.36$ m, less than the sum 13 m but greater than $sqrt(89)$ m.
    ])[Ropes of lengths 5 m and 8 m stretch straight from a ring to two anchors. The angle between them is $120 degree$. Find the distance between the anchors.]
  ]

  #block(breakable: false)[
    #activity([7.6])[Keep the two lengths but change the angle to $60 degree$. Calculate the distance. Predict what happens as the angle approaches $180 degree$.]
  ]

  #pagebreak(weak:true)
  #h3[Recovering an angle from three lengths]

  Check the triangle inequality first. For positive lengths it suffices to check that the longest is less than the sum of the others. Then rearrange the cosine rule,
  $ cos A=(b^2+c^2-a^2)/(2b c). $
  Arccosine selects the unique angle between $0 degree$ and $180 degree$ with this cosine. Finding the largest angle first makes it easy to recognise an obtuse triangle.

  #block(breakable: false)[
    #example("7.7", title: "Checking a triangular frame", solution: [
      Since $7+8>13$, the triangle exists. The largest angle is opposite 13. Its cosine is $(49+64-169)/(2 times 7 times 8)=-1/2$, so the angle is $120 degree$. The frame is obtuse.
    ])[A frame has sides 7, 8 and 13 cm. Find its largest angle and classify the triangle.]
  ]

  #block(breakable: false)[
    #activity([7.7])[A drawing lists sides 5, 7 and 8 cm. Find the angle opposite 7. What would go wrong with lengths 5, 7 and 13 cm?]
  ]

  #panel([Choosing a rule])[
    Look for an opposite pair before reaching for the sine rule. With two sides and their included angle, or three known sides, start with the cosine rule. If the three sides are known, using the cosine rule again for a second angle avoids the ambiguity of inverse sine.
  ]

  #pagebreak(weak:true)
  #h2[Area of arbitrary triangles]

  A sailmaker has measured two edges of a triangular sail and the angle between them. The perpendicular height is awkward to measure because it falls outside the cloth. Can the sailmaker estimate the cloth area directly?

  Take AB as the base. From the first construction its length is $c$ and the perpendicular height is $b sin A$. Substituting in the familiar formula from Unit 2 gives the area $K$.

  #definition("Area from two sides and their included angle")[
    $ K=1/2 b c sin A=1/2 c a sin B=1/2 a b sin C. $
    Choose the angle where the two measured sides meet. The altitude depends on the chosen base but the area stays the same.
  ]

  A right angle makes the sine equal to 1. For an obtuse angle use the identity $sin(180 degree-A)=sin A$ as before. Two supplementary angles give the same area for fixed sides, although they generally give different third sides.

  #block(breakable: false)[
    #example("7.8", title: "Two designs for a sail", solution: [
      In both cases $K=4 times 7 times (1/2)/2=7$ square metres. By the cosine rule the squared third sides are $65-28 sqrt(3)$ and $65+28 sqrt(3)$ in square metres. The different lengths rule out congruence.
    ])[Two edges are 4 m and 7 m long. Compare the areas when their included angle is $30 degree$ and when it is $150 degree$. Are the sails congruent?]
  ]

  #block(breakable: false)[
    #activity([7.8])[A triangular panel has two fixed sides 6 cm and 10 cm. Find its area for an included angle of $60 degree$. What is the greatest possible area? Could it have area 31 square centimetres?]
  ]

  #pagebreak(weak:true)
  #h3[Heron's formula]

  If you know all three sides, you could calculate an angle first. Heron's formula lets you skip that step. Let $s=(a+b+c)/2$ be the *semiperimeter*, half the distance around the triangle.

  #definition("Area from three sides")[
    For a non-degenerate triangle,
    $ K=sqrt(s(s-a)(s-b)(s-c)). $
    Check the triangle inequalities before using this expression.
  ]

  To see the link with trigonometry, square $K=1/2 b c sin A$ and replace $sin^2 A$ by $1-cos^2 A$. The cosine rule gives $2 b c cos A=b^2+c^2-a^2$. Substitution produces a difference of two squares,
  $ 16K^2 &=(2 b c)^2-(b^2+c^2-a^2)^2 \
    &=(a^2-(b-c)^2)((b+c)^2-a^2) \
    &=(a-b+c)(a+b-c)(b+c-a)(a+b+c). $
  The four factors on the last line are $2(s-b)$, $2(s-c)$, $2(s-a)$ and $2s$. Cancelling 16 and taking the positive square root gives Heron's formula.

  #block(breakable: false)[
    #example("7.9", title: "Checking the first construction", solution: [
      The semiperimeter is 21 m. Thus $K=sqrt(21 times 8 times 7 times 6)=sqrt(7056)=84$ square metres. Using the baseline and altitude gives $14 times 12/2=84$ square metres independently.
    ])[Find the area of the triangle with sides 13, 14 and 15 m from Example 7.1. Check it using the original height.]
  ]

  #block(breakable: false)[
    #activity([7.9])[A triangle has sides 5, 5 and 6 cm. Use Heron's formula to find its area. Deduce the altitude to the 6 cm side and check it using symmetry.]
  ]

  #pagebreak(weak:true)
  #h2[Directions and vector components]

  A boat leaves the quay on a bearing of $060 degree$. If you measure $60 degree$ in the usual mathematical direction from the positive horizontal axis, you will draw the wrong course. First establish the reference direction and the sense of rotation.

  #definition("Bearing")[
    A bearing is measured clockwise from north. We use three digits for whole degrees and choose a value from $000 degree$ up to but excluding $360 degree$. East is $090 degree$, south is $180 degree$ and west is $270 degree$.
  ]

  #diagram(97,65,{
    edge(10,35,88,35)
    edge(40,60,40,5)
    edge(40,35,40+23*calc.sqrt(3),12,col:rust)
    for i in range(30,90) {
      edge(40+13*calc.cos(i*1deg),35 - 13*calc.sin(i*1deg),40+13*calc.cos((i+1)*1deg),35 - 13*calc.sin((i+1)*1deg))
    }
    mark(38,0,[N])
    mark(38,61,[S])
    mark(3,33,[W])
    mark(90,33,[E])
    mark(46,16,[$60 degree$])
    mark(61,29,[$30 degree$])
    mark(81,8,[P])
    mark(35,36,[O])
  })

  With east as positive $x$ and north as positive $y$, the mathematical angle $theta$ and the bearing $beta$ satisfy $theta=90 degree-beta$ up to whole turns. A bearing describes a direction. A displacement also needs a magnitude.

  #block(breakable: false)[
    #example("7.10", title: "Reversing a route", solution: [
      The mathematical angle is $90 degree-135 degree=-45 degree$, equivalent to $315 degree$. The course points south-east. Reverse it by adding $180 degree$ to the original bearing, giving $315 degree$, north-west.
    ])[Find the mathematical angle for bearing $135 degree$ and the bearing of the reverse course.]
  ]

  #block(breakable: false)[
    #activity([7.10])[A displacement makes a mathematical angle of $150 degree$. Find its bearing and the reverse bearing. Which components are negative on the outward route?]
  ]

  #pagebreak(weak:true)
  #h3[Resolving a displacement]

  Let $d$ be the length of a displacement. The unit circle gives its east and north components as $d cos theta$ and $d sin theta$. Use the complementary-angle identities to express both in terms of the bearing,
  $ E=d sin beta, quad N=d cos beta. $
  A useful test is to put $beta=0 degree$. A due north journey should yield $(0,d)$.

  #block(breakable: false)[
    #example("7.11", title: "A crossing in two stages", solution: [
      The first displacement in kilometres is $(6 sin 60 degree,6 cos 60 degree)=(3 sqrt(3),3)$. The second is $(0,-4)$. Adding gives $(3 sqrt(3),-1)$. The boat is about 5.20 km east and 1 km south of its starting point.
    ])[A boat travels 6 km on bearing $060 degree$ and then 4 km due south. Where does it finish relative to its starting point?]
  ]

  #diagram(100,61,{
    let x=12+27*calc.sqrt(3)
    edge(12,36,x,9)
    edge(x,9,x,45)
    edge(12,36,x,45,col:rust)
    edge(12,36,x,36,dash:true)
    edge(12,36,12,6,dash:true)
    mark(10,1,[N])
    mark(6,36,[O])
    mark(x+2,6,[A])
    mark(x+2,44,[B])
    mark(28,16,[6 km])
    mark(x+3,23,[4 km])
    mark(24,44,[resultant])
  })

  #block(breakable: false)[
    #activity([7.11])[A walker goes 8 km on bearing $030 degree$, then 8 km on bearing $150 degree$. Find the resultant displacement and explain why its magnitude is smaller than the distance walked.]
  ]

  #pagebreak(weak:true)
  #h3[Recovering magnitude and direction]

  Given signed components $(E,N)$ the magnitude is $sqrt(E^2+N^2)$. To recover a bearing, sketch the quadrant first. When both components are non-zero, the acute angle from the north–south axis is $arctan(abs(E)/abs(N))$. Use the sketch to decide how to measure clockwise from north. On an axis read the direction directly. A zero vector has no direction.

  #block(breakable: false)[
    #example("7.12", title: "Where should the lookout point?", solution: [
      The magnitude is $sqrt(27+1)=2 sqrt(7) approx 5.29$ km. The destination lies south of east. The angle east of south is $arctan(3 sqrt(3)/1) approx 79.1 degree$. The bearing is therefore $180 degree-79.1 degree=100.9 degree$, approximately $101 degree$.
    ])[Find the distance and bearing of the boat in Example 7.11 from O.]
  ]

  #block(breakable: false)[
    #activity([7.12])[A boat finishes 3 km west and 4 km north of the starting point. Find the magnitude and bearing of its displacement and the bearing back. Why would an unadjusted inverse tangent be misleading?]
  ]

  #h3[Combining forces]

  The same component method applies to forces acting at a single point. Choose axes and use one consistent unit. The magnitude of a force is measured in newtons (N). Here angles are measured anticlockwise from the positive horizontal axis.

  #block(breakable: false)[
    #example("7.13", title: "Two ropes pulling a ring", solution: [
      The vertical components are $25$ N and $-25$ N. Each horizontal component is $25 sqrt(3)$ N, giving a total of $50 sqrt(3) approx 86.6$ N to the right.
    ])[Two ropes each exert a force of 50 N at angles $30 degree$ and $-30 degree$. Find the resultant.]
  ]

  #block(breakable: false)[
    #activity([7.13])[A ring is pulled by 12 N to the left and 5 N upwards. Find a third force that makes the total zero. Give its magnitude and direction.]
  ]

  #pagebreak(weak:true)
  #h2[Circular motion and periodic modelling]

  Return to the rotating harbour light. The spot moves round a circle of radius 30 m in 12 seconds. Its speed along the wall, its displacement from the starting point and the northward reading of a recorder describe three different aspects of the same motion.

  #h3[Angular and linear motion]

  Measure the angle from the eastward ray, with anticlockwise positive. Use radians in formulas that convert angle to distance. Keep track of whole turns when measuring how far the spot has travelled.

  #definition("Uniform circular motion")[
    Let $theta_0$ be the initial angle and $omega$ the constant signed angular velocity in radians per unit time. Then
    $ theta(t)=theta_0+omega t. $
    The angular speed is $abs(omega)$. At radius $r$ the speed along the circle is $v=r abs(omega)$. In a positive time interval $Delta t$ the distance along the circle is $r abs(omega) Delta t$.
  ]

  The speed formula follows from Section 1. Over the interval the angle changes by $omega Delta t$. Multiply its magnitude by the radius to get arc length and divide by elapsed time to get speed.

  #block(breakable: false)[
    #example("7.14", title: "Arc or chord?", solution: [
      The angular speed is $2 pi/12=pi/6$ radians per second. In 4 seconds the turn is $2 pi/3$, or $120 degree$. The arc length is $30 times 2 pi/3=20 pi approx 62.83$ m. The displacement joins the two endpoints directly. The cosine rule gives
      $ d^2=30^2+30^2-2 times 30^2 cos 120 degree=2700. $
      Thus $d=30 sqrt(3) approx 51.96$ m. The straight chord is shorter than the arc.
    ])[How far does the harbour spot travel in 4 seconds? What is the magnitude of its displacement?]
  ]

  #block(breakable: false)[
    #activity([7.14])[A marker 2 m from a pivot turns clockwise once every 8 seconds. Starting at angle 0, find the signed angular velocity, speed and angle after 10 seconds. Find both the distance travelled and the magnitude of the displacement.]
  ]

  #pagebreak(weak:true)
  #h3[Coordinates of a rotating point]

  First place the centre at the origin. A radius $r$ scales the unit-circle coordinates by $r$. Then translate the centre to $(p,q)$. The two operations give
  $ x(t)&=p+r cos(theta_0+omega t), \
    y(t)&=q+r sin(theta_0+omega t). $
  An immediate check is $(x(t)-p)^2+(y(t)-q)^2=r^2$. It holds at every instant by the sine–cosine identity.

  #block(breakable: false)[
    #example("7.15", title: "A reflector on a wheel", solution: [
      The initial angle is $pi/2$ and the angular velocity is $-pi/4$. At $t=3$ the angle is $pi/2-3 pi/4=-pi/4$. The position is $(3+sqrt(2),4-sqrt(2))$ m. The reflector lies below and to the right of the centre, as a clockwise turn of three eighths of a revolution requires.
    ])[A wheel has centre $(3,4)$ m and radius 2 m. A reflector begins at the top and turns clockwise once every 8 seconds. Find its position after 3 seconds.]
  ]

  #diagram(91,64,{
    place(top+left,dx:22mm,dy:8mm,circle(radius:24mm,stroke:1pt+ink))
    let s=12*calc.sqrt(2)
    edge(15,32,77,32,dash:true)
    edge(46,32,46,8)
    edge(46,32,46+s,32+s,col:rust)
    edge(46+s,32,46+s,32+s,dash:true,col:rust)
    for i in range(-45,90) {
      edge(46+12*calc.cos(i*1deg),32 - 12*calc.sin(i*1deg),46+12*calc.cos((i+1)*1deg),32 - 12*calc.sin((i+1)*1deg),col:rust)
    }
    mark(37,2,[$t=0$])
    mark(65,50,[$t=3$])
    mark(30,34,[$(3,4)$])
    mark(53,13,[$135 degree$])
  })

  #block(breakable: false)[
    #activity([7.15])[For the same reflector, find the coordinates at $t=0,2,4,6,8$ seconds. Which observation would distinguish clockwise from anticlockwise rotation if you knew only the starting position and the period?]
  ]

  #pagebreak(weak:true)
  #h3[From rotation to oscillation]

  A sensor that records only the height of the reflector sees a repeating rise and fall. The height formula simplifies using $sin(pi/2-u)=cos u$,
  $ y(t)=4+2 cos(pi t/4). $

  #curves.plot(0,16,1,7,((0,[0]),(2,[2]),(4,[4]),(6,[6]),(8,[8]),(10,[10]),(12,[12]),(14,[14]),(16,[16])),(2,4,6),((0,16,t=>4+2*curves.cs(curves.halfturn*t/4),ink),),guide:4,axis:[$t$])

  The midline is the centre height, the amplitude is the radius and the period is the time for one turn. The frequency is $1/8$ Hz. The phase tells us where the motion is in its cycle. A different starting position shifts the trace in time.

  #block(breakable: false)[
    #example("7.16", title: "Reading a delayed signal", solution: [
      Delay the graph by 2 seconds to obtain $4+2 cos(pi (t-2)/4)=4+2 sin(pi t/4)$. With $u=pi t/4$ we need $cos u=sin u$. The first positive solution is $u=pi/4$, giving $t=1$ s. Both heights are then $4+sqrt(2)$ m.
    ])[A second reflector follows the first on the same wheel, reaching the top 2 seconds later. Find a formula for its height and the first time after $t=0$ when both heights agree.]
  ]

  #block(breakable: false)[
    #activity([7.16])[When do the two reflectors next have the same height? Does that mean they coincide? Explain using their positions or their angular separation.]
  ]

  The model assumes a rigid wheel and constant angular speed. If the motor slows down, the height still comes from a circular coordinate, but the phase no longer grows or decreases at a constant rate. Explaining how forces change the motion belongs to a later course.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 7]

  Draw the triangle and label each side opposite its angle. The measurements determine which relationship is useful. For a non-degenerate triangle with positive sides and $A+B+C=180 degree$, use the following guide.

  #align(center,table(columns:(1fr,1.25fr),inset:5pt,stroke:0.45pt+ink,
    table.header([*What is known?*],[*First step*]),
    [Two angles and one length],[Find the third angle, then use the sine rule.],
    [Two sides and a non-included angle],[Test both sine candidates and check the angle sum.],
    [Two sides and the included angle],[Use the cosine rule for the third side.],
    [Three sides],[Check the triangle inequality, then use the cosine rule for an angle.],
    [Area required],[Use two sides and their included angle, or Heron's formula for three sides.]))

  #panel([Triangle formulas])[
    $ a/(sin A)=b/(sin B)=c/(sin C), quad a^2=b^2+c^2-2b c cos A. $
    With $s=(a+b+c)/2$, the area is
    $ K=1/2 b c sin A=sqrt(s(s-a)(s-b)(s-c)). $
  ]

  For a bearing $beta$ clockwise from north the displacement is $(d sin beta,d cos beta)$ in east–north coordinates. Add signed components, then recover magnitude and direction. For uniform circular motion the angle is $theta_0+omega t$ and the speed is $r abs(omega)$ with angles in radians. A single coordinate oscillates with amplitude $r$ and period $2 pi/abs(omega)$ when $omega!=0$.

  #h2(numbered:false)[Exercises for Section 7]

  Sketch each situation. Keep exact values where possible. Otherwise round distances to two decimal places and angles to one decimal place, except for three-digit bearings.

  #block(breakable: false)[
    #prompt([7.1])[A triangle has $A=110 degree$, $B=40 degree$ and $c=12$ cm. Find C, $a$ and $b$. Explain why the order of the side lengths is plausible.]
  ]

  #pagebreak(weak:true)
  #block(breakable: false)[
    #prompt([7.2])[Let $A=30 degree$ and $b=14$ cm. For each of $a=6,7,10,14$ cm determine the number of triangles. For $a=10$ find both possible angles B.]
  ]

  #block(breakable: false)[
    #prompt([7.3])[Two straight paths from a shelter have lengths 9 km and 12 km. The angle between them is $60 degree$. Find the straight distance between their endpoints and the area of the triangle they enclose with the connecting segment.]
  ]

  #block(breakable: false)[
    #prompt([7.4])[A triangular garden has sides 13, 14 and 15 m. Find the angle opposite the longest side. Use Heron's formula to find the perpendicular height to that side.]
  ]

  #block(breakable: false)[
    #prompt([7.5])[A triangle of area 24 square centimetres has two sides measuring 8 cm and 12 cm. Find both possible included angles and the corresponding third sides. Why does area alone fail to distinguish them?]
  ]

  #block(breakable: false)[
    #prompt([7.6])[A boat travels 10 km on bearing $090 degree$ and then 10 km on bearing $330 degree$. Find its displacement components, its distance from the start and its bearing from the start.]
  ]

  #block(breakable: false)[
    #prompt([7.7])[A tug pulls with 40 N east and another with 30 N north on a model. Find a balancing force, giving both components and a bearing for its direction.]
  ]

  #block(breakable: false)[
    #prompt([7.8])[A marker on a wheel of radius 3 m moves at $pi/2$ metres per second. Find its period, frequency and the distance travelled in 9 seconds. Find the displacement magnitude in the same time.]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[The light and the observer]

  The rotating harbour light is at O. On a plan, an observer stands at Q, 50 m due east of O. A spot P moves anticlockwise around the circular wall of radius 30 m once every 12 seconds, beginning at the easternmost point. Let $d(t)$ denote the straight-line distance in metres from Q to P.

  #diagram(110,66,{
    place(top+left,dx:12mm,dy:6mm,circle(radius:27mm,stroke:1pt+ink))
    let x=39+13.5
    let y=33 - 13.5*calc.sqrt(3)
    edge(39,33,84,33)
    edge(39,33,x,y)
    edge(x,y,84,33,col:rust)
    mark(34,34,[O])
    mark(85,32,[Q])
    mark(x+1,y - 5,[P])
    mark(34,15,[30 m])
    mark(54,36,[50 m])
    mark(70,16,[$d(t)$])
    mark(49,27,[$theta$])
  })

  #block(breakable: false)[
    #prompt([7.9])[Give the angular position $theta(t)$ in radians and the coordinates of P. Use the cosine rule to show that $d(t)^2=3400-3000 cos(pi t/6)$. Why does this still work after the first half-turn?]
  ]

  #block(breakable: false)[
    #prompt([7.10])[Find the least and greatest possible distances, the first times they occur and the fundamental period of $d$. Is $d$ itself a sinusoid? Compare its value at 3 seconds with the midpoint of its extreme values.]
  ]

  #block(breakable: false)[
    #prompt([7.11])[Find all times in $0<=t<12$ when $d(t)=10 sqrt(19)$ m. For each time find the area of triangle OPQ. Why are the areas equal?]
  ]

  #block(breakable: false)[
    #prompt([7.12])[At which times in the first revolution does the area attain its maximum? Give a formula for the unsigned area as a function of time. Compare its fundamental period with that of the distance.]
  ]

  #panel([Looking back at Unit 3])[
    At the start of this unit you stood on the quay looking up at a lamp. One angle and one horizontal distance gave the rise above eye level. Now imagine a camera following the rotating beam. It can record a position, a distance or an area. Each choice produces a different graph. Before interpreting a measured period, ask which quantity the instrument records and how often that quantity repeats during one turn.
  ]

]
