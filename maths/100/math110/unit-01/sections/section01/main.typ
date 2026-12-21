#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let blue = rgb("#225B94")
#let orange = rgb("#AD4917")
#let data(n, ..cells) = align(center, table(columns:n, align:center, stroke:none,
  inset:5pt, fill:(x,y)=>if y==0 or x==0 {rgb("#e4eff9")}, ..cells.pos()))

// Identical scales in all three panels. Time runs from 0 to 3.2 s.
#let plot(h) = block(width:42mm,height:44mm,{
  let point(t,s) = ((5+10*t)*1mm,(35-3*s)*1mm)
  let segment(a,b,pen) = place(top+left,line(start:a,end:b,stroke:pen))
  let label(t,s,c) = place(top+left,dx:point(t,s).at(0),dy:point(t,s).at(1),text(size:8pt,c))
  segment(point(0,11),point(0,0),0.5pt)
  segment(point(0,0),point(3.5,0),0.5pt)
  for i in range(32) {
    let x=i/10
    segment(point(x,x*x),point(x+0.1,(x+0.1)*(x+0.1)),1.2pt+blue)
  }
  segment(point(2-4/(4+h),0),point(3,8+h),0.9pt+orange)
  for x in (2,2+h) {
    segment(point(x,0),point(x,x*x),(paint:gray,thickness:0.5pt,dash:"dotted"))
    place(top+left,dx:point(x,0).at(0) - 0.85mm,dy:point(x,x*x).at(1) - 0.85mm,circle(radius:0.85mm,fill:orange))
  }
  label(-0.45,11,[$s$])
  label(3.45,-0.2,[$t$])
  label(1.85,-0.2,[2])
  label(0.8,-1.7,[$h=#h$ s])
})
#let disk(n) = block(width:40mm,height:41mm,{
  let p(i) = ((20+16*calc.cos(360deg*i/n))*1mm,(18+16*calc.sin(360deg*i/n))*1mm)
  place(top+left,dx:4mm,dy:2mm,circle(radius:16mm,stroke:0.8pt+blue))
  place(top+left,polygon(..range(n).map(p),fill:rgb("#d7e9f8"),stroke:0.7pt+blue))
  place(top+left,polygon((20mm,18mm),p(0),p(1),stroke:0.7pt+orange,fill:rgb("#ffe5c9")))
  place(top+left,dy:35mm,block(width:40mm,align(center,[$n=#n$])))
})

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[The Mathematical Study of Change]
  #h2[Quantities and variation]

  Suppose that an engineer gives you a rule for the trolley in the photographs. At time $t$ seconds its position in metres is
  $ s(t)=t^2, quad 0 <= t <= 4. $
  The clock starts at zero. A mark on the rail serves as the origin, and positions increase to the right. The time $t$ is the *independent variable*. Once you choose a time, the rule determines the *dependent variable* $s$. The rule also gives positions between photographs. For instance, $s(1.5)=2.25$. This is a prediction of the model.

  #definition("Increments")[
    For an input that changes from $a$ to $b$, write
    $ Delta x=b-a, quad Delta y=f(b)-f(a). $
    Read $Delta y$ as “delta y”, the change in $y$. Always subtract the starting value from the final value.
  ]

  The change in the original units is often called the *absolute change*. We keep its sign. Its magnitude is $abs(Delta y)$. To compare changes on different scales, divide by the starting value. For a positive starting value, the *relative change* is $Delta y / f(a)$. Multiply by 100 to express it as a percentage.

  #example("1.1",title:"Two readings of a tank",solution:[
    The change is $60-80=-20$ litres. Its magnitude is 20 litres. Relative to the initial volume the change is $-20/80=-0.25$, a decrease of 25%.
  ])[A tank contains 80 litres at noon and 60 litres at 13:00. Describe the change in litres and as a percentage.]

  #activity([1.1])[The tank is refilled to 80 litres. Find the percentage increase. Why does it differ from 25%? Can you calculate a percentage increase from an empty tank?]

  #pagebreak(weak:true)
  #h2[Average rates of change]

  A second tank loses 20 litres in ten minutes. Both tanks lose the same amount, yet the second empties more rapidly on average. Expressing both losses per minute gives a fair comparison.

  #definition("Average rate of change")[
    If $a$ and $b$ are distinct inputs, the average rate of change of $f$ between them is the *difference quotient*
    $ (Delta y)/(Delta x)=(f(b)-f(a))/(b-a). $
    Its units are output units per input unit.
  ]

  For the first tank the rate is $-20/60=-1/3$ litre per minute. For the second it is $-20/10=-2$ litres per minute. The second loses water six times as fast on average. Either flow might vary during the measurement.

  #example("1.2",title:"Growth over unequal intervals",solution:[
    During the first three days the rate is $(18-12)/3=2$ cm per day. For the next six days it is $(24-18)/6=1$ cm per day. Over all nine days we obtain $(24-12)/9=4/3$ cm per day. The slower rate applies for twice as long, so it has twice the weight.
  ])[A shoot measures 12 cm on day 0, 18 cm on day 3 and 24 cm on day 9. Compare the growth rates for the two stages and the whole period.]

  On a graph, the points $(a,f(a))$ and $(b,f(b))$ determine a straight line called a *secant*. Its vertical rise is $Delta y$ and its horizontal run is $Delta x$. Thus the average rate is precisely the slope of the secant.

  #activity([1.2])[Plot the three measurements of the shoot. Join the first point to the last. At day 3, what height does this secant predict? Explain why the observed point lies above the line.]

  #pagebreak(weak:true)
  #h2[The problem of instantaneous change]

  The position of a trolley tells you where it is. Its *displacement* tells you how far and in which direction its position has changed. Its *average velocity* is displacement divided by elapsed time. A trolley can roll away and come back, giving zero displacement despite travelling a considerable distance.

  #example("1.3",title:"Returning to the starting mark",solution:[
    The displacements are $7-2=5$ m and $2-7=-5$ m. The trolley travels 10 m in total. Its average velocity is $(2-2)/4=0$ m/s, while its average speed is $10/4=2.5$ m/s.
  ])[A trolley rolls from the 2 m mark to the 7 m mark and straight back in four seconds. Find its average velocity and average speed.]

  Return to the original model $s(t)=t^2$. We want the velocity at $t=2$. Write the other observation time as $2+h$. Here $h$ is a signed time increment. Choosing $h=-0.5$ gives an observation half a second earlier. Reversing both subtractions preserves the quotient.

  #data(5,[$h$ (s)],[$2+h$ (s)],[$s(2+h)$ (m)],[$Delta s$ (m)],[$Delta s/h$ (m/s)],
    [$-1$],[1],[1],[$-3$],[3],
    [$-0.5$],[1.5],[2.25],[$-1.75$],[3.5],
    [$-0.1$],[1.9],[3.61],[$-0.39$],[3.9],
    [0.1],[2.1],[4.41],[0.41],[4.1],
    [0.5],[2.5],[6.25],[2.25],[4.5],
    [1],[3],[9],[5],[5])

  Read the first three rows downwards and the last three upwards. In each case the second observation moves towards the photograph at two seconds.

  #activity([1.3])[Calculate the two missing estimates for $h=-0.01$ and $h=0.01$. Predict the speedometer reading. What would go wrong if you inserted a row for $h=0$?]

  #pagebreak(weak:true)
  #h3[From a secant to a tangent]

  Keep one point fixed at $(2,4)$. Follow the other point along the blue curve. The orange secant turns as the second point moves. The axes show time in seconds and position in metres.

  #align(center,grid(columns:3,plot(1),plot(0.5),plot(0.2)))

  The three slopes are 5, 4.5 and 4.2 metres per second. The drawings suggest a limiting direction. Algebra lets us investigate every allowed non-zero increment in one calculation.

  #example("1.4",title:"How close is close enough?",solution:[
    Since $s(2)=4$, the average velocity in metres per second is
    $ ((2+h)^2-4)/h = (4h+h^2)/h = 4+h quad (h != 0). $
    Its distance from 4 is $abs((4+h)-4)=abs(h)$. Any increment with $0<abs(h)<0.05$ seconds works. For example, an observation 0.03 seconds earlier gives 3.97 m/s.
  ])[How small must the time step be to make the error in the estimate of 4 m/s strictly less than 0.05 m/s?]

  At $h=0$ the original quotient is $0/0$, which is undefined. Cancelling $h$ was legitimate precisely because the observations were distinct. The simplified expression tells us that the slopes approach 4 from either side. We call 4 m/s the *instantaneous velocity* at two seconds.

  The line through $(2,4)$ with this limiting slope is the *tangent*. Its equation is $s-4=4(t-2)$. It gives a simple local model of the curved graph.

  #activity([1.4])[Use the tangent to estimate the position at 2.1 s and 2.01 s. Compare each estimate with the model. By what factor does the error shrink?]

  #pagebreak(weak:true)
  #h2[Approximation and limiting processes]

  How could you estimate the area of a circular pond from its radius if you had forgotten the formula? Draw a square with its corners on the circle. Its area gives a lower estimate. Add a vertex halfway along each arc and join the eight vertices in order. The new polygon covers more of the pond.

  #align(center,grid(columns:3,disk(4),disk(8),disk(16)))

  Take the radius as one unit. Join the centre to every vertex. The highlighted triangle is one of $n$ identical triangles. Its two radial sides have length 1 and the angle between them is $360 degree/n$. Taking one radial side as the base gives a perpendicular height of $sin(360 degree/n)$.

  #example("1.5",title:"Measuring with triangles",solution:[
    Each triangle has area $1/2 sin(360 degree/n)$. Hence
    $ A_n=n/2 sin(360 degree/n). $
    The square gives $A_4=2$. The octagon gives $A_8=4 sin(45 degree)=2 sqrt(2) approx 2.8284$ square units.
  ])[Find the areas of the inscribed square and regular octagon.]

  #data(6,[$n$],[4],[8],[16],[32],[64],
    [$A_n$],[2.0000],[2.8284],[3.0615],[3.1214],[3.1365])

  Each doubling replaces one straight edge by two shorter edges along the inside of the curved boundary. There is always a small region left over. Even a thousand-sided polygon has straight edges.

  #activity([1.5])[Set your calculator to degrees. Find $A_128$ to four decimal places. A student says that the first four decimals must now be correct for the disk. What information would you need to justify that claim?]

  #pagebreak(weak:true)
  #h3[Trapping the area between two estimates]

  A lower estimate tells us which way the error goes. To control its size, draw a regular polygon outside the circle, with each side touching the circle at its midpoint. Denote its area by $B_n$ and the area of the disk by $D$.

  #align(center,block(width:82mm,height:40mm,{
    let r=16mm
    let outer=r/calc.cos(22.5deg)
    let point(a,d)= (34mm+d*calc.cos(a),19mm+d*calc.sin(a))
    place(top+left,polygon(..range(8).map(i=>point(22.5deg+i*45deg,outer)),stroke:0.8pt+orange))
    place(top+left,dx:18mm,dy:3mm,circle(radius:r,stroke:0.9pt+blue))
    place(top+left,polygon(point(0deg,0mm),point(0deg,r),point(-22.5deg,outer),fill:rgb("#ffe5c9"),stroke:0.8pt+orange))
    place(top+left,dx:41mm,dy:20mm,text(size:9pt)[1])
    place(top+left,dx:52mm,dy:13mm,text(size:9pt)[half a side])
    place(top+left,dx:26mm,dy:17mm,text(size:9pt)[$O$])
  }))

  Draw a radius to the midpoint of one side and join the centre to an adjacent vertex. The resulting right triangle has angle $180 degree/n$ at the centre and adjacent side 1. Its opposite side is half a polygon side, so the full side is $2 tan(180 degree/n)$. Each of the $n$ triangles with this base has height 1. Therefore
  $ B_n=n tan(180 degree/n), quad A_n < D < B_n. $

  #example("1.6",title:"Certifying a decimal place",solution:[
    With $n=64$, rounding the lower bound down and the upper bound up gives
    $ 3.1365 < D < 3.1442. $
    Every number in this interval rounds to 3.14 to two decimal places. The interval is too wide to settle the third decimal place.
  ])[What can two 64-sided polygons tell us about the area?]

  Why should the gap disappear? Put $theta=180 degree/n$. The double-angle identity gives $A_n=n sin theta cos theta$. Dividing by $B_n$ gives $A_n/B_n=cos^2 theta$. Thus
  $ B_n-A_n=B_n sin^2 theta. $
  Starting with the outer square and doubling the number of sides cuts off corners, so $B_n <= 4$. As $theta$ approaches zero, $sin theta$ approaches zero. The gap is at most $4 sin^2 theta$, which also approaches zero. This argument uses the behaviour of sine near zero, which we will study later.

  #activity([1.6])[For $n=8$, calculate both bounds. Is 3.1 guaranteed to be the correctly rounded area to one decimal place? Explain using the endpoints.]

  #pagebreak(weak:true)
  #h2[The central idea of calculus]

  In the trolley problem a time step shrinks. In the polygon problem the number of sides grows. In both investigations a quantity comes as close as we wish to a fixed value and stays close under further refinement. We call that value a *limit*.

  #data(3,[Question],[What changes?],[What approaches a limit?],
    [Velocity at 2 s],[$h$ approaches 0],[Secant slope approaches 4],
    [Area of a unit disk],[$n$ grows],[Polygon area approaches $pi$])

  The area of the unit disk is the familiar number $pi$. No finite inscribed polygon fills the disk. Equally, no non-zero $h$ makes $4+h$ equal to 4. A process can determine an exact answer even when every individual estimate misses it.

  #example("1.7",title:"Recovering displacement from velocity",solution:[
    On the first second the velocity lies between 0 and 2 m/s. On the second it lies between 2 and 4 m/s. Multiplying each bound by one second and adding gives a lower estimate of $0+2=2$ m and an upper estimate of $2+4=6$ m.
  ])[Suppose the velocity is $v(t)=2t$ metres per second. Bound the displacement from 0 to 2 seconds using two one-second intervals.]

  #activity([1.7])[Repeat the calculation with four half-second intervals. Compare the gap with the earlier gap and check your bounds against $s(2)-s(0)$ for $s(t)=t^2$.]

  In a velocity–time graph each product of velocity and duration is the area of a rectangle. Adding more, thinner rectangles is the starting point of *integration*. For this example the graph forms a triangle of base 2 s and height 4 m/s. Its area is $1/2 times 2 times 4=4$ metres.

  *Differentiation* looks locally at position to recover velocity. *Integration* accumulates velocity over an interval to recover displacement. If the trolley starts at the 10 m mark, the same velocity gives the same displacement, but its final position is 14 m.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  #panel([Three questions to ask about change])[
    + *How much?* Subtract the initial value from the final value. Divide by the initial value for a relative change when the baseline is positive.
    + *How fast on average?* Divide the change in output by the non-zero change in input. Read the units and the slope of the secant.
    + *How fast at an instant?* Investigate the slopes for nearby inputs. If they approach a common finite value, it gives the tangent slope.
  ]

  A numerical pattern can suggest a limit. To justify a proposed value, look for a way to control the error. For the trolley we found an exact expression for the error. For the disk we put the unknown area between two known quantities.

  #h2(numbered:false)[Exercises for Section 1]

  Give units where appropriate. Keep exact values until the last step.

  #prompt([1.1])[A reservoir falls from 250 to 200 litres in 20 minutes. Find the signed change, relative change and average rate. What percentage increase would restore the initial volume?]

  #prompt([1.2])[A runner goes from the 30 m mark to the 90 m mark and back to the 50 m mark in 25 seconds. Find the displacement, distance, average velocity and average speed.]

  #prompt([1.3])[For $f(x)=x^2+1$, find the slope and equation of the secant through the points with inputs 1 and 4. Compare its prediction at 2 with $f(2)$.]

  #prompt([1.4])[A particle has position $p(t)=3t^2-t$ metres at time $t$ seconds. Simplify the difference quotient at $t=1$. Predict the instantaneous velocity. How small must $abs(h)$ be for an error below 0.03 m/s?]

  #prompt([1.5])[A disk has radius 3 cm. Use regular hexagons inside and outside it to bound its area. Explain the scale factor.]

  #prompt([1.6])[A trolley follows $q(t)=t^2+sin(2 pi t)$ metres. Angles are in radians. Check every photograph in the introduction. Compare its average velocity on $[2,2.25]$ with that of $s(t)=t^2$. What do the photographs leave uncertain?]
]
