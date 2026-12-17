#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink = rgb("#18654e")
#let rust = rgb("#be562c")
#let pale = rgb("#e3f3eb")
#let seg(a,b,hidden:false,c:ink) = place(top+left,line(start:a,end:b,stroke:if hidden { (paint:c,thickness:0.85pt,dash:"dashed") } else {1.15pt+c}))
#let tag(x,y,t) = place(top+left,dx:x,dy:y,text(size:10pt,t))

#let edge(x,y,u,v,col:ink,dash:false) = seg((x*1mm,y*1mm),(u*1mm,v*1mm),c:col,hidden:dash)
#let mark(x,y,t) = tag(x*1mm,y*1mm,t)

// Mathematical coordinates on a circle of radius 26 mm.
#let frame(draw) = align(center,block(width:94mm,height:68mm,{
  let X(x)=47+26*x
  let Y(y)=34 - 26*y
  let lineat(x,y,u,v,col:ink,dash:false)=edge(X(x),Y(y),X(u),Y(v),col:col,dash:dash)
  let lab(x,y,t)=mark(X(x),Y(y),t)
  let dot(x,y)=place(top+left,dx:X(x)*1mm - 1mm,dy:Y(y)*1mm - 1mm,circle(radius:1mm,fill:rust))
  place(top+left,dx:21mm,dy:8mm,circle(radius:26mm,stroke:0.95pt+ink))
  lineat(-1.32,0,1.32,0,col:rgb("#78928a"))
  lineat(0,-1.16,0,1.16,col:rgb("#78928a"))
  lab(1.35,0.05,[$x$])
  lab(0.06,1.22,[$y$])
  draw(lineat,lab,dot)
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[#show regex("The Unit Circle and Trigonometric Functions"): it => context text(size:calc.min(18pt,text.size),it)
    The Unit Circle and Trigonometric Functions]

  The harbour light turns anticlockwise once every 12 seconds. Start the clock as the beam points east. After two seconds it points into the first quadrant, at $60 degree$ to the eastward ray. After four seconds the angle is $120 degree$. What would it mean to take the sine of that angle? A right triangle cannot have an obtuse angle as one of its corners.

  #h2[From triangles to the unit circle]

  Draw a plan with the lamp at the origin O, east to the right and north upwards. Choose the radius of the circular harbour wall as one unit of distance. The point where the beam meets the wall now moves on a circle of radius 1.

  #definition("The unit circle")[
    The *unit circle* consists of all points $(x,y)$ at distance 1 from the origin. By the distance formula, $sqrt(x^2+y^2)=1$, or equivalently
    $ x^2+y^2=1. $
  ]

  #frame((l,t,p)=>{
    l(0,0,0.8,0.6)
    l(0.8,0,0.8,0.6,col:rust)
    l(0.7,0,0.7,0.1)
    l(0.7,0.1,0.8,0.1)
    p(0.8,0.6)
    t(0.86,0.79,[$P(x,y)$])
    t(0.71,-0.06,[H])
    t(-0.19,-0.05,[O])
    t(0.25,0.44,[$1$])
    t(0.35,0.19,[$theta$])
    t(-1.43,0.2,[$(-1,0)$])
    t(1.04,-0.07,[$(1,0)$])
  })

  The segment OP has length 1. In the first quadrant the horizontal length OH equals $x$ and the vertical length HP equals $y$. For the acute angle at O, Section 2 gives
  $ cos theta=x/1=x, quad sin theta=y/1=y. $

  #block(breakable: false)[
    #example("3.1", title: "Testing a point on the wall", solution: [
      Divide both distances by 30 to get $(4/5,3/5)$. Since $(4/5)^2+(3/5)^2=25/25=1$, the point lies on the unit circle. The cosine and sine of the angle to the mark are $4/5$ and $3/5$ respectively.
    ])[The wall is 30 m from the light. A painted mark is 24 m east and 18 m north of O. Express its location in units of the radius. Is it on the wall?]
  ]

  #block(breakable: false)[
    #activity([3.1])[A second mark is 18 m west and 24 m north of the light. Write its coordinates in radius units and check the circle equation. Would a buoy 18 m west and 18 m north lie inside or outside the wall?]
  ]

  #h3[From a directed angle to a point]

  Begin at $(1,0)$. Turn a ray through $theta$, using the convention of Section 1. Its intersection with the circle is the *terminal point* $P(theta)$. Each angle determines exactly one point, although a point can come from many angles.

  On this particular circle an arc swept out by a positive angle of $theta$ radians has length $1 times theta=theta$. To locate $P(-2)$, travel two units clockwise along the circumference. When an angle appears as a number without a degree sign, we use radians.

  #block(breakable: false)[
    #example("3.2", title: "A beam that keeps turning", solution: [
      Subtract $2 pi$ from the first angle and add $2 pi$ to the second. Each becomes $pi/2$. Both rays point vertically upwards, giving $(0,1)$. The journeys differ by two full turns.
    ])[Locate $P(5 pi/2)$ and $P(-3 pi/2)$ without calculating any side lengths.]
  ]

  #block(breakable: false)[
    #activity([3.2])[Write the four points reached after 0, 3, 6 and 9 seconds by the harbour light. Which of these points does the beam reach after 33 seconds?]
  ]

  #h2[Sine and cosine as coordinate functions]

  Follow the beam past the top of the circle. Its horizontal coordinate changes from positive to negative. Its vertical coordinate stays positive until the beam reaches the west side. Side lengths alone cannot record this change of direction. Signed coordinates can.

  #definition("Sine and cosine for any real angle")[
    For a real number $theta$, let the terminal point for the rotation of $theta$ radians be $P(theta)=(x,y)$. Define
    $ cos theta=x, quad sin theta=y. $
    Both functions have domain $RR$ and range $[-1,1]$.
  ]

  Why is every value in this interval attained? Take any horizontal coordinate $c$ from $-1$ to 1. The vertical line $x=c$ meets the circle at heights $plus.minus sqrt(1-c^2)$. Even at the endpoints there is a point, with height zero. No line farther to the left or right can meet the circle. The same argument works with the roles of the coordinates exchanged.

  #block(breakable: false)[
    #example("3.3", title: "Two positions at the same height", solution: [
      After 2 seconds the angle is $60 degree$, giving $(1/2,sqrt(3)/2)$. After 4 seconds it is $120 degree$. Reflect the first point in the vertical axis to get $(-1/2,sqrt(3)/2)$. The two sines agree. The cosines have opposite signs.
    ])[Find the coordinates of the beam after 2 and 4 seconds. What has changed?]
  ]

  #block(breakable: false)[
    #activity([3.3])[At a certain instant the spot has horizontal coordinate $-4/5$. Find both possible values of the sine. What extra observation would let you choose between them?]
  ]

  #pagebreak(weak:true)
  #h3[Reading the signs]

  The axes divide the plane into four quadrants, numbered anticlockwise from the upper right. In the diagram the ordered signs refer to $(cos theta,sin theta)$. You can reconstruct them by asking two questions. Is the point to the left or right of O? Is it above or below O?

  #frame((l,t,p)=>{
    for (x,y,id,signs) in ((0.46,0.5,[I],[$(+,+)$]),(-0.46,0.5,[II],[$(-,+)$]),(-0.46,-0.41,[III],[$(-,-)$]),(0.46,-0.41,[IV],[$(+,-)$])) {
      t(x - 0.07,y+0.12,id)
      t(x - 0.23,y - 0.07,signs)
    }
    for (x,y) in ((1,0),(0,1),(-1,0),(0,-1)) {p(x,y)}
  })

  Points on the axes belong to no quadrant. Read their coordinates directly. For instance $P(pi)=(-1,0)$ gives $cos pi=-1$ and $sin pi=0$. No triangle is needed.

  #block(breakable: false)[
    #example("3.4", title: "A point below the horizontal", solution: [
      The positive cosine puts the point on the right, hence in quadrant IV. Its vertical coordinate is $-sqrt(1-25/169)=-12/13$. The diagram determines which square root to use.
    ])[The terminal point lies below the horizontal axis and $cos theta=5/13$. Find the sine and identify the quadrant.]
  ]

  #block(breakable: false)[
    #activity([3.4])[Given $sin theta=-8/17$ and a terminal point in quadrant III, find $cos theta$. Then explain why a reported value $cos phi=1.02$ cannot describe another real angle.]
  ]

  #pagebreak(weak:true)
  #h2[Tangent on the unit circle]

  Draw the line through O and $P(x,y)$. Start at O and move to P. The signed change in height is $y$ and the signed horizontal change is $x$. Recall the slope formula from Unit 1.

  #definition("Tangent as a slope")[
    When $x!=0$, the tangent is the slope of the line through O and P,
    $ tan theta=y/x=(sin theta)/(cos theta). $
    The tangent is positive in quadrants I and III and negative in II and IV.
  ]

  #frame((l,t,p)=>{
    l(-1.1,0.825,1.1,-0.825)
    l(-0.8,0,-0.8,0.6,col:rust,dash:true)
    l(0.8,0,0.8,-0.6,col:rust,dash:true)
    p(-0.8,0.6)
    p(0.8,-0.6)
    t(-0.93,0.88,[P])
    t(0.73,-0.79,[Q])
    t(-0.21,-0.09,[O])
  })

  #block(breakable: false)[
    #example("3.5", title: "Opposite points on one line", solution: [
      A half-turn changes both signs, so $Q=(4/5,-3/5)$. At P the slope is $(3/5)/(-4/5)=-3/4$. At Q it is $(-3/5)/(4/5)=-3/4$. A half-turn reverses the ray but leaves its line unchanged.
    ])[In the diagram $P=(-4/5,3/5)$. Find the opposite point Q and compare the tangents of the two angles.]
  ]

  #block(breakable: false)[
    #activity([3.5])[A terminal point is $(-5/13,-12/13)$. Find the slope and the point reached after another half-turn. What happens to the slope if instead you reflect the original point in the horizontal axis?]
  ]

  #pagebreak(weak:true)
  #h3[Vertical lines and possible slopes]

  At the top and bottom of the circle the line through O is vertical. The quotient would require division by zero. Starting with $pi/2$ and adding any integer number of half-turns lists every excluded angle.

  #panel([Domain and range of tangent])[
    The domain consists of all real $theta$ except $theta=pi/2+k pi$ for $k in ZZ$. The range is all of $RR$.
  ]

  To see why every real number $m$ occurs, draw the line $y=m x$. It cuts the circle twice. Substituting into $x^2+y^2=1$ gives $(1+m^2)x^2=1$, so $x=plus.minus 1/sqrt(1+m^2)$. Both choices are non-zero. The slope at either intersection is exactly $m$.

  #block(breakable: false)[
    #example("3.6", title: "Zero or undefined?", solution: [
      At $pi$ the point is $(-1,0)$ and the slope is $0/(-1)=0$. At $3 pi/2$ the point is $(0,-1)$ and $-1/0$ is undefined. A horizontal line has zero slope. A vertical line has no real slope.
    ])[Compare the tangent at $pi$ and at $3 pi/2$.]
  ]

  #block(breakable: false)[
    #activity([3.6])[Find both terminal points for which $tan theta=2$. Which one corresponds to an angle between $pi$ and $3 pi/2$?]
  ]

  #pagebreak(weak:true)
  #h2[Reference angles and exact values]

  The table in Section 2 contained just three acute angles. We can use each row at four different positions on the circle. The trick is to separate the size of each coordinate from its sign.

  #definition("Reference angle")[
    For a terminal ray off the axes, its *reference angle* is the acute angle between that ray and the nearest direction along the horizontal axis. For a point on an axis, read its coordinates directly.
  ]

  #frame((l,t,p)=>{
    let a=calc.sqrt(3)/2
    for i in (-1,1) {
      for j in (-1,1) {
        l(0,0,i*a,j*0.5)
        l(i*a,0,i*a,j*0.5,col:rust,dash:true)
        p(i*a,j*0.5)
        t(i*0.55 - 0.11,j*0.15+0.06,[$alpha$])
      }
    }
    t(0.86,0.75,[$30 degree$])
    t(-1.18,0.75,[$150 degree$])
    t(-1.18,-0.57,[$210 degree$])
    t(0.86,-0.57,[$330 degree$])
  })

  All four triangles have the same leg lengths. Each marked angle $alpha$ is $30 degree$. Begin at $(sqrt(3)/2,1/2)$. Reflecting in the vertical axis changes the sign of the first coordinate, reflecting in the horizontal axis changes the second, and a half-turn changes both.

  #block(breakable: false)[
    #example("3.7", title: "Working from the negative horizontal ray", solution: [
      The terminal ray is $180 degree-150 degree=30 degree$ above the westward ray. The point lies in quadrant II, so $cos 150 degree=-sqrt(3)/2$ and $sin 150 degree=1/2$. Their quotient in the order sine over cosine is $-1/sqrt(3)=-sqrt(3)/3$.
    ])[Find the sine, cosine and tangent of $150 degree$ without using a calculator.]
  ]

  #block(breakable: false)[
    #activity([3.7])[Find all three ratios at $210 degree$ and $330 degree$. Which coordinates agree? Explain why the tangents have opposite signs.]
  ]

  #pagebreak(weak:true)
  #h3[Choosing the correct angle in radians]

  First move the angle into one revolution by adding or subtracting whole turns. Call the result $u$, where $0<=u<2 pi$. Find the distance in angle from the terminal ray to the horizontal axis. When the ray lies to the left of O, use $pi$ as your landmark.

  #align(center,table(columns:3,align:center,stroke:0.45pt+ink,inset:5pt,
    table.header([*Quadrant*],[*Reduced angle*],[*Reference angle*]),
    [I],[$0<u<pi/2$],[$u$],
    [II],[$pi/2<u<pi$],[$pi-u$],
    [III],[$pi<u<3 pi/2$],[$u-pi$],
    [IV],[$3 pi/2<u<2 pi$],[$2 pi-u$]))

  #block(breakable: false)[
    #example("3.8", title: "A clockwise turn", solution: [
      Add $2 pi$ to get $4 pi/3$. In quadrant III the reference angle is $4 pi/3-pi=pi/3$. Both coordinates are negative. Hence the sine is $-sqrt(3)/2$ and the cosine is $-1/2$. As a check, a clockwise turn of $120 degree$ ends below the horizontal axis.
    ])[Evaluate $sin(-2 pi/3)$ and $cos(-2 pi/3)$.]
  ]

  #block(breakable: false)[
    #activity([3.8])[Find the terminal point and tangent for $-7 pi/4$. Then find the same quantities for $-3 pi/4$. What geometric operation connects the two points?]
  ]

  #h3[Reducing large rotations]

  Keep a common denominator when removing full turns. For example, if an angle is written in sixths of $pi$, a full turn accounts for twelve such sixths. Reducing by a half-turn instead will preserve a defined tangent but reverse both coordinates.

  #block(breakable: false)[
    #example("3.9", title: "More than two revolutions", solution: [
      Remove $24 pi/6$ to leave $5 pi/6$. The reference angle is $pi/6$ in quadrant II. Thus $P(29 pi/6)=(-sqrt(3)/2,1/2)$ and the tangent is $-sqrt(3)/3$.
    ])[Find $P(29 pi/6)$ and its tangent.]
  ]

  #block(breakable: false)[
    #activity([3.9])[Find the sine, cosine and tangent at $17 pi/4$ and $19 pi/2$. At which step can you stop using reference angles?]
  ]

  #h2[Reciprocal trigonometric functions]

  Suppose the horizontal reach of a sloping cable is known and you need the cable length. In Section 2 we divided the reach by the cosine. Equivalently we could multiply by the reciprocal of the cosine. This multiplier has its own name.

  #definition("Secant, cosecant and cotangent")[
    At a terminal point $(x,y)=(cos theta,sin theta)$, define
    $ sec theta=1/(cos theta)=1/x, quad csc theta=1/(sin theta)=1/y, $
    $ cot theta=(cos theta)/(sin theta)=x/y. $
    Each expression requires its own denominator to be non-zero. Read $sec$, $csc$ and $cot$ as secant, cosecant and cotangent.
  ]

  #block(breakable: false)[
    #example("3.10", title: "A cable length multiplier", solution: [
      Since $sec 60 degree=1/(1/2)=2$, the length is $7 times 2=14$ m. The rise is $7 tan 60 degree=7 sqrt(3)$ m. Multiplying the rise by $csc 60 degree=2/sqrt(3)$ returns 14 m.
    ])[A straight cable makes an angle of $60 degree$ with the horizontal. Its horizontal reach is 7 m. Find its length using secant, then check using cosecant and the rise.]
  ]

  #block(breakable: false)[
    #activity([3.10])[At a certain angle the terminal point is $(-3/5,4/5)$. Find secant, cosecant and cotangent. Check the last result by multiplying it by the tangent.]
  ]

  #pagebreak(weak:true)
  #h3[Checking the denominators]

  At the top of the circle the tangent is undefined. Does that mean the cotangent is undefined too? Work from the coordinates before deciding. At $(0,1)$, the quotient $x/y$ is $0/1=0$.

  #align(center,table(columns:3,stroke:0.45pt+ink,inset:5pt,
    table.header([*Function*],[*Required*],[*Excluded angles, $k in ZZ$*]),
    [Tangent and secant],[$x!=0$],[$pi/2+k pi$],
    [Cotangent and cosecant],[$y!=0$],[$k pi$]))

  Where both $x$ and $y$ are non-zero, $cot theta=1/(tan theta)$. The quotient $x/y$ also covers the vertical axis, where the reciprocal expression cannot be evaluated. Since $abs(x)<=1$ and $abs(y)<=1$, every defined secant or cosecant has absolute value at least 1.

  #block(breakable: false)[
    #example("3.11", title: "A point on the negative horizontal axis", solution: [
      Read the point $(-1,0)$. Cosine is $-1$, sine is 0, tangent is 0 and secant is $-1$. Cosecant and cotangent both require division by the vertical coordinate 0, so neither is defined.
    ])[Which of the six functions are defined at $pi$?]
  ]

  #block(breakable: false)[
    #activity([3.11])[Repeat the test at $-pi/2$. A student claims that secant can equal 0 whenever cosine vanishes. Explain the error.]
  ]

  #pagebreak(weak:true)
  #h3[Reciprocal or inverse?]

  An angle is not uniquely determined by its sine. For example, $pi/6$ and $5 pi/6$ have the same sine. To return one answer, $arcsin$ chooses the angle in $[-pi/2,pi/2]$. Similarly $arccos$ chooses its answer in $[0,pi]$.

  #frame((l,t,p)=>{
    let a=calc.sqrt(3)/2
    l(-a,0.5,a,0.5,col:rust,dash:true)
    for i in (-1,1) {
      l(0,0,i*a,0.5)
      p(i*a,0.5)
    }
    t(-1.24,0.79,[$5 pi/6$])
    t(0.91,0.79,[$pi/6$])
    t(0.1,0.73,[$y=1/2$])
    t(-0.2,-0.06,[O])
  })

  The dashed line picks out both points with height $1/2$. Only the point on the right can be reached by a turn between a clockwise quarter turn and an anticlockwise quarter turn from the positive horizontal ray.

  When you press the inverse sine key you supply a ratio and ask for an angle. When you calculate a cosecant you supply an angle and take the reciprocal of its sine. Use the notation $arcsin$ for the inverse function to keep these two operations distinct.

  #block(breakable: false)[
    #example("3.12", title: "Interpreting a superscript", solution: [
      The first asks for the principal angle whose sine is $1/2$, giving $pi/6$ rad. The second takes the reciprocal of $1/2$, giving 2. The third reflects the point for $pi/6$ in the horizontal axis, giving sine $-1/2$.
    ])[Compare $arcsin(1/2)$, $(sin(pi/6))^(-1)$ and $sin(-pi/6)$.]
  ]

  #block(breakable: false)[
    #activity([3.12])[Evaluate $arccos(1/2)$, $sec(pi/3)$ and $cos(-pi/3)$. Which result is an angle? Why is $arccos(2)$ impossible over the real numbers even though $sec(pi/3)=2$?]
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  A turn of $theta$ radians from the positive horizontal ray gives a point $P(theta)=(x,y)$ on $x^2+y^2=1$. Every real angle gives exactly one such point. The coordinates are signed, even though the lengths in a reference triangle are positive.

  #align(center,table(columns:3,inset:5pt,stroke:0.45pt+ink,
    table.header([*Function*],[*Value at P*],[*Condition*]),
    [Cosine],[$x$],[All angles],
    [Sine],[$y$],[All angles],
    [Tangent],[$y/x$],[$x!=0$],
    [Secant],[$1/x$],[$x!=0$],
    [Cosecant],[$1/y$],[$y!=0$],
    [Cotangent],[$x/y$],[$y!=0$]))

  Sine and cosine each take all values from $-1$ to 1 inclusive. Tangent takes every real value but is undefined on the vertical axis. To find exact values, remove full turns, sketch the terminal ray and identify the reference angle. Give each coordinate the sign its position requires. On an axis, read the point directly.

  #h2(numbered:false)[Exercises for Section 3]

  Work without a calculator. Give exact answers and explain any undefined values.

  #block(breakable: false)[
    #prompt([3.1])[Which of $(7/25,24/25)$, $(-0.6,0.8)$ and $(1/2,1/2)$ lie on the unit circle? For each remaining point say whether it lies inside or outside.]
  ]

  #block(breakable: false)[
    #prompt([3.2])[A ray from O passes through $(-8,15)$. Find its intersection with the unit circle and use it to evaluate sine, cosine and tangent.]
  ]

  #block(breakable: false)[
    #prompt([3.3])[Given $cos theta=-12/13$ and $tan theta>0$, locate the quadrant and find $sin theta$ and $tan theta$.]
  ]

  #block(breakable: false)[
    #prompt([3.4])[Find the terminal points for $-5 pi/6$, $11 pi/4$ and $765 degree$. Which two points are reflections of each other in the vertical axis?]
  ]

  #pagebreak(weak:true)
  #block(breakable: false)[
    #prompt([3.5])[Evaluate $tan(13 pi/3)$, $sin(-11 pi/6)$ and $cos(9 pi/2)$. Show the rotation removed in each case.]
  ]

  #block(breakable: false)[
    #prompt([3.6])[Find all six functions at $5 pi/4$. Which values stay unchanged if you add $pi$ to this angle?]
  ]

  #block(breakable: false)[
    #prompt([3.7])[A student writes $cot theta=1/(tan theta)$ for every angle at which cotangent exists. Give a counterexample and state the exact condition for both sides to exist.]
  ]

  #block(breakable: false)[
    #prompt([3.8])[Explain why $arcsin(sin(5 pi/6))$ is not $5 pi/6$. Evaluate the expression and compare it with $csc(5 pi/6)$.]
  ]

  #h3(numbered:false)[Tracking the harbour light]

  The circular wall has radius 30 m. The beam starts pointing east at time $t=0$ and rotates anticlockwise at a constant rate of one turn every 12 seconds. Use metres for the coordinates of the spot, with the lamp at the origin.

  #block(breakable: false)[
    #prompt([3.9])[Find the rotation in radians after $t$ seconds. Write the coordinates of the spot as functions of time. Find the positions after 4 and 8 seconds and the straight-line distance between them.]
  ]

  #block(breakable: false)[
    #prompt([3.10])[During $0<=t<12$, when is the spot exactly 15 m north of the east–west line through the lamp? Give the two horizontal coordinates. Could a sensor measuring only the northward coordinate distinguish these positions from a single reading?]
  ]

  #panel([Looking ahead])[
    Keep the light turning and record only its northward coordinate. At 0, 3, 6, 9 and 12 seconds the readings are 0, 30, 0, $-30$ and 0 metres. Imagine plotting time horizontally and each reading vertically. Where would the graph be steepest? Section 4 follows this motion through successive revolutions.
  ]

]
