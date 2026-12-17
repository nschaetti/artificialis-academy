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
#let frame(draw) = align(center,block(breakable:false,width:94mm,height:68mm,{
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
#import "../section04/graphs.typ" as curves

// Trace inverse graphs parametrically as (ratio, angle), including endpoints.
#let inverse-graph(kind) = align(center,block(breakable:false,width:115mm,height:58mm,{
  let tangent=kind=="tan"
  let cosine=kind=="cos"
  let h=calc.pi/2
  let limit=if tangent {calc.atan(5)/1rad} else {h}
  let X(x)=61+x*(if tangent {9} else {43})
  let Y(y)=26 - 20*(y/h - (if cosine {1} else {0}))
  let levels=if cosine {((0,[0]),(h,[$pi/2$]),(2*h,[$pi$]))} else {((-h,[$-pi/2$]),(0,[0]),(h,[$pi/2$]))}
  for (a,label) in levels {
    edge(14,Y(a),108,Y(a),col:if tangent and a!=0 {rust} else {rgb("#92aaa2")},dash:tangent and a!=0)
    place(top+left,dx:0mm,dy:Y(a)*1mm - 2mm,block(width:12mm,align(right,text(size:9pt,label))))
  }
  for x in (if tangent {(-5,-3,-1,0,1,3,5)} else {(-1,-0.5,0,0.5,1)}) {
    edge(X(x),3,X(x),49,col:if x==0 {rgb("#78928a")} else {rgb("#dce8e4")})
    place(top+left,dx:X(x)*1mm - 5mm,dy:51mm,block(width:10mm,align(center,text(size:9pt,str(x)))))
  }
  mark(111,50,[$u$])
  let pt(i)={
    let a=(i/120 - 1)*limit+if cosine {h} else {0}
    let x=if tangent {calc.tan(a*1rad)} else if cosine {curves.cs(a)} else {curves.sn(a)}
    (X(x)*1mm,Y(a)*1mm)
  }
  for i in range(240) {seg(pt(i),pt(i+1))}
  if not tangent {
    for i in (0,240) {
      let (x,y)=pt(i)
      place(top+left,dx:x - 1mm,dy:y - 1mm,circle(radius:1mm,fill:ink))
    }
  }
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[#show regex("Inverse Functions and Trigonometric Equations"): it => context text(size:calc.min(17pt,text.size),it)
    Inverse Functions and Trigonometric Equations]

  A harbour recorder has lost its time stamps. One entry says that the light spot was 15 metres north of the east–west line through the lamp. The wall has radius 30 m. The beam starts pointing east and turns anticlockwise once every 12 seconds. Can you recover the time of the reading?

  #h2[The need for inverse trigonometric functions]

  In Section 4 the northward coordinate was $N(t)=30 sin(pi t/6)$. Put $x=pi t/6$. The reading gives $sin x=1/2$. In radian mode the inverse sine key returns about 0.524, or $pi/6$ exactly. This puts the beam at $t=1$ second. Look for another possible position.

  #frame((l,t,p)=>{
    let a=calc.sqrt(3)/2
    l(-1.23,0.5,1.23,0.5,col:rust,dash:true)
    for i in (-1,1) {
      l(0,0,i*a,0.5)
      p(i*a,0.5)
    }
    t(-1.17,0.8,[5 s])
    t(0.91,0.8,[1 s])
    t(0.07,0.72,[$y=1/2$])
    t(-0.18,-0.05,[O])
  })

  At $t=5$ seconds the beam has angle $5 pi/6$ and the same northward coordinate. After another revolution both positions recur. A function is *one-to-one* if different inputs always give different outputs. Sine fails this test, as do cosine and tangent on their full domains.

  #block(breakable: false)[
    #example("6.1", title: "One extra observation", solution: [
      At 1 second the beam is moving towards the top of the circle, so the height is increasing. At 5 seconds it is moving down towards the westward point. Only 5 seconds fits both readings in the first revolution.
    ])[The recorder also says the spot was moving south. Which time in the first revolution fits both observations?]
  ]

  #block(breakable: false)[
    #activity([6.1])[Suppose instead that the spot was east of the lamp. List all possible times in the first 30 seconds. Could the east–west observation alone identify the revolution?]
  ]

  #h3[Choosing one answer consistently]

  Recall the horizontal line test from Unit 1. If a horizontal line meets a graph twice, reflecting that graph in $y=x$ would produce two outputs for the same input. We can avoid this by keeping just a portion of the original graph.

  #{
    let h=curves.halfturn/2
    curves.plot(-2*h,2*h,-1.2,1.2,curves.both.slice(0,5),(-1,0,1),
      ((-2*h,-h,curves.sn,rust),(-h,h,curves.sn,ink),(h,2*h,curves.sn,rust)),
      dots:((-h,-1),(h,1)))
  }

  Follow only the green part of the sine curve. Every height from $-1$ to 1 occurs exactly once. We retain all possible sine values while giving each value a unique angle.

  #definition("Principal value")[
    A *principal value* is the angle selected by an inverse function on its chosen interval. For arcsine that interval is $[-pi/2,pi/2]$. Solving the original equation may require other angles as well.
  ]

  #block(breakable: false)[
    #example("6.2", title: "A valid restriction that misses some outputs", solution: [
      Yes, sine is strictly increasing there. Its outputs cover only $[0,1]$, so this choice could not recover an angle from a negative sine. The standard interval extends down to $-pi/2$ to accommodate those values.
    ])[Could we define an inverse for sine by keeping only $[0,pi/2]$?]
  ]

  #block(breakable: false)[
    #activity([6.2])[Why is $[0,pi]$ unsuitable for inverting sine but suitable for cosine? Give a pair of angles to support your answer.]
  ]

  #pagebreak(weak:true)
  #h2[Arcsine, arccosine and arctangent]

  On each of the next three graphs the horizontal input $u$ is a ratio and the vertical output is an angle in radians. Swapping these roles reflects the selected part of the original graph in $y=x$ when both axes use the same scale.

  #h3[Arcsine]

  #definition("Arcsine")[
    For $-1<=u<=1$, $arcsin u$ is the unique angle $x$ in $[-pi/2,pi/2]$ satisfying $sin x=u$.
  ]

  #inverse-graph("sin")

  The graph rises from $(-1,-pi/2)$ to $(1,pi/2)$ and passes through the origin. Both endpoints belong to it. The point $(pi/6,1/2)$ on the restricted sine graph becomes $(1/2,pi/6)$ here.

  #block(breakable: false)[
    #example("6.3", title: "Reading the inverse in two directions", solution: [
      The first expression returns $-3/5$ because the inner angle was selected to have that sine. For the second, $sin(7 pi/6)=-1/2$. The angle in the principal interval with this sine is $-pi/6$. The original angle was outside that interval.
    ])[Compare $sin(arcsin(-3/5))$ with $arcsin(sin(7 pi/6))$.]
  ]

  #block(breakable: false)[
    #activity([6.3])[Find $arcsin(-sqrt(2)/2)$ exactly. Estimate $arcsin(0.73)$ to three decimal places in radians. What happens if you enter 1.03 instead?]
  ]

  #pagebreak(weak:true)
  #h3[Arccosine]

  Cosine is even. Keeping an interval centred on zero would retain duplicate values. Instead follow the upper semicircle from the rightmost point to the leftmost point. The horizontal coordinate decreases throughout this journey.

  #definition("Arccosine")[
    For $-1<=u<=1$, $arccos u$ is the unique angle $x$ in $[0,pi]$ satisfying $cos x=u$.
  ]

  #inverse-graph("cos")

  The left endpoint is $(-1,pi)$, and the right endpoint is $(1,0)$. A negative input produces an obtuse angle or the straight angle $pi$. In particular $arccos 0=pi/2$, the height where this graph crosses the vertical axis.

  #block(breakable: false)[
    #example("6.4", title: "A negative input and a negative angle", solution: [
      The first angle must lie in the upper half of the circle with horizontal coordinate $-1/2$, so it is $2 pi/3$. In the second expression the cosine is positive, $1/2$. Its principal angle is $pi/3$. A negative angle cannot be the output of arccosine.
    ])[Evaluate $arccos(-1/2)$ and $arccos(cos(-pi/3))$.]
  ]

  #block(breakable: false)[
    #activity([6.4])[Find $arccos(cos(5 pi/4))$ exactly. A calculator displays 2.214 when asked for $arccos(-0.6)$. Which mode is it in? Find the corresponding angle in degrees to one decimal place.]
  ]

  #pagebreak(weak:true)
  #h3[Arctangent]

  The central branch of tangent from Section 4 increases from arbitrarily negative to arbitrarily positive values. Every finite slope occurs once on this branch. Neither vertical direction is allowed.

  #definition("Arctangent")[
    For any real $u$, $arctan u$ is the unique angle $x$ in $(-pi/2,pi/2)$ satisfying $tan x=u$.
  ]

  #inverse-graph("tan")

  The dashed lines at $plus.minus pi/2$ are horizontal asymptotes. The graph approaches them as the magnitude of the input increases. No finite input reaches either line.

  #block(breakable: false)[
    #example("6.5", title: "Which way does a slope point?", solution: [
      The slope is $-3/4$. Its principal angle is about $-0.644$ rad, pointing into quadrant IV. The given point lies in quadrant II. Add a half-turn to get $pi+arctan(-3/4) approx 2.498$ rad. Opposite rays have the same slope.
    ])[A ray passes through $(-4,3)$. Why does $arctan(-3/4)$ give the wrong direction for this ray? Find its angle in $[0,2 pi)$.]
  ]

  #block(breakable: false)[
    #activity([6.5])[Evaluate $arctan(tan(3 pi/4))$ and $tan(arctan 7)$. A ray passes through $(0,-2)$. Can its direction be recovered by dividing its coordinates?]
  ]

  #panel([Which operation comes first?])[
    A function applied to its inverse returns every allowed input. An inverse applied to the original function returns the original angle only when that angle lies in the selected principal interval.
  ]

  #pagebreak(weak:true)
  #h2[Elementary trigonometric equations]

  From now on the question is often to find *all* the angles that meet a condition. Write down the requested interval before touching the calculator. A bracket includes an endpoint and a parenthesis excludes it. On $[0,2 pi)$ we keep 0 and leave out $2 pi$. On $[0,2 pi]$ both are possible answers.

  #h3[Sine as a height]

  Solve $sin x=-1/2$ on $[0,2 pi)$. The principal angle is $-pi/6$, outside our interval. Adding one full turn gives $11 pi/6$. On the circle a second point at the same height lies in quadrant III. It has angle $pi+pi/6=7 pi/6$.

  #{
    let h=curves.halfturn
    curves.plot(0,2*h,-1.2,1.2,curves.cycle,(-1,0,1),((0,2*h,curves.sn,ink),),guide:-0.5,dots:((7*h/6,-0.5),(11*h/6,-0.5)))
  }

  In the graph the dashed line is $y=-1/2$. The two intersections confirm that we have accounted for every crossing. The reference angle gives their exact positions.

  #block(breakable: false)[
    #example("6.6", title: "A line that just touches the curve", solution: [
      Isolating sine gives $sin x=-1$. The bottom of the unit circle is the only point at that height. It gives $x=3 pi/2$. Reflecting the point in the vertical axis leaves it unchanged.
    ])[Solve $2 sin x+2=0$ on $[0,2 pi)$. Why is there only one solution?]
  ]

  #block(breakable: false)[
    #activity([6.6])[Solve $sin x=sqrt(3)/2$ on $[0,2 pi)$. Then list the zeros of sine on $[0,2 pi]$ and on $[0,2 pi)$. Why do the counts differ?]
  ]

  #pagebreak(weak:true)
  #h3[Cosine as a horizontal coordinate]

  An equation $cos x=c$ asks where the vertical line with horizontal coordinate $c$ meets the circle. Except at the two extreme positions, a line that meets the circle cuts it twice. Reflection in the horizontal axis relates the two points.

  #frame((l,t,p)=>{
    let b=calc.sqrt(3)/2
    l(-0.5,-1.11,-0.5,1.11,col:rust,dash:true)
    for s in (-1,1) {
      l(0,0,-0.5,s*b)
      p(-0.5,s*b)
    }
    t(-1.03,1.05,[$2 pi/3$])
    t(-1.04,-0.84,[$4 pi/3$])
    t(-0.47,0.19,[$-1/2$])
    t(0.05,-0.07,[O])
  })

  #block(breakable: false)[
    #example("6.7", title: "Which interval contains the answers?", solution: [
      Arccosine gives $2 pi/3$. Reflection gives $-2 pi/3$, or $4 pi/3$ after adding a turn. The first list is $2 pi/3,4 pi/3$ and the second is $-2 pi/3,2 pi/3$. Both describe the two points in the diagram.
    ])[Solve $cos x=-1/2$ first on $[0,2 pi)$ and then on $[-pi,pi]$.]
  ]

  #block(breakable: false)[
    #activity([6.7])[Solve $2 cos x=sqrt(2)$ on $[-pi,pi]$. Then explain why $2 cos x=3$ has no real solution on any interval.]
  ]

  #pagebreak(weak:true)
  #h3[Tangent as a slope]

  A line of given slope through the origin meets the unit circle at opposite ends of a diameter. When the angle increases by $pi$, the point changes to its opposite but the slope is unchanged. This is why a single arctangent value can generate both answers in one full turn.

  #block(breakable: false)[
    #example("6.8", title: "A negative slope", solution: [
      The principal value is $-pi/3$. Add $pi$ to obtain $2 pi/3$ and add $pi$ again to obtain $5 pi/3$. Both points have non-zero horizontal coordinates. Another step would leave the interval.
    ])[Solve $tan x=-sqrt(3)$ for $0<=x<2 pi$.]
  ]

  #{
    let h=curves.halfturn
    let a=calc.atan(4)/1rad
    let tn(x)=curves.sn(x)/curves.cs(x)
    curves.plot(0,2*h,-4,4,curves.cycle,(-4,-2,0,2,4),
      ((0,a,tn,ink),(h - a,h+a,tn,ink),(2*h - a,2*h,tn,ink)),
      poles:(h/2,3*h/2),guide:-calc.sqrt(3),
      dots:((2*h/3,-calc.sqrt(3)),(5*h/3,-calc.sqrt(3))))
  }

  Each marked point is on the green curve. The dashed horizontal also crosses the two vertical guides, but those crossings are not solutions.

  #block(breakable: false)[
    #activity([6.8])[Solve $tan x=1$ on $[-pi,pi]$. A friend also lists $pi/2$ because the graph passes from large positive values to large negative ones. Explain why this is wrong.]
  ]

  #panel([Checking an approximate solution])[
    To solve $cos x=0.2$ in one turn, keep $a=arccos(0.2)$ in calculator memory. The two answers are $a$ and $2 pi-a$, or approximately 1.369 and 4.914 radians. Round only after finding both. Substitute into cosine, not into the inverse function.
  ]

  #pagebreak(weak:true)
  #h2[General solutions]

  A single revolution gives a finite picture. Imagine copying this picture along the angle axis in both directions. A *general solution* must give every answer, including negative angles and angles reached after many revolutions. The integer $k$ counts how many periods we shift.

  #h3[Two families for sine and cosine]

  Let $a=arcsin c$ for $-1<=c<=1$. The point at $a$ gives one solution. Reflect it in the vertical axis to obtain a second at $pi-a$. Every point with the given height has now been counted. Whole turns supply all the remaining angles.

  #definition("General sine and cosine solutions")[
    For $-1<=c<=1$ and $k in ZZ$, the solutions of $sin x=c$ are
    $ x=a+2k pi quad "or" quad x=pi-a+2k pi, quad a=arcsin c. $
    For $cos x=c$, reflect in the horizontal axis instead,
    $ x=b+2k pi quad "or" quad x=-b+2k pi, quad b=arccos c. $
  ]

  In each family $k$ runs independently over all integers. When $c=1$ or $c=-1$ the two families give the same set, so write it just once. When $c=0$, the two families can be combined using a spacing of $pi$.

  #block(breakable: false)[
    #example("6.9", title: "A negative principal value", solution: [
      Take $a=-pi/6$. The families are $-pi/6+2k pi$ and $7 pi/6+2k pi$. The first contributes $-pi/6$ with $k=0$. In the second take $k=-1$ to obtain $-5 pi/6$. All other choices lie outside the interval.
    ])[Give every solution of $sin x=-1/2$. Which answers lie in $[-pi,pi]$?]
  ]

  #block(breakable: false)[
    #activity([6.9])[Write all solutions of $cos x=-sqrt(3)/2$. Then simplify the general solutions of $cos x=-1$ and $sin x=0$ to one family each.]
  ]

  #pagebreak(weak:true)
  #h3[One family for tangent]

  #definition("General tangent solution")[
    For any real $c$, the solutions of $tan x=c$ are
    $ x=arctan c+k pi, quad k in ZZ. $
  ]

  The horizontal line at height $c$ cuts each increasing tangent branch exactly once. Adding $pi$ moves to the corresponding point on the next branch. If you work in degrees, add $180 degree$ for tangent and $360 degree$ for full turns in the sine and cosine families.

  #block(breakable: false)[
    #example("6.10", title: "Restricting the integer parameter", solution: [
      Begin with $x=-pi/4+k pi$. To impose the interval, write
      $ -2 pi<=-pi/4+k pi<pi. $
      Add $pi/4$ and divide by $pi$ to obtain $-7/4<=k<5/4$. Thus $k=-1,0,1$, giving $-5 pi/4,-pi/4,3 pi/4$.
    ])[Find every solution of $tan x=-1$ on $[-2 pi,pi)$.]
  ]

  #block(breakable: false)[
    #activity([6.10])[Solve $tan x=sqrt(3)$ in degrees for $-180 degree<=x<=540 degree$. State the general solution first. What would go missing if you added only full turns?]
  ]

  #panel([How do you know the list is complete?])[
    For sine and cosine, find every intersection on the circle before adding whole turns. For tangent, include every branch that meets the interval. Finally check whether a boundary is included. Substitution can confirm individual answers but cannot reveal an answer you forgot to list.
  ]

  #pagebreak(weak:true)
  #h2[More complex trigonometric equations]

  A sensor may record a shifted cosine, a squared height or a combination of two coordinates. Each case suggests a different first step. Before choosing one, record the interval for the unknown and any points where the equation is undefined.

  #h3[Changing the argument]

  If a function contains $2x$ or $3x-pi/4$, give the whole angle a name. Change the endpoints of the interval at the same time. As $x$ runs over one revolution, $2x$ runs over two. Restricting the new angle to a single revolution would miss half the answers.

  #block(breakable: false)[
    #example("6.11", title: "Two cycles in one interval", solution: [
      Set $u=2x-pi/6$. Then $-pi/6<=u<23 pi/6$. In that interval the sine reaches $1/2$ at
      $ u=pi/6, quad 5 pi/6, quad 13 pi/6, quad 17 pi/6. $
      Add $pi/6$ to each value and divide by 2. This gives
      $ x=pi/6, quad pi/2, quad 7 pi/6, quad 3 pi/2. $
      The first two answers repeat after $pi$, the period of the transformed function.
    ])[Solve $sin(2x-pi/6)=1/2$ for $0<=x<2 pi$.]
  ]

  #{
    let h=curves.halfturn
    curves.plot(0,2*h,-1.2,1.2,curves.cycle,(-1,0,1),
      ((0,2*h,x=>curves.sn(2*x - h/6),ink),),guide:0.5,
      dots:((h/6,0.5),(h/2,0.5),(7*h/6,0.5),(3*h/2,0.5)))
  }

  #block(breakable: false)[
    #activity([6.11])[Solve $cos(3x)=0$ for $0<=x<=pi$. Show the interval used for the new variable. Check whether either endpoint is a solution.]
  ]

  #pagebreak(weak:true)
  #h3[Turning a trigonometric equation into a quadratic]

  In Unit 1 you learned to treat a repeated expression as a single input. Here the repeated expression may be $sin x$ or $cos x$. After solving for its value, remember that a real coordinate of a unit-circle point cannot lie outside $[-1,1]$.

  #block(breakable: false)[
    #example("6.12", title: "Two algebraic roots, three angles", solution: [
      Let $v=cos x$. The quadratic becomes
      $ 2v^2-v-1=(2v+1)(v-1)=0. $
      Thus $v=-1/2$ or $v=1$. Both are allowed. The first gives $2 pi/3$ and $4 pi/3$, while the second gives only 0 on this interval. The full list is $0,2 pi/3,4 pi/3$.
    ])[Solve $2 cos^2 x-cos x-1=0$ on $[0,2 pi)$.]
  ]

  #block(breakable: false)[
    #activity([6.12])[Solve $2 sin^2 x-5 sin x+2=0$ on $[0,2 pi)$. Explain why one root of the quadratic gives no angle.]
  ]

  #pagebreak(weak:true)
  #h3[Using an identity before factoring]

  Suppose both sine and cosine occur. Look for a square that you can replace using the circle equation, or for a double angle that hides a common factor. Rewriting an expression by an identity preserves its value on the domain of that identity.

  #block(breakable: false)[
    #example("6.13", title: "Keeping the zero factor", solution: [
      Replace the double angle and move all terms to one side,
      $ 2 sin x cos x-sin x=sin x(2 cos x-1)=0. $
      Thus $sin x=0$ or $cos x=1/2$. Combining the lists gives $0,pi/3,pi,5 pi/3$. Dividing by $sin x$ at the outset would discard 0 and $pi$.
    ])[Solve $sin(2x)=sin x$ on $[0,2 pi)$.]
  ]

  #{
    let h=curves.halfturn
    let b=calc.sqrt(3)/2
    curves.plot(0,2*h,-1.2,1.2,curves.cycle,(-1,0,1),
      ((0,2*h,x=>curves.sn(2*x),ink),(0,2*h,curves.sn,rust)),
      dots:((0,0),(h/3,b),(h,0),(5*h/3,-b)))
  }

  The green curve is $y=sin(2x)$ and the orange curve is $y=sin x$. The two intersections on the horizontal axis are precisely the ones that division would lose. The curves meet again at $2 pi$, outside the requested half-open interval.

  #block(breakable: false)[
    #activity([6.13])[Solve $cos(2x)=sin x$ on $[0,2 pi)$. Which form of the double-angle identity leads directly to a quadratic in sine?]
  ]

  #pagebreak(weak:true)
  #h3[Checking exclusions and extra candidates]

  Two steps deserve particular attention. Multiplying by a denominator can hide a forbidden input. Squaring both sides removes information about signs. In each case check the candidates in the original equation.

  #block(breakable: false)[
    #example("6.14", title: "A missing point on a curve", solution: [
      The denominator excludes 0 and $pi$ on this interval. At every remaining input $sin(2x)=2 sin x cos x$ allows cancellation. The equation therefore holds throughout $(0,pi) union (pi,2 pi)$. There are infinitely many solutions even within this single turn.
    ])[Solve $(sin(2x))/(sin x)=2 cos x$ on $[0,2 pi)$.]
  ]

  #block(breakable: false)[
    #activity([6.14])[Solve $(cos^2 x)/(1-sin x)=1$ on $[0,2 pi)$. State the excluded angle before multiplying by the denominator.]
  ]

  #block(breakable: false)[
    #example("6.15", title: "Squaring a radical equation", solution: [
      The left side is non-negative, so we need $cos x>=0$. Squaring gives $cos^2 x=1/2$. Its four candidates are $pi/4,3 pi/4,5 pi/4,7 pi/4$. Only the first and last have non-negative cosine. At both, the original sides equal $sqrt(2)/2$.
    ])[Solve $sqrt(1-cos^2 x)=cos x$ on $[0,2 pi)$.]
  ]

  #block(breakable: false)[
    #activity([6.15])[Solve $sin x=cos x$ on $[0,2 pi)$ by squaring and checking. Then solve it by division. Why is division by cosine safe in this particular equation?]
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  An inverse trigonometric function selects one angle. An equation asks for all angles that satisfy it in a specified domain. Keep those two tasks separate.

  #align(center,table(columns:3,stroke:0.45pt+ink,inset:5pt,
    table.header([*Function*],[*Input*],[*Principal output*]),
    [$arcsin$],[$[-1,1]$],[$[-pi/2,pi/2]$],
    [$arccos$],[$[-1,1]$],[$[0,pi]$],
    [$arctan$],[$RR$],[$(-pi/2,pi/2)$]))

  For each allowed value $c$, take $k in ZZ$. Use the principal values $a=arcsin c$, $b=arccos c$ and $d=arctan c$ where they exist.

  #panel([All real solutions])[
    $ sin x=c quad &=> quad x=a+2k pi " or " x=pi-a+2k pi, \
      cos x=c quad &=> quad x=plus.minus b+2k pi, \
      tan x=c quad &=> quad x=d+k pi. $
  ]

  Remove duplicates and enforce the interval. For a transformed angle change the interval as well as the variable. Factor before dividing by a possible zero. After squaring, reject candidates that fail the original equation.

  #h2(numbered:false)[Exercises for Section 6]

  Use radians unless otherwise stated. Give exact solutions except where an approximation is requested.

  #block(breakable: false)[
    #prompt([6.1])[Evaluate $arcsin(sin(4 pi/3))$, $arccos(cos(-5 pi/6))$ and $arctan(tan(7 pi/6))$. Justify each choice of interval.]
  ]

  #block(breakable: false)[
    #prompt([6.2])[A calculator gives $arccos(0.35) approx 1.213$. Find all solutions of $cos x=0.35$ on $[0,2 pi)$ to three decimal places. Why is the second answer absent from the display?]
  ]

  #block(breakable: false)[
    #prompt([6.3])[Solve $2 sin x=-sqrt(2)$ on $[-pi,2 pi]$. Mark every answer on a sketch of the sine curve.]
  ]

  #pagebreak(weak:true)
  #block(breakable: false)[
    #prompt([6.4])[Write the general solution of $tan x=-1/sqrt(3)$. List every solution in $[-2 pi,2 pi)$.]
  ]

  #block(breakable: false)[
    #prompt([6.5])[Solve $2 cos(2x+pi/3)=1$ for $0<=x<2 pi$. Give the transformed interval and check the boundary at zero.]
  ]

  #block(breakable: false)[
    #prompt([6.6])[Solve $2 sin^2 x-3 sin x+1=0$ on $[0,2 pi)$. Why do the two algebraic roots contribute different numbers of solutions?]
  ]

  #block(breakable: false)[
    #prompt([6.7])[Solve $sin(2x)+cos x=0$ on $[0,2 pi)$. Identify the solutions lost by dividing immediately by $cos x$.]
  ]

  #block(breakable: false)[
    #prompt([6.8])[Solve $sqrt(1-sin^2 x)=-cos x$ on $[0,2 pi)$. A student squares both sides and concludes that every input works. Explain and correct the argument.]
  ]

  #h3(numbered:false)[Restoring the time stamps]

  The harbour recorder from the opening problem uses $N(t)=30 sin(pi t/6)$ in metres. Assume a steady anticlockwise rotation and a recording interval $0<=t<30$ seconds.

  #block(breakable: false)[
    #prompt([6.9])[List every time when $N(t)=15$. Mark the readings for which the spot is moving south. Explain how this extra information reduces the set of possibilities.]
  ]

  #block(breakable: false)[
    #prompt([6.10])[A damaged time stamp can be narrowed down to the first revolution. A log shows $N(t)=18$ m and a second reading 0.1 seconds later that is smaller. Find $t$ to the nearest hundredth of a second. Check that the second reading really is smaller.]
  ]

]
