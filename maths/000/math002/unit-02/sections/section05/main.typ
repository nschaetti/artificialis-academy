#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "../../../unit-01/sections/section02/graph.typ": graph

// Equal horizontal and vertical units keep angles and distances to scale.
#let plane(xs,ys,draw,step:7mm) = graph(xs,ys,[$x$],[$y$],draw,
  width:(xs.at(1) - xs.first())*step,height:(ys.at(1) - ys.first())*step)
#let ring(h,k,r) = range(181).map(i=>(h+r*calc.cos(i*2deg),k+r*calc.sin(i*2deg)))
#let harbour(path,dot,label) = {
  dot(-2,-1)
  dot(4,3)
  label(-2,-1,[A],offset:(-3mm,-3mm))
  label(4,3,[B],offset:(3mm,-3mm))
}

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Coordinate Geometry]

  Two mooring posts stand in a harbour. A boat must be equally far from the two posts, and its centre must lie exactly $sqrt(26)$ metres from each. A surveyor says that two positions are possible. A second note says that the boat is north of the east-west line through the harbour office. Is that enough to locate it?

  In Section 4 you could have drawn two circles with compasses. Here you will find the positions by calculation. Keep the map below. We shall add a line, a midpoint and two circles to it as we go.

  #h2[Geometric objects in Cartesian coordinates]

  Put the origin at the office. One unit represents one metre on each axis. Positive $x$ points east and positive $y$ points north. The posts are $A=(-2,-1)$ and $B=(4,3)$. We treat the office, the two posts and the centre of the boat as points.

  #plane((-3,5,1),(-2,4,1),harbour,step:8mm)

  The ordered pair $(-2,-1)$ tells us to move 2 m west and 1 m south from the origin. Reading the coordinates in the other order gives a different point. In Unit 1 one coordinate often depended on the other. Here the two coordinates together specify a position.

  #block(breakable: false)[
    #example("5.1", title: "An eastward leg and a northward leg", solution: [
      Moving east keeps the second coordinate at $-1$. To be directly south of B, we need $x=4$. The turn is therefore at $T=(4,-1)$. The horizontal leg measures $4-(-2)=6$ m and the vertical leg $3-(-1)=4$ m. The two legs total 10 m.
    ])[Starting at A, move due east until directly south of B, then due north to B. Where do you turn and how far do you travel?]
  ]

  #block(breakable: false)[
    #activity([5.1])[Start at B and walk the same route in reverse. Find the signed changes in $y$ and then in $x$. Which numbers change sign and which distances remain unchanged? Find the turning point on a different route that goes west first from B.]
  ]

  #h3[Describing a whole object]

  A single ordered pair locates one point. A condition on the pair can describe infinitely many points. Read $y=-1$ as an instruction to keep the height fixed while allowing any horizontal coordinate. The result is the complete horizontal line through A and T.

  #block(breakable: false)[
    #definition("Horizontal and vertical distances")[
      For points $(x_1,y_1)$ and $(x_2,y_2)$ the horizontal separation is $abs(x_2-x_1)$ and the vertical separation is $abs(y_2-y_1)$. The absolute values make the distances independent of the direction of travel.
    ]
  ]

  #block(breakable: false)[
    #example("5.2", title: "Where does the jetty stop?", solution: [
      The segment AT has $y=-1$ and $-2<=x<=4$. To continue from A indefinitely towards the east, replace the double inequality by $x>=-2$. Removing the restriction on $x$ gives the whole line.
    ])[Describe the segment AT, the ray from A through T and the line through the same points using coordinates.]
  ]

  #block(breakable: false)[
    #activity([5.2])[Describe the segment TB by an equation and inequalities. Then shade the set $-2<=x<=4$, $-1<=y<=3$. Is $(1,1)$ on the boundary or in the interior? What changes if both inequalities in each condition become strict?]
  ]

  #h2[Distance and midpoint formulas]

  Stretch a cord directly between the posts. The two legs from Example 5.1 form a right angle, and the cord forms the hypotenuse. We can calculate its length without moving the origin to either post.

  #plane((-3,5,1),(-2,4,1),(path,dot,label)=>{
    path(((-2,-1),(4,3)))
    path(((-2,-1),(4,-1)),dashed:true)
    path(((4,-1),(4,3)),dashed:true)
    path(((3.6,-1),(3.6,-0.6),(4,-0.6)))
    harbour(path,dot,label)
    dot(4,-1)
    label(4,-1,[T],offset:(4mm,3mm))
    label(1,-1,[6],offset:(0mm,4mm))
    label(4,1,[4],offset:(4mm,0mm))
  },step:8mm)

  For general endpoints $P=(x_1,y_1)$ and $Q=(x_2,y_2)$, the turning point is $(x_2,y_1)$. Pythagoras gives the square of the direct distance. Since squaring removes the signs of the changes, we obtain
  $ P Q^2=(x_2-x_1)^2+(y_2-y_1)^2. $

  #block(breakable: false)[
    #definition("Distance formula")[
      In perpendicular Cartesian axes with a common unit of length,
      $ P Q=sqrt((x_2-x_1)^2+(y_2-y_1)^2). $
      We take the non-negative square root. The formula also works when one or both changes are zero.
    ]
  ]

  #block(breakable: false)[
    #example("5.3", title: "The direct crossing", solution: [
      The straight distance in metres is
      $ A B=sqrt((4-(-2))^2+(3-(-1))^2)=sqrt(52)=2 sqrt(13). $
      It is about 7.21 m. The saving is $10-2 sqrt(13)$ m, about 2.79 m. The direct crossing is longer than either leg but shorter than their sum, as expected.
    ])[Find the direct distance between the posts and compare it with the two-leg route.]
  ]

  #block(breakable: false)[
    #activity([5.3])[Compare the distances from the office to A and B without taking square roots. Which post is nearer? Now calculate the distance from $(-2,5)$ to A and explain why the formula simplifies.]
  ]

  #h3[Halfway in both directions]

  Imagine walking along the cord from P towards Q at a steady speed. At the halfway point you have completed half the horizontal change and half the vertical change. Geometrically, the smaller right triangle has half the hypotenuse and the same angles as the full one, so similarity halves both legs.

  Starting at $x_1$, add half the signed horizontal change. This gives
  $ x_1+(x_2-x_1)/2=(2x_1+x_2-x_1)/2=(x_1+x_2)/2. $
  Apply the same argument to the vertical change.

  #block(breakable: false)[
    #definition("Midpoint formula")[
      The midpoint of the segment from $P=(x_1,y_1)$ to $Q=(x_2,y_2)$ is
      $ M=((x_1+x_2)/2,(y_1+y_2)/2). $
      Each coordinate is the arithmetic mean of the corresponding endpoint coordinates.
    ]
  ]

  #block(breakable: false)[
    #example("5.4", title: "Does the midpoint solve the harbour problem?", solution: [
      The midpoint is $M=((-2+4)/2,(-1+3)/2)=(1,1)$. Its distances to A and B are both $sqrt(3^2+2^2)=sqrt(13)$ m. It satisfies the equal-distance condition but falls short of the required distance $sqrt(26)$ m.
    ])[Find the midpoint of AB. Test both distance requirements from the opening problem.]
  ]

  #block(breakable: false)[
    #activity([5.4])[One endpoint of a segment is $P=(-5,4)$ and the midpoint is $M=(-1,0)$. Recover the other endpoint Q. Check by averaging and explain why $M$ can have a zero coordinate even when neither endpoint does.]
  ]

  #h2[Equations of straight lines]

  A boat follows the line through the posts. On the route from A to B its northward change is 4 m for an eastward change of 6 m. Smaller right triangles drawn along the same line are similar, so the ratio of rise to run stays the same. This is the slope introduced in Unit 1.

  #block(breakable: false)[
    #definition("Two forms of a non-vertical line")[
      For a line of slope $m$ through $(x_0,y_0)$, the *point-slope form* is
      $ y-y_0=m(x-x_0). $
      Expanding gives the *slope-intercept form* $y=m x+b$, where $b=y_0-m x_0$ is the height at $x=0$.
    ]
  ]

  To construct the equation from two points with $x_1!=x_2$, compute $m=(y_2-y_1)/(x_2-x_1)$, then use either point in the first form. The equation includes the chosen point itself, where the original rise-over-run quotient would have zero denominator.

  #block(breakable: false)[
    #example("5.5", title: "The line through both posts", solution: [
      The slope is $4/6=2/3$. Starting at A gives
      $ y+1=2/3 (x+2), quad y=2/3 x+1/3. $
      At $x=4$ this gives $8/3+1/3=3$, as required for B. The line crosses the vertical axis one third of a metre north of the office.
    ])[Find both forms of the equation of AB. Check the point you did not use in the point-slope form.]
  ]

  #block(breakable: false)[
    #activity([5.5])[Find the line through $(-3,5)$ and $(1,-3)$. Give the slope, point-slope form and slope-intercept form. At what point does it meet the horizontal axis?]
  ]

  #h3[One form that includes vertical lines]

  The vertical line through B contains $(4,3)$ and $(4,-1)$. Dividing the change in height by the change in horizontal position would require division by zero. Its equation is simply $x=4$. By contrast, the line through A and T has slope zero and equation $y=-1$.

  #plane((-3,5,1),(-2,4,1),(path,dot,label)=>{
    path(((4,-2),(4,4)))
    path(((-3,-1),(5,-1)),dashed:true)
    harbour(path,dot,label)
    dot(4,-1)
    label(4,-1,[T],offset:(4mm,3mm))
    label(3,2,[$x=4$],offset:(-3mm,0mm))
    label(1,-1,[$y=-1$],offset:(3mm,4mm))
  },step:8mm)

  The *general form* $a x+b y+c=0$ represents any straight line, provided $a$ and $b$ are not both zero. If $b!=0$, solving for $y$ gives slope $-a/b$ and vertical intercept $-c/b$. If $b=0$, the equation reduces to $x=-c/a$. The letters here name coefficients local to this form.

  #block(breakable: false)[
    #example("5.6", title: "Recognising the same line", solution: [
      Multiplying $y=2/3 x+1/3$ by 3 gives $3y=2x+1$, so the general form is $2x-3y+1=0$. Multiplying this equation by $-2$ gives $-4x+6y-2=0$. Both equations have exactly the same solutions.
    ])[Write AB in general form. Decide whether $-4x+6y-2=0$ describes a different route.]
  ]

  #block(breakable: false)[
    #activity([5.6])[Classify the lines $3x+9=0$, $2y-8=0$ and $3x+2y-8=0$. Give a slope wherever possible. Why are both $0x+0y+5=0$ and $0x+0y+0=0$ excluded from the general form?]
  ]

  #h2[Relationships between lines]

  Imagine shifting the line AB two metres north without turning it. At each fixed $x$, the height increases by 2. The slope stays at $2/3$ and the intercept becomes $1/3+2=7/3$. The two lines cannot meet because their heights always differ by 2.

  #block(breakable: false)[
    #definition("Parallel lines")[
      Two non-vertical lines are parallel and distinct exactly when they have the same slope and different vertical intercepts. Equal slopes and equal intercepts give the same line. Two distinct vertical lines are also parallel.
    ]
  ]

  #block(breakable: false)[
    #example("5.7", title: "A parallel route through the office", solution: [
      Keep the slope $2/3$ and use $(0,0)$. The result is $y=2/3 x$, or $2x-3y=0$. Substituting A gives $-4+3=-1$, so the new route does not pass through A. It is distinct from AB.
    ])[Write the equation of the line through the office parallel to AB and verify that A does not lie on it.]
  ]

  #block(breakable: false)[
    #activity([5.7])[Through $(3,-2)$ draw lines parallel to $x=7$, $y=5$ and $2x+y=8$. Write each equation. How can you check that the third line is distinct from the given one?]
  ]

  #h3[Turning through a right angle]

  Draw a step of 3 units right and 2 up from M. Turn the whole step anticlockwise through a right angle about M. The 3 units right now point up and the 2 units up now point left. The new step goes 2 left and 3 up.

  #plane((-3,5,1),(-2,5,1),(path,dot,label)=>{
    path(((-2,-1),(4,3)))
    path(((-1,4),(3,-2)),dashed:true)
    harbour(path,dot,label)
    dot(1,1)
    label(1,1,[M],offset:(-4mm,1mm))
    dot(-1,4)
    label(-1,4,[P],offset:(-4mm,0mm))
    path(((1.6,1.4),(1.2,2),(0.6,1.6)))
  },step:8mm)

  More generally, a horizontal change $u$ and vertical change $v$ become $-v$ and $u$. If neither is zero, the slopes are $v/u$ and $u/(-v)$. Their product is $-1$. Conversely, the negative reciprocal slope gives exactly the direction of this quarter turn.

  #block(breakable: false)[
    #definition("Perpendicular lines")[
      For two lines with defined slopes, the test for perpendicularity is $m_1 m_2=-1$. A horizontal line and a vertical line are perpendicular. Handle this pair separately because the vertical slope is undefined.
    ]
  ]

  #block(breakable: false)[
    #example("5.8", title: "The perpendicular bisector of the posts", solution: [
      The line must pass through $M=(1,1)$ and be perpendicular to AB. Its slope is $-3/2$. Thus
      $ y-1=-3/2 (x-1), quad 3x+2y=5. $
      The turned step reaches $P=(-1,4)$, which satisfies $3(-1)+2(4)=5$.
    ])[Find the perpendicular bisector of AB. Check the point P reached by the quarter turn.]
  ]

  #block(breakable: false)[
    #activity([5.8])[Find the perpendicular bisector of the segment from $(-4,2)$ to $(6,2)$. Repeat for the segment from $(3,-5)$ to $(3,1)$. Why is a negative reciprocal unnecessary in both cases?]
  ]

  #h3[Intersections as simultaneous equations]

  A crossing belongs to both lines, so its coordinates must solve both equations at once. Finding that solution is the algebraic version of placing a pin at the crossing on a map.

  #block(breakable: false)[
    #example("5.9", title: "Checking the crossing independently", solution: [
      Write the two equations as
      $ 2x-3y &=-1, \
        3x+2y &=5. $
      Multiply the first equation by 2 and the second by 3. Adding gives $13x=13$, so $x=1$. The second equation now gives $2y=2$, hence $y=1$. We have recovered M without averaging the endpoints.
    ])[Find the intersection of the line through A and B with its perpendicular bisector by elimination.]
  ]

  A unique solution means one intersection. If elimination produces a contradiction such as $0=4$, the lines are distinct and parallel. If the equations reduce to the same condition, they describe one line with infinitely many common points.

  #block(breakable: false)[
    #activity([5.9])[Compare $x+2y=6$ in turn with $2x+4y=10$, $2x+4y=12$ and $x=2$. Determine the number of common points for each pair. Find any unique crossing.]
  ]

  #h2[Equations of circles]

  Section 4 described a circle using a fixed distance. Let the centre be $C=(h,k)$ and let $P=(x,y)$ be a moving point. Substitute these coordinates into the distance formula. The condition $C P=r$ becomes
  $ sqrt((x-h)^2+(y-k)^2)=r. $
  Both sides are non-negative. Squaring preserves the condition in both directions.

  #block(breakable: false)[
    #definition("Centre and radius form")[
      The circle with centre $(h,k)$ and radius $r>0$ has equation
      $ (x-h)^2+(y-k)^2=r^2. $
      At the origin this simplifies to $x^2+y^2=r^2$. Replacing equality by $<=$ selects the entire closed disc.
    ]
  ]

  #plane((-4,6,1),(-5,4,1),(path,dot,label)=>{
    path(ring(0,0,3))
    let moved=ring(2,-1,3)
    for i in range(0,180,step:4) { path((moved.at(i),moved.at(i+2)),dashed:true) }
    dot(0,0)
    dot(2,-1)
    label(0,0,[O],offset:(-3mm,-3mm))
    label(2,-1,[C],offset:(3mm,3mm))
  },step:6.5mm)

  #block(breakable: false)[
    #example("5.10", title: "Translating a circle", solution: [
      The original circle is $x^2+y^2=9$. The new centre is $(2,-1)$, so the translated equation is
      $ (x-2)^2+(y+1)^2=9. $
      At $(2,2)$ the left side is $0^2+3^2=9$. The point is on the new circle. It lies inside the original one because $2^2+2^2=8<9$.
    ])[The solid circle has radius 3. Shift it two units right and one down to obtain the broken circle. Write both equations and locate $(2,2)$ relative to each.]
  ]

  #block(breakable: false)[
    #activity([5.10])[Find the centre and radius of $(x+4)^2+(y-2)^2=25$. Write the coordinates of its leftmost, rightmost, highest and lowest points. Which point of the circle lies directly above its centre?]
  ]

  #h3[Recovering the centre from a quadratic expression]

  Expanding the translated circle in Example 5.10 hides the centre. To reverse the process, complete the square separately for each variable. For instance, $x^2-4x$ is missing the 4 needed for $(x-2)^2$. Add the same quantity to both sides to keep the equation balanced.

  #block(breakable: false)[
    #example("5.11", title: "Recovering a radius", solution: [
      Group the terms in each variable and move the constant to the right.
      $ x^2-6x+y^2+4y &=12, \
        (x^2-6x+9)+(y^2+4y+4)&=12+9+4, \
        (x-3)^2+(y+2)^2&=25. $
      The centre is $(3,-2)$ and the radius is 5. Substituting the rightmost point $(8,-2)$ in the original expression gives $64+4-48-8-12=0$.
    ])[Find the centre and radius of $x^2+y^2-6x+4y-12=0$. Verify one point using the original equation.]
  ]

  #block(breakable: false)[
    #activity([5.11])[Complete the squares in $x^2+y^2+2x-8y+c=0$. Describe the real points obtained when $c$ is 8, 17 and 18. Does every equation with squared terms describe a circle?]
  ]

  #h3[Where a straight line meets a circle]

  A line may cross a circle twice, touch it once or miss it. Substitution turns this geometric question into one about the real solutions of a quadratic equation.

  #plane((-6,6,2),(-6,6,2),(path,dot,label)=>{
    path(ring(0,0,5))
    for y in (3,5,6) { path(((-6,y),(6,y)),dashed:true) }
    for p in ((-4,3),(4,3),(0,5)) { dot(..p) }
  },step:5.5mm)

  #block(breakable: false)[
    #example("5.12", title: "Three horizontal lines", solution: [
      For $y=3$ the circle gives $x^2=25-9=16$. The two crossings are $(-4,3)$ and $(4,3)$. For $y=5$ the only solution is $x=0$, giving the tangent point $(0,5)$. For $y=6$ we obtain $x^2=-11$, so there is no crossing.
    ])[Classify the lines $y=3$, $y=5$ and $y=6$ relative to $x^2+y^2=25$. Find all points of contact or intersection.]
  ]

  #block(breakable: false)[
    #activity([5.12])[Without expanding the squares, find where $x=-1$ meets $(x-2)^2+(y+1)^2=25$. Which two vertical lines are tangent to this circle?]
  ]

  #h2[Introduction to geometric loci]

  Imagine that a radio report gives just one piece of information about the boat. It lies $sqrt(26)$ metres from A. There are infinitely many possibilities, but they form a very specific shape.

  #block(breakable: false)[
    #definition("Locus")[
      A *locus* is the set of all points satisfying a stated condition. A complete description includes every point that works and excludes every point that fails. The plural is *loci*.
    ]
  ]

  #block(breakable: false)[
    #example("5.13", title: "Two descriptions of the same set", solution: [
      A fixed positive distance from A gives a circle centred at $(-2,-1)$. Its equation is
      $ (x+2)^2+(y+1)^2=26. $
      Every point at the required distance satisfies this equation by squaring. Conversely, taking the non-negative square root shows that every solution has the required distance. For $P=(-1,4)$ the left side is $1+25=26$, so P is a candidate.
    ])[Describe the first radio report geometrically and algebraically. Test P from Example 5.8.]
  ]

  #block(breakable: false)[
    #activity([5.13])[Describe the locus of points at distance 2 from the horizontal line $y=1$. Use an absolute value equation. How does the answer change if the distance is at most 2?]
  ]

  #h3[Equidistance and the two possible positions]

  We know from Section 1 that the perpendicular bisector consists of points equidistant from A and B. Can we see the same straight line emerge from two distance formulas? For a point $(x,y)$, equate the squared distances. Since distances are non-negative, this is equivalent to equating the distances themselves.
  $ (x+2)^2+(y+1)^2 &=(x-4)^2+(y-3)^2, \
    x^2+4x+4+y^2+2y+1 &=x^2-8x+16+y^2-6y+9, \
    12x+8y &=20, \
    3x+2y &=5. $
  The squared terms cancel. We have recovered exactly the line of Example 5.8. The boat must lie both on this line and on the circle of Example 5.13.

  #plane((-8,10,2),(-8,10,2),(path,dot,label)=>{
    path(ring(-2,-1,calc.sqrt(26)))
    path(ring(4,3,calc.sqrt(26)))
    path(((-5,10),(7,-8)),dashed:true)
    harbour(path,dot,label)
    for (p,id,ofs) in (((-1,4),[P],(-6mm,-3mm)),((3,-2),[Q],(6mm,3mm)),((1,1),[M],(4mm,0mm))) {
      dot(..p)
      label(..p,id,offset:ofs)
    }
  },step:5mm)

  #block(breakable: false)[
    #example("5.14", title: "Locating the boat", solution: [
      From the bisector, $y=(5-3x)/2$. Substitute in the circle centred at A and multiply by 4.
      $ 4(x+2)^2+(7-3x)^2 &=104, \
        13x^2-26x-39 &=0, \
        (x-3)(x+1)&=0. $
      Thus $x=3$ gives $y=-2$ and $x=-1$ gives $y=4$. Both Q and P satisfy the distance conditions. Only $P=(-1,4)$ has $y>0$. The boat lies one metre west and four metres north of the office.
    ])[Solve the two distance conditions. Which position is north of the east-west line through the office?]
  ]

  #block(breakable: false)[
    #activity([5.14])[Check Q directly against both posts. Then use M to find Q from P without solving another equation. What geometric symmetry makes this possible?]
  ]

  #h3[Is every locus the graph of a function?]

  A coordinate equation asks which pairs belong. A function of $x$ must also give just one output for each allowed input. Apply the vertical line test from Unit 1 to the circle below. At $x=3$ the dashed line meets it twice.

  #plane((-6,6,2),(-6,6,2),(path,dot,label)=>{
    path(ring(0,0,5))
    path(((3,-6),(3,6)),dashed:true)
    for y in (-4,4) { dot(3,y) }
    label(3,4,[$(3,4)$],offset:(7mm,-3mm))
    label(3,-4,[$(3,-4)$],offset:(8mm,3mm))
  },step:5.5mm)

  #block(breakable: false)[
    #example("5.15", title: "Two functions from one circle", solution: [
      Solving for $y$ gives $y^2=25-x^2$. The upper half has $y=sqrt(25-x^2)$ and the lower half has $y=-sqrt(25-x^2)$. Both require $-5<=x<=5$. At 3 the values are 4 and $-4$. The whole circle therefore fails the vertical line test, but each half including its endpoints passes.
    ])[Express the circle $x^2+y^2=25$ as the union of two function graphs. Give their domains and check the values at $x=3$.]
  ]

  #block(breakable: false)[
    #activity([5.15])[Describe the locus $x^2+y^2=9$ with $x>=0$. Is it a function of $x$? Can you instead express $x$ as a function of $y$? Give the domain of that function.]
  ]

  #pagebreak(weak:true)
  #h2(numbered: false)[Summary of Section 5]

  Coordinates translate geometric conditions into equations. Starting from two points $P=(x_1,y_1)$ and $Q=(x_2,y_2)$, write $u=x_2-x_1$ and $v=y_2-y_1$.

  #align(center)[#data-table(columns:(1.2fr,2fr),
    [Question],[Coordinate rule],
    [How far apart?],[$P Q=sqrt(u^2+v^2)$],
    [Where is halfway?],[$M=((x_1+x_2)/2,(y_1+y_2)/2)$],
    [Which line?],[$y-y_1=(v/u)(x-x_1)$ if $u!=0$. For distinct points with $u=0$, use $x=x_1$.],
    [Which circle?],[$(x-h)^2+(y-k)^2=r^2$ for centre $(h,k)$ and radius $r>0$.],
  )]

  Compare slopes for parallelism and test their product for perpendicularity. Treat vertical lines separately. Solve simultaneous equations for intersections and check every answer against the original conditions. A locus can be a complete geometric description even when it fails the vertical line test.

  #h2(numbered: false)[Exercises for Section 5]

  #block(breakable: false)[
    #prompt([5.1])[The opposite corners of a rectangle with sides parallel to the axes are $(-5,2)$ and $(3,-4)$. Find the other two corners, the diagonal length and the point where the diagonals meet. Describe the whole closed rectangle by inequalities.]
  ]

  #block(breakable: false)[
    #prompt([5.2])[The midpoint of AB is $(2,-3)$ and $A=(-4,1)$. Find B and the equation of AB in general form. Is $(5,-5)$ on the segment or only on the extended line?]
  ]

  #block(breakable: false)[
    #prompt([5.3])[Through $P=(2,5)$ find the lines parallel and perpendicular to $3x-4y=12$. Repeat for the reference line $x=-3$. Explain why the second pair needs different treatment.]
  ]

  #block(breakable: false)[
    #prompt([5.4])[Determine the intersections of $2x+y=7$ with each of $x-y=2$, $4x+2y=15$ and $6x+3y=21$. Give a geometric interpretation in each case.]
  ]

  #block(breakable: false)[
    #prompt([5.5])[The endpoints of a diameter are $A=(-3,2)$ and $B=(5,8)$. Find the equation of the circle. Decide whether $P=(5,2)$ lies on it and give a second argument using the angle APB.]
  ]

  #block(breakable: false)[
    #prompt([5.6])[Rewrite $x^2+y^2+6x-4y-12=0$ in centre and radius form. Find its crossings with both axes and leave any irrational coordinates exact.]
  ]

  #block(breakable: false)[
    #prompt([5.7])[A circle has centre $C=(1,-2)$ and passes through $T=(4,2)$. Find its radius and the tangent at T. Check that substituting the tangent equation in the circle gives a single point.]
  ]

  #pagebreak(weak:true)
  #block(sticky:true)[*A survey on the opposite shore*]

  A surveyor marks two beacons $U=(-3,0)$ and $V=(3,0)$ on a new map. The horizontal axis runs along a straight shore. Positive $y$ is on the water side. Each unit is one metre. The broken line is the full perpendicular bisector of UV.

  #plane((-6,6,1),(-5,5,1),(path,dot,label)=>{
    path(((0,-5),(0,5)),dashed:true)
    path(((-3,0),(3,0)))
    dot(-3,0)
    dot(3,0)
    label(-3,0,[U],offset:(0mm,-4mm))
    label(3,0,[V],offset:(0mm,-4mm))
  },step:6mm)

  #block(breakable: false)[
    #prompt([5.8])[Derive the perpendicular bisector algebraically by equating squared distances. A buoy lies 5 m from each beacon. Find both mathematical solutions and apply the water-side restriction. Sketch the two distance circles on a copy of the map, extending the axes if necessary.]
  ]

  #block(breakable: false)[
    #prompt([5.9])[Replace the common distance 5 by a positive number $r$. Determine when there are two, one or no positions in the whole plane. For which radii is there a position strictly on the water side?]
  ]

  #block(breakable: false)[
    #prompt([5.10])[A boat moves so that its distance from U equals its perpendicular distance to the horizontal line $y=-4$. Derive its locus as a formula for $y$ in terms of $x$. Identify the curve, locate its lowest point and determine which part lies strictly over water. Check that squaring introduced no extra points.]
  ]
]
