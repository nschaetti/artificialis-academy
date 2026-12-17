#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink = rgb("#18654e")
#let rust = rgb("#be562c")
#let pale = rgb("#e3f3eb")
#let seg(a,b,hidden:false,c:ink) = place(top+left,line(start:a,end:b,stroke:if hidden { (paint:c,thickness:0.85pt,dash:"dashed") } else {1.15pt+c}))
#let tag(x,y,t) = place(top+left,dx:x,dy:y,text(size:10pt,t))

// Angles are mathematical angles. Page coordinates increase downwards.
#let pt(x,y,r,a) = ((x+r*calc.cos(a))*1mm,(y - r*calc.sin(a))*1mm)
#let sweep(x,y,r,a,arrow:true,col:rust) = {
  let n=calc.ceil(calc.abs(a/1deg)/3)
  for i in range(n) {
    seg(pt(x,y,r,a*i/n),pt(x,y,r,a*(i+1)/n),c:col)
  }
  if arrow {
    let b=a+(if a>0deg {90deg} else {-90deg})
    for d in (-26deg,26deg) {
      seg(pt(x,y,r,a),pt(x+r*calc.cos(a),y - r*calc.sin(a),2.3,b+180deg+d),c:col)
    }
  }
}
#let rays(x,y,r,a) = {
  seg(pt(x,y,0,0deg),pt(x,y,r,0deg))
  seg(pt(x,y,0,0deg),pt(x,y,r,a))
}
#let pair(a,b,l,m) = align(center,block(width:108mm,height:50mm,{
  for (x,t,lab) in ((24,a,l),(80,b,m)) {
    rays(x,21,20,t)
    sweep(x,21,14,t)
    tag((x - 10)*1mm,43mm,lab)
  }
}))

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Angles and Angular Measurement]

  Put a pencil on the table with its tip pointing to the right. Hold the blunt end still and turn the pencil until it points upwards. Ask a friend to repeat the task by a different route. Can you tell from the final position which route your friend took?

  #h2[Angles as rotations]

  Seen from above, the pencil could have made a short turn against the motion of a clock or a longer turn in the direction of the hands. Trace the orange arrows with your finger. Both start on the horizontal ray.

  #pair(90deg,-270deg,[$+1/4$ turn],[$-3/4$ turn])

  #definition("Directed angle")[
    A *directed angle* records a rotation about a fixed point, the *vertex*, from an *initial ray* to a *terminal ray*. We take anticlockwise turns as positive and clockwise turns as negative. The size of the turn includes any complete revolutions.
  ]

  In a sketch of a static triangle the interior angle is usually enough. To describe a rotating shaft you may also need to know the direction and the number of turns. A cable attached to the shaft can wind up even when the shaft ends where it started.

  #block(breakable: false)[
    #example("1.1", title: "Watching a pointer", solution: [
      After the first move it points left. The next move takes it down. The net turn is $-1/2+1/4=-1/4$ turn. The total amount of turning is $1/2+1/4=3/4$ turn because both movements count towards the distance travelled by the tip.
    ])[A pointer starts facing right. It turns half a turn clockwise, then a quarter turn anticlockwise. Where does it finish? How much turning took place altogether?]
  ]

  #block(breakable: false)[
    #activity([1.1])[Start facing upwards on the page. Turn $3/4$ of a turn anticlockwise and then $1/2$ a turn clockwise. Draw the intermediate and final rays. Find the net turn and the total amount of turning.]
  ]

  #h3[Different journeys to the same direction]

  Leave the pencil pointing right and make one complete positive turn. Now make a further quarter turn. Compare the result with the two pictures at the start of this section. All three journeys end on the upward ray.

  #definition("Coterminal angles")[
    Two angles with the same initial ray are *coterminal* if they have the same terminal ray. Their measures differ by a whole number of full turns, positive, negative or zero.
  ]

  #block(breakable: false)[
    #example("1.2", title: "Removing whole turns", solution: [
      Write $-9/4=-2-1/4$. The two complete clockwise turns leave a clockwise quarter turn. Add one full turn to $-1/4$ to obtain $3/4$. The difference between the original and the positive turn is exactly three revolutions.
    ])[A motor turns a shaft through $-9/4$ turns. Find a positive turn smaller than one revolution that gives the same final direction.]
  ]

  #block(breakable: false)[
    #activity([1.2])[A pointer starts facing right and makes $13/6$ turns. Find a coterminal turn between 0 and 1 and another between $-1$ and 0. Could the pointer have made $-1/6$ turn and reached the same ray?]
  ]

  #h2[Measuring angles in degrees]

  Divide a complete turn into 360 equal parts. One such part is *one degree*, written $1 degree$. The number 360 has many divisors, so halves, thirds, quarters, sixths and eighths of a turn all give whole numbers of degrees.

  #align(center,table(columns:7,inset:5pt,stroke:0.45pt+ink,
    [*Turns*],[$1/8$],[$1/6$],[$1/4$],[$1/3$],[$1/2$],[$1$],
    [*Degrees*],[$45 degree$],[$60 degree$],[$90 degree$],[$120 degree$],[$180 degree$],[$360 degree$]))

  One quarter turn gives a right angle. Two quarter turns give a straight angle. For any signed number $t$ of turns, the degree measure is $360t$. To recover the number of turns divide the degree measure by 360.

  #block(breakable: false)[
    #example("1.3", title: "A dial with twelve marks", solution: [
      Each gap is $360 degree/12=30 degree$. Five clockwise gaps give $-150 degree$. The other route goes anticlockwise through seven gaps, giving $210 degree$. The difference is $360 degree$.
    ])[A hand moves clockwise from 12 to 5 on a clock face, passing each intervening mark once. Express the turn in degrees. What positive rotation ends at the same mark?]
  ]

  #block(breakable: false)[
    #activity([1.3])[A dial has 24 equally spaced marks. Starting at the top, a hand advances 31 gaps clockwise. Express the rotation in degrees and in turns. How many gaps anticlockwise would reach the same mark in less than a turn?]
  ]

  #h3[Sketching an angle in standard position]

  Put the vertex at the origin and the initial ray along the positive horizontal axis. This is *standard position*. Use the axes as landmarks. Starting on the right, the first three positive quarter turns point up, left and down. A fourth returns to the right.

  #pair(135deg,-45deg,[$135 degree$],[$-45 degree$])

  The two terminal rays above point in opposite directions. They lie on the same line, but a ray has a direction. A difference of half a turn is therefore insufficient for coterminal angles.

  #block(breakable: false)[
    #example("1.4", title: "A terminal ray after several turns", solution: [
      Add $360 degree$ twice to obtain $135 degree$. This is halfway between $90 degree$ and $180 degree$, so the ray points up and left, as in the first sketch.
    ])[Locate $-585 degree$ in standard position without a protractor.]
  ]

  #block(breakable: false)[
    #activity([1.4])[Sketch $765 degree$, $-315 degree$ and $225 degree$ in standard position. Which rays coincide? Give a rule for all angles coterminal with $45 degree$.]
  ]

  #h2[Understanding radians]

  Draw a circle of radius 5 cm and mark a starting point on the right. Cut a piece of thread exactly 5 cm long. Lay it along the circumference from your starting point, moving anticlockwise. Mark the other end and join both marks to the centre. Measure the angle with a protractor. You should find a little more than $57 degree$.

  Keep the thread on the curve. Measuring straight between the two marks gives a chord, which is shorter than the arc. If instead you step round the circle with compasses opened to the radius, you construct an equilateral triangle and obtain $60 degree$.

  #align(center,block(width:102mm,height:49mm,{
    for (x,r) in ((22,11.5),(74,23)) {
      place(top+left,dx:(x - r)*1mm,dy:(24 - r)*1mm,circle(radius:r*1mm,stroke:0.65pt+rgb("#91ac9f")))
      rays(x,24,r,1rad)
      sweep(x,24,r,1rad,arrow:false)
      sweep(x,24,6,1rad,arrow:false,col:ink)
    }
    tag(25mm,26mm,[$r$])
    tag(34mm,13mm,[$s=r$])
    tag(81mm,26mm,[$2r$])
    tag(95mm,6mm,[$2s$])
  }))

  #definition("One radian")[
    One *radian* is the angle at the centre of a circle that cuts off an arc equal in length to the radius. For an anticlockwise turn tracing an arc of length $s$ on a circle of radius $r>0$, the angle in radians is $theta=s/r$. Measure both lengths in the same unit.
  ]

  #h3[Why the radius cancels]

  In the second drawing every length has doubled. The new ratio is $(2s)/(2r)=s/r$. More generally, enlarging a circle by any factor $k>0$ changes the ratio to $(k s)/(k r)$, which is still $s/r$. The ratio tells us about the turn alone. The units of length cancel, and we write “rad” to make the angle convention clear.

  #block(breakable: false)[
    #example("1.5", title: "Two marks on a rotating disc", solution: [
      The inner mark turns through $12/8=1.5$ rad. For the outer mark, $s/20=1.5$, giving $s=30$ cm. The outer mark travels farther in the same turn because it follows a larger circle.
    ])[An inner mark 8 cm from the centre travels 12 cm along its circle. An outer mark is 20 cm from the centre. Both turn anticlockwise with the disc. Find their common angle and the outer distance.]
  ]

  #block(breakable: false)[
    #activity([1.5])[An arm turns clockwise. Its tip, 40 cm from the pivot, travels 1 m along a circle. Find the signed rotation in radians. How far does a mark 10 cm from the pivot travel?]
  ]

  #h3[How many radians make one turn?]

  A complete circuit has length $2 pi r$. Imagine laying copies of your thread end to end around the circle. Six fit, with a short gap left over. The exact number of radius lengths around the circle is
  $ (2 pi r)/r=2 pi approx 6.283. $
  A positive half-turn therefore measures $pi$ rad and a positive quarter turn $pi/2$ rad. This is why $pi$ occurs so often in angle calculations. It comes from the circumference of the circle.

  #block(breakable: false)[
    #example("1.6", title: "Estimating a turn without degrees", solution: [
      The first quarter ends at $pi/2 approx 1.571$ rad and the second at $pi approx 3.142$ rad. Since $pi/2<2<pi$, the pointer finishes above and to the left of the centre.
    ])[A pointer starts to the right and turns through 2 rad anticlockwise. In which quarter of the circle does it finish?]
  ]

  #block(breakable: false)[
    #activity([1.6])[A wheel turns anticlockwise through 7 rad. Has it completed a revolution? Find the remaining turn exactly and approximately, and locate the final ray if it started to the right.]
  ]

  #h2[Converting between degrees and radians]

  Consider the very same half-turn measured in two ways. It is both $180 degree$ and $pi$ rad. Dividing by 180 gives the radian equivalent of one degree. Dividing by $pi$ instead gives the degree equivalent of one radian.

  #definition("Changing angle units")[
    If a turn measures $D$ degrees and $R$ radians, then
    $ R=D dot pi/180 quad "and" quad D=R dot 180/pi. $
    In particular, one radian is exactly $(180/pi) degree$, or about $57.30 degree$.
  ]

  #block(breakable: false)[
    #example("1.7", title: "Keeping the sign and the exact value", solution: [
      Multiply $-150$ by $pi/180$ to get $-5 pi/6$ rad. In the reverse direction the factor $pi$ cancels, giving $7 pi/4 dot 180/pi=315$ degrees. A change of unit leaves the direction unchanged.
    ])[Convert $-150 degree$ to radians and $7 pi/4$ rad to degrees.]
  ]

  #block(breakable: false)[
    #activity([1.7])[Convert $225 degree$ and $-540 degree$ to radians. Convert $11 pi/6$ rad and $-2$ rad to degrees. Give each answer exactly, then round the last to one decimal place.]
  ]

  #h3[Building a reference table]

  Start with $pi$ rad for a half-turn. Halve it to obtain the value for $90 degree$, then halve again for $45 degree$. A third of a half-turn gives $60 degree$. You can reconstruct the other entries in the same way.

  #align(center,table(columns:3,align:center,inset:(x:9pt,y:3pt),stroke:0.45pt+ink,
    table.header([*Turns*],[*Degrees*],[*Radians*]),
    [$0$],[$0 degree$],[$0$],
    [$1/12$],[$30 degree$],[$pi/6$],
    [$1/8$],[$45 degree$],[$pi/4$],
    [$1/6$],[$60 degree$],[$pi/3$],
    [$1/4$],[$90 degree$],[$pi/2$],
    [$1/2$],[$180 degree$],[$pi$],
    [$3/4$],[$270 degree$],[$3 pi/2$],
    [$1$],[$360 degree$],[$2 pi$]))

  #block(breakable: false)[
    #example("1.8", title: "Recognising a familiar direction", solution: [
      Double $60 degree$ to get $2 pi/3$ rad. Alternatively subtract $60 degree$ from $180 degree$ to get $pi-pi/3=2 pi/3$ rad. Both put the terminal ray in the second quarter of the circle.
    ])[Use the table to express $120 degree$ in radians in two ways.]
  ]

  #block(breakable: false)[
    #activity([1.8])[Use sums or differences of table entries to find exact radian values for $15 degree$, $75 degree$ and $210 degree$. Check one by converting back.]
  ]

  #h3[Checking calculator mode]

  A calculator in DEG mode treats a bare angle supplied to a trigonometric key as degrees. RAD mode treats it as radians. Changing the mode usually leaves the number already displayed unchanged. Ordinary multiplication and division, such as $45 times pi/180$, give the same result in either mode.

  You can test the setting now, even before studying the sine function in Section 2. Use the fact that the sine of a quarter turn is 1. Enter the angle without an explicit unit override.

  #block(breakable: false)[
    #example("1.9", title: "A quick diagnostic", solution: [
      In RAD mode the entry means 90 radians, which gives approximately $0.894$. Try $sin(pi/2)$ in that mode to obtain 1. In DEG mode, $sin(90)$ gives 1. Both tests describe the same quarter turn when the input matches the mode.
    ])[A calculator returns approximately $0.894$ for $sin(90)$. Is the sine key faulty?]
  ]

  #block(breakable: false)[
    #activity([1.9])[Test a quarter turn in each mode. Then use the calculator to convert $1.2$ rad to degrees to two decimal places. Explain why entering $1.2$ and selecting DEG alone does not perform this calculation.]
  ]

  #h2[Arc length and sector area]

  The harbour light makes one complete anticlockwise turn every 12 seconds at a steady rate. A circular wall is centred on the light. What distance does the bright spot travel along the wall in two seconds? Before calculating, decide what fraction of the circumference the answer should be.

  #h3[Following a circular path]

  In Unit 2 we multiplied the circumference by the fraction of a turn. For an angle of $theta$ radians that fraction is $theta/(2 pi)$. Thus the length of the intercepted arc is
  $ s=theta/(2 pi) dot 2 pi r=r theta. $
  We could also have rearranged the definition $theta=s/r$ directly. The disappearance of the conversion factor is one reason for using radians.

  #definition("Arc length and distance travelled")[
    For a turn of magnitude $theta$ in radians on a circle of radius $r$, the distance along the circle is $s=r theta$. For a signed rotation $alpha$ in one direction use $s=r abs(alpha)$. If the motion reverses, add the distances of the separate stages.
  ]

  #block(breakable: false)[
    #example("1.10", title: "The spot on the harbour wall", solution: [
      The light turns through $2/12=1/6$ of a revolution, so $theta=2 pi/6=pi/3$ rad. The arc length is $30 dot pi/3=10 pi approx 31.4$ m. One sixth of the circumference $60 pi$ m gives the same result.
    ])[The wall is 30 m from the light. How far does the spot travel in two seconds? Check your answer using the circumference.]
  ]

  #block(breakable: false)[
    #activity([1.10])[The spot moves clockwise for 3 seconds, then anticlockwise for 1 second at the same rate. Find its net signed rotation and its total distance along the 30 m wall. Why is the shorter arc between its endpoints insufficient?]
  ]

  #pagebreak(weak:true)
  #h3[From an arc to a sector]

  A *sector* is the part of a disc bounded by two radii and the selected arc between them. A pair of radii usually determines two possible sectors. The diagram highlights the smaller one. Imagine the beam sweeping the whole region between the lamp and the wall.

  #align(center,block(width:66mm,height:50mm,{
    place(top+left,dx:9mm,dy:2mm,circle(radius:23mm,stroke:0.65pt+rgb("#91ac9f")))
    let pts=((32mm,25mm),)+range(61).map(i=>pt(32,25,23,i*1deg))
    place(top+left,polygon(..pts,fill:pale,stroke:none))
    rays(32,25,23,60deg)
    sweep(32,25,23,60deg,arrow:false)
    sweep(32,25,7,60deg,arrow:false,col:ink)
    tag(41mm,17mm,[$theta$])
    tag(43mm,26mm,[$r$])
    tag(54mm,10mm,[$s$])
  }))

  The sector occupies the same fraction of the disc as the arc occupies of the circumference. For a sector angle $0<=theta<=2 pi$ measured in radians,
  $ A=theta/(2 pi) dot pi r^2=1/2 r^2 theta. $
  Since $r theta=s$, a second useful form is $A=1/2 r s$. This relates two lengths to an area. If $r$ and $s$ are measured in metres, the answer is in square metres.

  #block(breakable: false)[
    #example("1.11", title: "The illuminated region", solution: [
      With $theta=pi/3$ and $r=30$ m, the area is $1/2 times 30^2 times pi/3=150 pi$ square metres. The boundary includes the arc and two radii, giving $10 pi+60$ m. The arc alone accounts for only part of the perimeter.
    ])[How much of the disc does the beam sweep in the first two seconds? Find the perimeter of that sector as well.]
  ]

  #block(breakable: false)[
    #activity([1.11])[A sector of radius 8 cm has arc length 20 cm. Find its angle, area and perimeter. Is it the smaller or the larger of the two sectors formed by its radii?]
  ]

  #pagebreak(weak:true)
  #h3[Counting repeated coverage]

  The distance travelled continues to increase after one revolution. The area of the disc already visited cannot grow past $pi r^2$. Before applying a formula, decide whether the question counts repeated passes.

  #block(breakable: false)[
    #example("1.12", title: "More than a full sweep", solution: [
      The rotation is $15/12 dot 2 pi=5 pi/2$ rad. The spot travels $30 times 5 pi/2=75 pi$ m. Every point in the disc has been swept after 12 seconds. The distinct area is therefore $900 pi$ square metres. Using the entire angle in the sector formula would count one quarter twice.
    ])[The light turns steadily for 15 seconds. Find the distance travelled along the 30 m wall and the area swept at least once.]
  ]

  The next diagram shows a different kind of repeated coverage. The blade of a windscreen wiper stops short of the pivot O. The two green segments show its extreme positions. Trace the two arcs before deciding which part of the glass is wiped.

  #align(center,block(width:86mm,height:49mm,{
    let pts=range(121).map(i=>pt(35,37,32,i*1deg))+range(121).map(i=>pt(35,37,8,(120 - i)*1deg))
    place(top+left,polygon(..pts,fill:pale,stroke:none))
    for r in (8,32) { sweep(35,37,r,120deg,arrow:false) }
    for a in (0deg,120deg) {
      seg(pt(35,37,0,a),pt(35,37,8,a),hidden:true)
      seg(pt(35,37,8,a),pt(35,37,32,a))
    }
    tag(30mm,38mm,[O])
    tag(40mm,20mm,[$120 degree$])
    tag(35mm,42mm,[10 cm])
    tag(61mm,42mm,[40 cm])
  }))

  #block(breakable: false)[
    #activity([1.12])[A wiper blade extends from 10 cm to 40 cm from its pivot. It sweeps through $120 degree$ and returns along the same path. Find the total distance travelled by the outer tip and the area cleaned at least once.]
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  A directed angle records a turn from an initial ray to a terminal ray. Anticlockwise is positive. Two turns from the same ray end in the same direction exactly when their difference is an integer number of revolutions.

  #align(center,table(columns:2,stroke:0.45pt+ink,inset:6pt,
    [*Question*],[*Relationship*],
    [How much is one turn?],[$360 degree = 2 pi$ rad],
    [How many radians in $D$ degrees?],[$D pi/180$],
    [How many degrees in $R$ radians?],[$180 R/pi$],
    [How long is the arc?],[$s=r theta$],
    [How large is the sector?],[$A=1/2 r^2 theta=1/2 r s$]))

  Use a non-negative radian measure for $theta$ in the last two rows. For a single sector take at most one revolution. Check your units and calculator setting. When a path reverses, distinguish net rotation, total travel and the region visited at least once.

  #h2(numbered:false)[Exercises for Section 1]

  Draw a sketch where useful. Keep exact values until the last step.

  #block(breakable: false)[
    #prompt([1.1])[A pointer initially faces right. It makes $5/8$ of a turn clockwise and then $1/4$ of a turn anticlockwise. Find its net angle in degrees, its final direction and the total number of degrees travelled.]
  ]

  #block(breakable: false)[
    #prompt([1.2])[For each of $-810 degree$, $510 degree$ and $-210 degree$, find the coterminal angle in the interval $0 degree <= alpha < 360 degree$. Which two finish on the same ray in standard position?]
  ]

  #block(breakable: false)[
    #prompt([1.3])[A wheel has 40 equally spaced teeth. A mark advances 14 teeth anticlockwise. Give the rotation as a fraction of a turn, in degrees and in radians.]
  ]

  #block(breakable: false)[
    #prompt([1.4])[Convert $-72 degree$ and $315 degree$ to radians. Convert $5 pi/12$ rad and $3.4$ rad to degrees. Round only the last answer to two decimal places.]
  ]

  #block(breakable: false)[
    #prompt([1.5])[An arc 45 cm long belongs to a circle of radius 0.60 m. Find its central angle in radians and degrees. Is the arc longer or shorter than a quarter circumference?]
  ]

  #block(breakable: false)[
    #prompt([1.6])[A student computes the area of a $60 degree$ sector of radius 6 m as $6^2 times 60/2=1080$ square metres. Explain how to reject the answer before recalculating it. Give the correct area.]
  ]

  #pagebreak(weak:true)
  #block(breakable: false)[
    #prompt([1.7])[A sector has perimeter 34 cm and radius 7 cm. Find the arc length, the angle in radians and the area. Would the other sector have a longer arc?]
  ]

  #block(breakable: false)[
    #prompt([1.8])[A sector has area 54 square centimetres and arc length 12 cm. Recover its radius and angle. Check by substituting both into the sector-area formula.]
  ]

  #h3(numbered:false)[A rotating harbour light]

  A light turns anticlockwise once every 12 seconds. Two circular walkways centred on the light have radii 18 m and 30 m. At time zero the beam points east.

  #block(breakable: false)[
    #prompt([1.9])[Where does the beam point after 17 seconds? Find the total distance traced on each walkway and explain the ratio of the two distances.]
  ]

  #block(breakable: false)[
    #prompt([1.10])[Find the area between the walkways swept in the first 5 seconds and in the first 17 seconds, counting each point once. How much area would be counted twice if you simply multiplied the 5-second result by $17/5$?]
  ]

]
