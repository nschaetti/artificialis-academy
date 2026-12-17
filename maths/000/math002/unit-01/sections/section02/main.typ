#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "graph.typ": graph

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Cartesian Coordinates and Graphs]

  “I am 300 metres east of the jetty.” Could you find the caller in a rowing boat? You know how far east to look, but the boat could be anywhere along a line running north and south. One more number would settle the question.

  #h2[The Cartesian coordinate system]

  Draw a number line through the jetty, with east positive. Draw a second number line through the same zero, with north positive. Each unit on our map represents 100 metres. The caller adds “I am 200 metres north of the jetty.” Start at zero, move three units right and two up. You reach A.

  #graph((-4,4,1), (-3,3,1), [Eastward position (100 m)], [Northward position (100 m)], height: 63mm, width: 84mm, (path, dot, label) => {
    path(((3,0),(3,2)), dashed: true)
    path(((0,2),(3,2)), dashed: true)
    for (x,y,name) in ((3,2,"A"),(-2,1,"B"),(-3,-2,"C"),(2,-1,"D"),(0,0,"O")) {
      dot(x,y)
      label(x,y,name,offset: (3mm,-3mm))
    }
  })

  #block(breakable: false)[
    #definition("Cartesian coordinates")[
      The horizontal $x$-axis and vertical $y$-axis meet at right angles at the *origin* $O=(0,0)$. The *ordered pair* $(x,y)$ records the horizontal coordinate first and the vertical coordinate second. By convention, positive values run right and up.
    ]
  ]

  #block(breakable: false)[
    #example("2.1", title: "A position west of the jetty", solution: [
      B is two units left and one up, so $B=(-2,1)$. The boat is 200 metres west and 100 metres north of the jetty. The minus sign records direction.
    ])[Read the position of B and describe it in metres.]
  ]

  #block(breakable: false)[
    #activity([2.1])[Read C and D. On your own map mark $E=(2,3)$. How far and in which directions must you move from A to reach E?]
  ]

  #h3[Where do the signs place you?]

  Imagine folding the map along its vertical axis. A at $(3,2)$ lands on $(-3,2)$. The fold changes which side of the jetty the boat is on, while its northward position stays the same. Folding along the horizontal axis instead takes A to $(3,-2)$.

  The axes divide the plane into four *quadrants*. Start at the top right and travel anticlockwise. Use the map on the preceding page to check one point in each region.

  #align(center)[#data-table(columns: 4,
    [Quadrant], [Horizontal], [Vertical], [Point],
    [I], [$x>0$], [$y>0$], [A],
    [II], [$x<0$], [$y>0$], [B],
    [III], [$x<0$], [$y<0$], [C],
    [IV], [$x>0$], [$y<0$], [D],
  )]

  #margin-note(title: "On an axis")[
    On the horizontal axis the height is zero. On the vertical axis the horizontal displacement is zero.
  ]

  #block(breakable: false)[
    #example("2.2", title: "When one coordinate vanishes", solution: [
      Every point on this journey has first coordinate $-2$. The boat begins in quadrant II, passes through $(-2,0)$ on the horizontal axis, then enters quadrant III. The crossing point belongs to neither quadrant. The origin belongs to both axes.
    ])[A boat travels directly south from B to $(-2,-3)$. Where does it cross an axis? Which quadrants does it visit?]
  ]

  #block(breakable: false)[
    #activity([2.2])[Plot $P=(1,-3)$, $Q=(-3,1)$, $R=(0,-3)$ and $S=(1,0)$. Classify each point. Which point shares P’s height? Which shares its horizontal coordinate?]
  ]

  #block(breakable: false)[
    #example("2.3", title: "Finding a missing corner", solution: [
      The first two points have height 2. The second and third lie on the line $x=3$. To complete the rectangle, use the first point’s horizontal coordinate and the third point’s height. The missing corner is $(-1,-1)$. The side lengths are $3-(-1)=4$ and $2-(-1)=3$ units.
    ])[Three consecutive corners of a rectangle are $(-1,2)$, $(3,2)$ and $(3,-1)$. Its sides follow the grid. Find the fourth corner and the side lengths.]
  ]

  #block(breakable: false)[
    #activity([2.3])[Two opposite corners of a rectangle with sides parallel to the axes are $(-4,-2)$ and $(2,3)$. Find the other corners and the area in square grid units.]
  ]

  #h2[Representing relationships graphically]

  Now put away the map. At the jetty a volunteer measures the water in a storage tank. The two coordinates will have quite different meanings. The first records a time, the second a volume. We can still use precisely the same plotting procedure.

  #align(center)[#data-table(columns: 6,
    [Time (min)], [0], [2], [4], [6], [8],
    [Volume (L)], [10], [30], [50], [50], [40],
  )]

  Before drawing, look at the largest entries. We need room for eight minutes horizontally and 50 litres vertically. Choose one minute per horizontal division and ten litres per vertical division. A little space above the highest point makes it easier to see.

  #graph((0,8,1),(0,60,10),[Elapsed time (min)],[Volume (L)],(path,dot,label)=>{
    for p in ((0,10),(2,30),(4,50),(6,50),(8,40)) { dot(..p) }
  })

  #block(breakable: false)[
    #example("2.4", title: "Placing a reading", solution: [
      The second column of readings gives $(2,30)$. From zero move two divisions right and three up. A point five minutes across and halfway between 30 and 40 litres would be $(5,35)$. Its position is perfectly clear even though the table gives no reading at that time.
    ])[Plot the reading after two minutes. Where would a reading of 35 litres after five minutes go?]
  ]

  #block(breakable: false)[
    #activity([2.4])[Copy the axes. Add readings of 20 litres at 1 minute and 45 litres at 7 minutes. How many vertical divisions represent a rise of 15 litres? Describe the change from minute 6 to minute 8 with its units.]
  ]

  A pair such as $(2,30)$ would be hard to interpret without the axis labels. When you draw a graph, give each axis a quantity and its unit. Keep equal numerical steps equally spaced along that axis. You can choose the two scales independently.

  #h3[What belongs between the dots?]

  At minutes 4 and 6 the tank held 50 litres. Was the volume steady? Someone might have taken out five litres and put them back. Joining the readings with a horizontal segment makes an assumption about two minutes that nobody observed.

  #block(breakable: false)[
    #definition("Discrete and continuous descriptions")[
      A *discrete* input such as a count takes isolated values. A *continuous* input such as elapsed time can take every value in an interval. A continuous input can still give an output that jumps.
    ]
  ]

  #block(breakable: false)[
    #example("2.5", title: "An estimate between readings", solution: [
      Minute 7 lies halfway from 6 to 8. At a steady rate half of the ten-litre decrease has happened by then. The estimate is $50-5=45$ litres. A straight segment between $(6,50)$ and $(8,40)$ represents this assumption.
    ])[Suppose water leaves the tank at a steady rate from minute 6 to minute 8, with no inflow. Estimate the volume at minute 7.]
  ]

  #block(breakable: false)[
    #activity([2.5])[Give two possible readings at minute 5 consistent with the table. Sketch the two paths between minutes 4 and 6. Which would you draw if told that the tap and outlet were both closed and the tank was sealed?]
  ]

  Recall the boat tariff. A hire lasts any positive time up to 120 minutes. Each half-hour started costs CHF 6. A filled dot includes the endpoint, while a hollow dot leaves it out.

  #graph((0,120,30),(0,24,6),[Hire duration (min)],[Charge (CHF)],height: 36mm,(path,dot,label)=>{
    for i in range(4) {
      let x = 30*i
      let y = 6*(i+1)
      path(((x,y),(x+30,y)))
      dot(x,y,open:true)
      dot(x+30,y)
    }
  })

  #block(breakable: false)[
    #example("2.6", title: "Exactly half an hour", solution: [
      At 30 the filled dot is at 6. The hollow dot at 12 belongs to the next step, which starts just after 30 minutes. A vertical join would introduce charges such as CHF 9 for a 30-minute hire.
    ])[Why does the graph leave a gap between the two steps at 30 minutes?]
  ]

  #block(breakable: false)[
    #activity([2.6])[Find the charges at 60 and 60.1 minutes. Give all durations costing CHF 18. Why did the bicycle graph in Section 1 have isolated dots?]
  ]

  #h2[The graph of a function]

  When you write $f(2)=5$, you have already specified a point. The input tells you to move to 2 on the horizontal scale. The output tells you to look at height 5. The same information appears in the ordered pair $(2,5)$.

  #block(breakable: false)[
    #definition("Graph of a function")[
      The graph of $f$ with domain $D$ consists of all points $(x,f(x))$ for $x in D$. Writing $y=f(x)$ names the vertical coordinate $y$. Every point on the graph must satisfy the equation and use an allowed input.
    ]
  ]

  Consider $f(x)=x^2+1$ for $-3<=x<=3$. A few values help you locate the curve. The formula supplies all the points between them.

  #align(center)[#data-table(columns: 8,
    [$x$], [$-3$], [$-2$], [$-1$], [0], [1], [2], [3],
    [$f(x)$], [10], [5], [2], [1], [2], [5], [10],
  )]

  #graph((-3,3,1),(0,10,1),[$x$],[$y$],height: 64mm,(path,dot,label)=>{
    path(range(-60,61).map(i => (i/20,1+(i/20)*(i/20))))
    path(((-3,4),(3,4)),dashed:true)
    for x in range(-3,4) { dot(x,x*x+1) }
  })

  #block(breakable: false)[
    #example("2.7", title: "Reading in two directions", solution: [
      Start at $x=-2$ and read vertically to the curve. Its height is 5, so $f(-2)=5$. Now start at height 4 and follow the dashed line. It cuts the curve twice. Reading down gives $x approx -1.7$ and $x approx 1.7$. Algebra confirms $x^2=3$, so the exact answers are $-sqrt(3)$ and $sqrt(3)$.
    ])[Read $f(-2)$ and estimate the solutions of $f(x)=4$. Check the estimates using the formula.]
  ]

  #block(breakable: false)[
    #activity([2.7])[Use the curve to find $f(0)$ and all inputs giving 2. How many inputs give 0? Does $(4,17)$ belong to this graph?]
  ]

  #h3[The vertical line test]

  Cover the graph on the preceding page with a sheet of paper and slide its vertical edge slowly from left to right. The edge fixes one input at a time. Wherever it meets the curve, the height gives an output. What would two different heights on the same edge tell you?

  #block(breakable: false)[
    #definition("Vertical line test")[
      A graph gives a function of $x$ on a stated domain if it uses only allowed inputs and each vertical line through an allowed input meets it exactly once. If the domain is inferred from the plotted points, check that no vertical line meets the graph more than once.
    ]
  ]

  A vertical line has equation $x=a$. Two points on it with different heights would assign two values to $a$. Conversely, if each allowed vertical line meets the graph once, the height of that meeting gives the required unique assignment. This proves the test directly from the definition of a function.

  #graph((-3,3,1),(-3,3,1),[$x$],[$y$],height: 60mm,width: 60mm,(path,dot,label)=>{
    path(range(121).map(i => (2*calc.cos(i*3deg),2*calc.sin(i*3deg))))
    path(((1,-3),(1,3)),dashed:true)
    for y in (-calc.sqrt(3),calc.sqrt(3)) { dot(1,y) }
  })

  #block(breakable: false)[
    #example("2.8", title: "One horizontal position, two heights", solution: [
      At $x=1$ we have $1+y^2=4$, giving $y=plus.minus sqrt(3)$. The dashed line therefore meets the circle twice. Keeping only points with $y>=0$ gives a single height $sqrt(4-x^2)$ for every $x$ from $-2$ to 2, including both endpoints.
    ])[Does the circle $x^2+y^2=4$ define $y$ as a function of $x$? What if we keep just its upper half, including the endpoints?]
  ]

  #block(breakable: false)[
    #activity([2.8])[Return to the tariff graph. At 30 minutes how many points count for the vertical line test? What if both dots were filled? What if both were hollow and 30 remained an allowed input?]
  ]

  #block(breakable: false)[
    #activity([2.9])[A graph contains just $(-1,2)$ and $(1,2)$. Test it first on the two inputs $-1$ and 1, then on the interval $-1<=x<=1$.]
  ]

  #h2[Important graphical features]

  A level sensor at the jetty measures the water surface relative to a painted mark. Positive readings are above the mark. A negative reading means the surface lies below it. For this example, take the straight segments in the graph as an exact model between the marked points.

  #graph((0,10,1),(-3,4,1),[Time since noon (h)],[Level relative to the mark (cm)],height: 55mm,(path,dot,label)=>{
    let points = ((0,-2),(2,2),(3,2),(5,-2),(6,0),(8,4),(10,0))
    path(points)
    for p in points { dot(..p) }
  })

  #block(breakable: false)[
    #definition("Intercepts and zeros")[
      A horizontal-axis intercept has the form $(a,0)$. Its first coordinate $a$ is a *zero* of the function. A vertical-axis intercept has the form $(0,b)$, where $b=f(0)$ if zero is in the domain.
    ]
  ]

  #block(breakable: false)[
    #example("2.9", title: "When did the water reach the mark?", solution: [
      At noon the reading is $-2$ cm. The vertical intercept is $(0,-2)$. In the first two hours the level goes from $-2$ to 2 at a steady rate, reaching zero halfway through. The next crossing is halfway between hours 3 and 5. We can read two more zeros directly at 6 and 10. The horizontal intercepts are $(1,0)$, $(4,0)$, $(6,0)$ and $(10,0)$.
    ])[Find both kinds of intercept. Which times do the horizontal intercepts represent?]
  ]

  A zero need only lie on the axis. The curve $y=x^2$ touches the axis at the origin and returns to positive heights on either side. The last point on the water graph also counts, although the graph stops there.

  #block(breakable: false)[
    #activity([2.10])[Write the times when the water level is strictly positive and when it is strictly negative. Include endpoints wherever appropriate. Translate the second negative interval into clock times.]
  ]

  #h3[Following a graph from left to right]

  Trace the first segment with your finger. At noon the reading is negative, yet your finger moves upwards. The sign of a reading compares a height with zero. The direction of change compares two heights with each other.

  #block(breakable: false)[
    #definition("Increasing, decreasing and constant")[
      Pick any two inputs $a<b$ in an interval. A function is *strictly increasing* there if $f(a)<f(b)$ for every such pair. It is *strictly decreasing* if $f(a)>f(b)$ for every pair, and *constant* if $f(a)=f(b)$ throughout.
    ]
  ]

  #block(breakable: false)[
    #example("2.10", title: "Rising below the mark", solution: [
      From hour 5 to hour 8 the readings rise from $-2$ to 4. The point at hour 6 lies on the way up. Crossing zero changes the sign while the rise continues. Between hours 5 and 6 the level is both negative and increasing.
    ])[Over what whole stretch surrounding hour 6 is the water rising?]
  ]

  #block(breakable: false)[
    #activity([2.11])[List all the longest stretches on which the water graph increases, decreases or remains constant. Give a time when the reading is positive and falling.]
  ]

  #h3[Comparing nearby heights and all heights]

  A *global maximum* is the greatest value reached anywhere on the domain. A *local maximum* is a value at least as high as all values sufficiently close to that input. Reverse the comparisons for minima. These high and low values are called *extrema*. Always say where each value occurs.

  #block(breakable: false)[
    #example("2.11", title: "Two low points with the same height", solution: [
      The highest reading is 4 cm at hour 8. The lowest reading is $-2$ cm, reached at both 0 and 5 hours. The reading at hour 5 is also a local minimum because nearby readings on either side are higher. At hour 2 the value 2 is a local maximum under our definition. It ties with the readings immediately to its right and is below the later global peak.
    ])[Find the global extrema of the water level. Is the level at hour 2 a local maximum?]
  ]

  #block(breakable: false)[
    #activity([2.12])[A technician sees only the portion from hour 1 to hour 6, inclusive. Find the greatest and least values visible and every time they occur. Why would the technician’s report differ from the full record?]
  ]

  #h2[Intersections and graphical equations]

  Two rowing clubs offer different rates for training sessions. Club A charges CHF 6 plus CHF 2 per hour. Club B charges CHF 2 plus CHF 4 per hour. Both charge for fractions of an hour in exact proportion and accept bookings from half an hour to four hours.

  #graph((0,4,1),(0,20,2),[Session length (h)],[Cost (CHF)],height: 63mm,(path,dot,label)=>{
    path(((0.5,7),(4,14)))
    path(((0.5,4),(4,18)),dashed:true)
    dot(0.5,7)
    dot(4,14)
    dot(0.5,4,color:rgb("#a4421c"))
    dot(4,18,color:rgb("#a4421c"))
    dot(2,10)
    label(3.6,12,[A])
    label(3.6,18,[B])
  })

  #block(breakable: false)[
    #definition("Intersection")[
      An *intersection* is a point common to both graphs. At $(a,b)$ we have $f(a)=b$ and $g(a)=b$. Thus $a$ solves $f(x)=g(x)$ and the pair $(a,b)$ solves the simultaneous equations $y=f(x)$ and $y=g(x)$.
    ]
  ]

  #block(breakable: false)[
    #example("2.12", title: "One answer or two coordinates?", solution: [
      The solid line $A(t)=6+2t$ meets the dashed line $B(t)=2+4t$ at $(2,10)$. The answer to “how long?” is 2 hours. The answer to “how much?” is CHF 10. Substituting gives $6+2(2)=10$ and $2+4(2)=10$, verifying both coordinates.
    ])[For what session length are the prices equal? Give the solution of the simultaneous equations for time and price.]
  ]

  #block(breakable: false)[
    #activity([2.13])[Read both prices at 1 hour and 3 hours. Which club is cheaper on each side of the meeting point? Is the point $(0,6)$ on the booking graph for A?]
  ]

  #h3[Reading an inequality]

  To solve $f(x)<g(x)$, look for places where the graph of $f$ is lower than that of $g$. Read the corresponding *inputs* along the horizontal scale. A strict inequality excludes points of equality. For $<=$ include them. Check the ends of the common domain separately.

  #block(breakable: false)[
    #example("2.13", title: "Which sessions fit the condition?", solution: [
      The solid line is below the dashed line to the right of hour 2. At 2 the prices agree. The last possible booking is 4 hours, so $A(t)<=B(t)$ for $2<=t<=4$. If A must be strictly cheaper, use $2<t<=4$.
    ])[For which bookings does A cost at most as much as B? What changes if A must cost less?]
  ]

  #block(breakable: false)[
    #activity([2.14])[Your budget is CHF 12. Use the graph to find the longest session you could book with each club. For which durations can you afford either club, whichever you choose?]
  ]

  #h3[How accurate is the crossing?]

  A thick pencil line can cover several nearby values. Zooming in can narrow an estimate. If a formula is available, substitution can give stronger evidence than a drawing. There is a second limitation too. A drawing shows only the part of the graph that fits inside its window.

  #block(breakable: false)[
    #example("2.14", title: "A crossing between grid lines", solution: [
      The curve $y=x^2+1$ meets $y=4$ near $x=1.7$ on the right. At $1.7$ the height is 3.89 and at $1.8$ it is 4.24. The curve rises continuously here, so the positive crossing lies between these inputs. Checking $1.73$ and $1.74$ gives 3.9929 and 4.0276. The graph supports an estimate. The equation supplies the exact input $sqrt(3)$.
    ])[Narrow down the positive solution of $x^2+1=4$ to an interval of width 0.01. Would a drawing restricted to $0<=x<=3$ show every solution on the original domain?]
  ]

  The left crossing is outside that smaller window. It lies between $-1.74$ and $-1.73$. A restricted view can make a two-solution equation look as if it has only one solution.

  #block(breakable: false)[
    #activity([2.15])[On $-3<=x<=3$, estimate both solutions of $x^2+1=6$. Test 2.2 and 2.3 to bracket the positive answer. Use the graph to describe where $x^2+1<6$, then give exact endpoints.]
  ]

  #h2(numbered: false)[Summary of Section 2]

  - Read $(x,y)$ horizontally first and vertically second. A zero coordinate places a point on an axis.
  - Label each scale with the quantity and unit. Decide which intermediate inputs exist and what evidence supports any connecting line.
  - The graph of $f$ contains one point $(x,f(x))$ for each allowed input. Vertical lines test uniqueness and coverage. Horizontal lines help solve $f(x)=k$.
  - A zero is an input. An intercept is a point. Sign describes position relative to the horizontal axis, while increase and decrease describe changes in height.
  - Compare nearby heights for local extrema and the whole domain for global extrema.
  - At intersections the two outputs agree. For inequalities, compare heights over intervals. Check endpoints, viewing limits and numerical precision.

  #h2(numbered: false)[Exercises for Section 2]

  #block(breakable: false)[
    #prompt([2.1])[A navigation chart uses 50 metres per unit, east and north positive. A boat goes from $A=(-3,2)$ to $B=(2,2)$, then to $C=(2,-1)$.
      + Plot the journey and name the quadrants. Which axes does the boat cross and where?
      + Complete the rectangle with a fourth point D. Find the total distance travelled around the four sides in metres.]
  ]

  #block(breakable: false)[
    #prompt([2.2])[A kettle thermometer reads 80, 68, 60 and 56 degrees Celsius after 0, 4, 8 and 12 minutes.
      + Plot the data using two minutes and four degrees per division. Label the axes.
      + Estimate the temperature at minute 6 under a steady cooling assumption between consecutive readings. Sketch a different continuous path through the data that gives 62 degrees at minute 6.]
  ]

  #block(breakable: false)[
    #prompt([2.3])[A plot contains $(-2,1)$, $(0,1)$, $(2,3)$ and $(2,-1)$. The required inputs are $-2,0,1,2$.
      + Explain both failures of the vertical line test.
      + Move one point horizontally by one unit to repair the graph. Find two possible repairs and give the value at 1 in each case.]
  ]

  #pagebreak(weak: true)
  #block(breakable: false)[
    #prompt([2.4])[Join the points $(-4,0)$, $(-2,4)$, $(0,0)$, $(2,-2)$, $(3,-2)$ and $(5,2)$ in order by straight segments. Use only this domain.
      + Give all intercepts and the intervals of strict positivity.
      + Find the intervals of increase, decrease and constancy. Give the global extrema and where they occur.
      + Solve $f(x)=2$ graphically.]
  ]

  #block(breakable: false)[
    #prompt([2.5])[On $0<=x<=6$ draw $y=2x+1$ and $y=10-x$ on the same axes.
      + Read and verify the solution of the simultaneous equations.
      + Solve $2x+1<10-x$ and $2x+1>=10-x$ on the stated domain.
      + How would a window limited to $0<=x<=2$ affect your conclusion?]
  ]

  #block(breakable: false)[
    #prompt([2.6])[Draw $y=x^2$ and $y=3-x$ for $-3<=x<=3$.
      + Estimate both intersections. Check the positive crossing using 1.3 and 1.4 and the negative crossing using $-2.4$ and $-2.3$.
      + Where is the curve below the line? Use the quadratic formula from MATH001 to give exact bounds.]
  ]

  #block(breakable: false)[
    Use the graph below for Exercises 2.7 and 2.8. The solid line shows the distance of a rowing boat from the jetty. The dashed line shows the distance of a second boat. Both boats are on the lake for the full 12 minutes.

    #graph((0,12,1),(0,600,100),[Elapsed time (min)],[Distance from the jetty (m)],height: 45mm,(path,dot,label)=>{
      let route = ((0,0),(3,300),(5,300),(8,600),(12,200))
      path(route)
      for p in route { dot(..p) }
      path(((0,400),(12,400)),dashed:true)
    })
  ]

  #block(breakable: false)[
    #prompt([2.7])[At which times are the boats equally far from the jetty? For how many minutes is the first boat farther away? Does a crossing prove that the boats meet?]
  ]

  #block(breakable: false)[
    #prompt([2.8])[Identify every interval of constant distance for each boat. A spectator claims the second boat must have been stationary. Describe a possible journey that disproves the claim. What extra measurement would help you decide?]
  ]
]
