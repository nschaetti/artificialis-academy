#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "../section02/graph.typ": graph

#let trip = ((0,0),(2,120),(5,240),(6,240),(10,0))
#let boat-plot(join: false) = graph((0,10,1),(0,240,60),[Time (min)],[Position (m)],height: 46mm,(path,dot,label)=>{
  if join { path(trip) }
  for p in trip { dot(..p) }
})

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Variation and Rates of Change]

  Back at the lake, you row straight out from the jetty, pause at a buoy and return by the same route. Your friend looks at the first and last entries in the log and says, “In ten minutes your position changed by zero metres.” You have just rowed 480 metres. How can both statements be true?

  We shall use two records of the trip. One tells us where the boat is. The other tells us how far it has travelled. Decide which record you would use to estimate how fast you rowed.

  #h2[Understanding variation]

  Use the jetty as the origin and take the direction towards the buoy as positive. Let $p(t)$ be the boat's position in metres, with $t$ measured in minutes from departure. The clock and the position sensor give these pairs of readings.

  #align(center)[#data-table(columns:(1.5fr,1fr,1fr,1fr,1fr,1fr),
    [$t$ (min)],[0],[2],[5],[6],[10],
    [$p(t)$ (m)],[0],[120],[240],[240],[0],
  )]

  #boat-plot()

  Look at the first two rises. Each adds 120 metres to the position. Which takes longer? The horizontal gaps contain just as much information as the vertical ones.

  #block(breakable: false)[
    #definition("Change in a quantity")[
      When an input moves from $x_1$ to $x_2$, the corresponding output moves from $y_1=f(x_1)$ to $y_2=f(x_2)$. Write
      $ Delta x=x_2-x_1, quad Delta y=y_2-y_1. $
      The Greek letter $Delta$ means “change in” here. Subtract the starting value from the finishing value in both calculations.
    ]
  ]

  #block(breakable: false)[
    #example("7.1", title: "Reading along two axes", solution: [
      From minute 2 to minute 5, $Delta t=5-2=3$ minutes and $Delta p=240-120=120$ metres. From minute 6 to minute 10, $Delta t=4$ minutes and $Delta p=0-240=-240$ metres. The minus sign indicates motion back towards the jetty overall.
    ])[Find the changes in time and position from minute 2 to minute 5 and from minute 6 to minute 10. Interpret the sign of each position change.]
  ]

  #block(breakable: false)[
    #activity([7.1])[Cover the opening description of the trip. Using just the table, find the change in position between minutes 5 and 6. Describe two different ways the boat could have moved during that minute. What extra information does the opening description give?]
  ]

  #h3[Comparing changes against a starting value]

  Two rowing clubs each recruit 12 new members. One starts with 24 members and the other with 120. Imagine arranging each club for a photograph. At which club would the extra row of 12 people make a greater difference to the size of the group?

  #block(breakable: false)[
    #definition("Absolute and relative change")[
      An *absolute change* is expressed in the original units. We report $Delta y$ with its sign and use $abs(Delta y)$ when only the size is wanted. For a positive starting value $y_1$, the *relative change* is
      $ (Delta y)/y_1=(y_2-y_1)/y_1. $
      Multiply this fraction by 100 to express it as a percentage. A zero starting value gives no percentage change by this rule.
    ]
  ]

  #block(breakable: false)[
    #example("7.2", title: "Twelve extra members", solution: [
      The smaller club grows by $12/24=0.5$, or 50%. The larger grows by $12/120=0.1$, or 10%. If the smaller club then loses 12 members, its starting size for that change is 36. The fall is $12/36=1/3$, about 33.3%.
    ])[Compare the two increases. What percentage fall would return the smaller club to its original size?]
  ]

  #block(breakable: false)[
    #activity([7.2])[The boat moves from 120 m to 240 m and later from 240 m back to 120 m. Give the signed and percentage changes for each leg. Why can you give only the change in metres for the first move from the jetty to 120 m?]
  ]

  #h2[Average rates of change]

  In the first two minutes the boat gains 120 metres. The next 120 metres take three minutes. Share each gain equally among the minutes in its own interval. The resulting numbers, 60 and 40, allow a comparison even though the intervals have different lengths.

  #block(breakable: false)[
    #definition("Average rate of change")[
      For $x_1<x_2$, the average rate of change of $f$ over the interval from $x_1$ to $x_2$ is
      $ (Delta y)/(Delta x)=(f(x_2)-f(x_1))/(x_2-x_1). $
      Its units are output units per input unit. It is the constant rate that would produce the observed change over the same interval.
    ]
  ]

  #block(breakable: false)[
    #example("7.3", title: "Growth between observations", solution: [
      The height gain is $29-17=12$ cm in $9-4=5$ days. The average growth rate is $12/5=2.4$ cm per day. This gives the same total gain as five daily increases of 2.4 cm. We would need more observations to describe individual days.
    ])[A plant is 17 cm tall on day 4 and 29 cm tall on day 9. Find its average growth rate. What does the result tell us about day 6?]
  ]

  #block(breakable: false)[
    #activity([7.3])[Tea cools from 84 °C to 66 °C in 6 minutes and then to 54 °C over the next 8 minutes. Find both average rates and the rate over all 14 minutes. In which interval is the fall per minute greater?]
  ]

  #h3[Average speed and average velocity]

  A distance counter adds every metre travelled, even on the return journey. A position sensor records a decrease as you come back. Here are the two records for the trip, assuming no extra turns.

  #align(center)[#data-table(columns:(1.9fr,1fr,1fr,1fr,1fr,1fr),
    [Time (min)],[0],[2],[5],[6],[10],
    [Position (m)],[0],[120],[240],[240],[0],
    [Distance (m)],[0],[120],[240],[240],[480],
  )]

  In straight-line motion, *average velocity* is the signed change in position divided by elapsed time. *Average speed* is the total distance travelled divided by elapsed time. A pause contributes time to both calculations.

  #block(breakable: false)[
    #example("7.4", title: "Back at the jetty", solution: [
      On the return, average velocity is $(0-240)/4=-60$ m/min and average speed is $240/4=60$ m/min. Over the whole trip the position change is zero, so average velocity is zero. Average speed is $480/10=48$ m/min, or $48/60=0.8$ m/s. Both accounts in the opening paragraph are correct.
    ])[Compare average speed and average velocity on the return from minute 6 and on the complete trip. Convert the overall speed to metres per second.]
  ]

  #block(breakable: false)[
    #activity([7.4])[For the outward journey a friend averages 60 and 40 to get 50 m/min. Use the times to explain the error. Find the correct average and show how it follows from the two separate speeds.]
  ]

  #h2[Slope and secant lines]

  Place a ruler through two points $P$ and $Q$ on a graph. The straight line through them is called a *secant line*. To move from $P$ to $Q$, first move horizontally by the run $Delta x$, then vertically by the rise $Delta y$. A downward move gives a negative rise.

  #graph((0,4,1),(0,16,4),[$x$],[$y=x^2$],height:55mm,(path,dot,label)=>{
    path(range(81).map(i=>(i/20,(i/20)*(i/20))))
    path(((0.75,0),(4,13)),dashed:true)
    path(((1,1),(3,1)))
    path(((3,1),(3,9)))
    dot(1,1)
    dot(3,9)
    label(1,1,[P],offset:(-4mm,-3mm))
    label(3,9,[Q],offset:(-4mm,-4mm))
    label(2,1,[2],offset:(0mm,-3mm))
    label(3,5,[8],offset:(4mm,0mm))
  })

  #block(breakable: false)[
    #example("7.5", title: "From a triangle to an equation", solution: [
      The run is $3-1=2$ and the rise is $9-1=8$. The slope is $8/2=4$, the average rate of change of $x^2$ from 1 to 3. From P, a horizontal change of $x-1$ produces a rise of $4(x-1)$. Hence $y-1=4(x-1)$, or $y=4x-3$.
    ])[Find the slope and equation of the dashed secant through $P=(1,1)$ and $Q=(3,9)$.]
  ]

  #block(breakable: false)[
    #activity([7.5])[At $x=2$ find the height on the secant and on the curve. Which lies higher, and by how much? Now compute the slope from Q back to P. Why is it unchanged?]
  ]

  #h3[Reading the sign of a slope]

  Join each pair of consecutive boat readings by a straight segment. This gives a possible model with constant velocity on each leg. The dots are observations. The segments supply assumptions about the times between them.

  #boat-plot(join: true)

  #block(breakable: false)[
    #example("7.6", title: "Three signs on one journey", solution: [
      Reading from left to right gives slopes $120/2=60$, $120/3=40$, $0/1=0$ and $-240/4=-60$ in metres per minute. The first and last legs have equal steepness in opposite directions. Over minutes 2 to 10 the secant slope is $(0-120)/8=-15$ m/min. It describes the net change across three segments.
    ])[Find the four segment slopes. Compare them with the secant slope over minutes 2 to 10.]
  ]

  #block(breakable: false)[
    #activity([7.6])[Write the rule for the segment from minute 2 to minute 5 using the point $(2,120)$. Estimate the position at minute 4. Would stretching the printed graph vertically change your estimate or the slope in m/min?]
  ]

  #h2[Constant and variable rates of change]

  A motion sensor follows two small trolleys on parallel tracks. During the first four seconds the model for trolley A is $A(t)=1+3t$ and the model for trolley B is $B(t)=t^2$. Positions are measured in metres. Before calculating, predict which trolley will cover more ground in the last second.

  #align(center)[#data-table(columns:(1.5fr,1fr,1fr,1fr,1fr,1fr),
    [$t$ (s)],[0],[1],[2],[3],[4],
    [$A(t)$ (m)],[1],[4],[7],[10],[13],
    [$B(t)$ (m)],[0],[1],[4],[9],[16],
  )]

  #block(breakable: false)[
    #example("7.7", title: "Equal time steps", solution: [
      A gains 3 m on each step. B gains 1, 3, 5 and 7 m respectively. Each step lasts one second, so the same numbers give the rates in m/s. During the second interval the rates agree. In the last second B covers 4 m more than A.
    ])[Find both sets of one-second average rates. Over which one-second interval do the rates agree?]
  ]

  The constant differences for A recall an arithmetic sequence. The formula tells us something stronger than the table does. For *any* two times $u<v$ in the model,
  $ (A(v)-A(u))/(v-u)=((1+3v)-(1+3u))/(v-u)=(3(v-u))/(v-u)=3. $
  For any affine rule $f(x)=m x+b$, the intercept $b$ cancels in exactly this way. Every secant has slope $m$.

  #block(breakable: false)[
    #activity([7.7])[Raise the sensor's reference reading by adding 5 to both position formulas. Recalculate each rate from 0.5 s to 2.5 s. Explain why neither rate depends on the added constant.]
  ]

  #h3[Moving the interval along a curve]

  What replaces the constant slope when the rule is quadratic? Take the two times $u<v$ again. Factor the difference of two squares before dividing.
  $ (B(v)-B(u))/(v-u)=(v^2-u^2)/(v-u)=((v-u)(v+u))/(v-u)=u+v. $
  The average rate depends on the sum of the endpoint times. It is twice their midpoint. Two intervals of different lengths can therefore have the same average rate.

  #block(breakable: false)[
    #example("7.8", title: "Same length or same midpoint?", solution: [
      From 0 to 2 the rate is $0+2=2$ m/s. From 2 to 4 it is $2+4=6$ m/s. Sliding the interval changes the rate. From 1 to 3 and from 0 to 4 the two rates are both 4 m/s. These intervals share the midpoint 2.
    ])[Compare the rates for B over two successive two-second intervals. Then compare the middle two seconds with the full four seconds.]
  ]

  #block(breakable: false)[
    #activity([7.8])[Find two distinct intervals in the model with average rate 5 m/s. Can an interval of length 4 seconds give that rate? Explain without trying a long list of values.]
  ]

  #h2[From average to instantaneous change]

  Freeze a video of trolley B at exactly 2 seconds. Its position is 4 m. What would a speed display show at that instant? Dividing 4 m by 2 s gives 2 m/s, the average since the start. The trolley has been speeding up, so that average includes slower motion.

  Imagine using a second frame just after the frozen one. If the frames are $h$ seconds apart, the average rate between them is
  $ (B(2+h)-B(2))/h=((2+h)^2-4)/h=(4h+h^2)/h=4+h $
  for $0<h<=2$. We can also use a frame just before the chosen one. From $2-h$ to 2 the rate is $(2-h)+2=4-h$.

  #align(center)[#data-table(columns:(1fr,1.5fr,1.5fr),
    [Gap $h$ (s)],[Before (m/s)],[After (m/s)],
    [1],[3],[5],
    [0.5],[3.5],[4.5],
    [0.1],[3.9],[4.1],
    [0.01],[3.99],[4.01],
  )]

  #block(breakable: false)[
    #example("7.9", title: "What would the display show?", solution: [
      With a gap of 0.01 s the two averages differ from 4 m/s by only 0.01 m/s. Halving the gap halves each discrepancy. Both sides suggest an instantaneous speed of 4 m/s. At a gap of zero the original quotient would be $0/0$, so it cannot give a reading directly.
    ])[Estimate the speed at 2 seconds from the table. Why keep a non-zero gap in every calculation?]
  ]

  #block(breakable: false)[
    #activity([7.9])[Move the frozen frame to $t=3$. Use gaps of 0.2 and 0.02 seconds on each side. Predict the instantaneous speed and compare it with the average since the start.]
  ]

  #h3[Watching a secant turn]

  Keep P fixed at $(2,4)$. In each panel the dashed line passes through P and another point Q on the curve. The axes use the same scales in both panels. Follow the direction of the line as Q moves closer to P.

  #let frame(h) = graph((0,4,1),(0,16,4),[$t$ (s)],[$h=#h$ s],width:43mm,height:50mm,(path,dot,label)=>{
    let m=4+h
    path(range(81).map(i=>(i/20,(i/20)*(i/20))))
    path(((2-4/m,0),(4,4+2*m)),dashed:true)
    dot(2,4)
    dot(2+h,(2+h)*(2+h))
    label(2,4,[P],offset:(3mm,3mm))
    label(2+h,(2+h)*(2+h),[Q],offset:(-4mm,-3mm))
  })
  #grid(columns:(1fr,1fr),frame(1.5),frame(0.5))

  #block(breakable: false)[
    #example("7.10", title: "Drawing the suggested direction", solution: [
      The two slopes are $4+1.5=5.5$ and $4+0.5=4.5$. The table suggests slope 4 at P. Draw a line through P that rises 4 m for every second of run. Its equation is $y-4=4(t-2)$, or $y=4t-4$. This line gives the *tangent direction* at P.
    ])[Calculate the two secant slopes and use the preceding table to sketch the direction they approach.]
  ]

  #graph((0,4,1),(0,16,4),[Time (s)],[Position (m)],height:39mm,(path,dot,label)=>{
    path(range(81).map(i=>(i/20,(i/20)*(i/20))))
    path(((1,0),(4,12)),dashed:true)
    dot(2,4)
    label(2,4,[P],offset:(-3mm,-4mm))
  })

  The tangent describes motion close to the chosen time. At $t=2.1$ it predicts 4.4 m, compared with $2.1^2=4.41$ m. At $t=4$ it predicts 12 m, a full 4 m below the curve. The quality of this approximation depends on how far we move from P.

  #block(breakable: false)[
    #activity([7.10])[At $t=1.9$ and $t=1.5$ compare the line prediction with the quadratic position. In which case is the absolute error smaller?]
  ]

  #h3[When two directions disagree]

  A graph can have a corner. At minute 6 of our straight-segment boat model, the horizontal segment meets a descending one. Try taking shorter and shorter time intervals on the two sides.

  #block(breakable: false)[
    #example("7.11", title: "An abrupt departure", solution: [
      Every interval ending at 6 and starting after 5 has slope zero. Every interval starting at 6 and ending before 10 has slope $-60$ m/min. Shrinking the intervals leaves the disagreement intact. This idealised graph gives no single tangent direction at the corner. A real boat takes time to accelerate.
    ])[Does the joined boat graph give one instantaneous velocity at minute 6?]
  ]

  #block(breakable: false)[
    #activity([7.11])[For $f(x)=abs(x)$, compare the slopes from $-h$ to 0 and from 0 to $h$ for $h>0$. What would you miss by using only the interval from $-h$ to $h$?]
  ]

  In MATH110 you will learn how limits make this idea precise and when a derivative exists. For now, compare both sides and remember that closer measurements may still be affected by rounding.

  #h2[Mathematical modelling with functions]

  Return to the hire desk. The owner gives you three receipts for the same type of boat. The hire times are exact. Can you estimate what a 45-minute trip will cost?

  #align(center)[#data-table(columns:(2fr,1fr,1fr,1fr),
    [Duration (min)],[20],[40],[60],
    [Charge (CHF)],[11],[17],[23],
  )]

  Start by naming the input and output, including units. Then use the pattern of changes to choose a possible family. Here each extra 20 minutes costs CHF 6. An affine rule allows a fixed charge as well as a time charge. A proportional rule would require doubling the duration to double the price, which fails between 20 and 40 minutes.

  #block(breakable: false)[
    #example("7.12", title: "Recovering a price rule", solution: [
      The first two receipts give $m=(17-11)/(40-20)=0.30$ CHF per minute. Using the first receipt, $11=0.30 times 20+b$, so $b=5$. The rule $C(t)=5+0.30t$ predicts $C(60)=23$, agreeing with the third receipt. The intercept represents a fixed fee of CHF 5 if this tariff applies from the start of a hire.
    ])[Fit $C(t)=b+m t$ to the first two receipts. Interpret both parameters and check the remaining receipt.]
  ]

  #block(breakable: false)[
    #activity([7.12])[A second firm quotes CHF 14 for 20 minutes and CHF 22 for 60 minutes. Assume an affine tariff. Find the rule and the duration at which the two firms charge the same amount. Which is cheaper at 40 minutes?]
  ]

  #h3[Testing a prediction]

  An estimate inside the span of the observations is an *interpolation*. Extending the model beyond that span is an *extrapolation*. Even a prediction inside the span depends on the rule we chose. Imagine the desk charges for every started block of 20 minutes.

  #block(breakable: false)[
    #example("7.13", title: "Two tariffs, three identical receipts", solution: [
      Both tariffs charge for one, two and three complete blocks at the observed times. At 45 minutes the affine model gives CHF 18.50. The block tariff charges for three blocks, giving CHF 23. At 90 minutes the predictions are CHF 32 and CHF 35. Only the 45-minute comparison is interpolation. A receipt for 45 minutes would distinguish these two rules.
    ])[Compare $C(t)=5+0.30t$ with a fee of CHF 5 plus CHF 6 per started 20-minute block. Predict each bill at 45 and 90 minutes. Which prediction goes outside the data?]
  ]

  #block(breakable: false)[
    #activity([7.13])[Find a time strictly between 20 and 60 minutes that would give no new evidence for choosing between the two tariffs. Then find a time in that range when the predictions differ by more than CHF 5. Explain the difference.]
  ]

  #h3[Checking where a model stops working]

  The hire desk also keeps a tank of fresh water. A pump starts with 90 litres in the tank and removes 6 litres each minute. Before using an equation, ask which values the equipment can actually produce.

  #block(breakable: false)[
    #example("7.14", title: "What happens after emptying?", solution: [
      During pumping $V(t)=90-6t$. Solving $90-6t=0$ gives 15 minutes. After that the tank stays empty, so use $V(t)=0$ for $t>=15$. Over minutes 10 to 20 the average rate is $(0-30)/10=-3$ litres per minute, even though the running pump removes 6 litres per minute.
    ])[Assume the pump stops when the tank empties and there is no refill. Model the first 20 minutes. Find the average rate of change from minute 10 to minute 20.]
  ]

  #block(breakable: false)[
    #activity([7.14])[Suppose a measurement at minute 12 gives 24 litres. Compare it with the prediction. Suggest two explanations and a further measurement that could help distinguish them.]
  ]

  #h2(numbered: false)[Summary of Section 7]

  Begin with two labelled points. Read the horizontal and vertical changes in the same order. Choose the calculation that answers the question.

  #align(center)[#data-table(columns:(1.3fr,1fr,1.5fr),
    [Question],[Calculation],[Interpretation],
    [How much?],[$y_2-y_1$],[Signed change in output units],
    [How large relative to the start?],[$(Delta y)/y_1$],[Fraction of a positive initial value],
    [How fast on average?],[$(Delta y)/(Delta x)$],[Secant slope in output units per input unit],
  )]

  All secants of an affine function have the same slope. For a curve, specify the interval. Short intervals on either side of a point can suggest a tangent direction. At a corner the directions disagree.

  A model needs a rule, a domain and assumptions. Check a prediction against a reading you did not use to choose the parameters. Ask what happens at the edge of the data and what physical or practical constraints apply.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 7]

  #block(breakable: false)[
    #prompt([7.1])[Lake visitors rise from 800 to 1000 on Saturday and fall to 800 on Sunday. Find the signed change and percentage change at each step. Explain why adding the percentages fails to give the overall percentage change.]
  ]

  #block(breakable: false)[
    #prompt([7.2])[A walker moves 900 m east in 12 minutes, rests 3 minutes and then moves 300 m west in 5 minutes. Take east as positive. Find the average velocity and average speed over the whole trip. Sketch position against time assuming steady motion on each walking leg.]
  ]

  #block(breakable: false)[
    #prompt([7.3])[The point $(2,7)$ lies on an affine graph whose rate is $-3$ units per unit of input. Find its rule and both intercepts. Find the average rate from $-1$ to 4 as a check.]
  ]

  #block(breakable: false)[
    #prompt([7.4])[For $f(x)=x^2-4x$ find the secant through the points at $x=1$ and $x=3$. Does its slope show that the function is constant on this interval? Use a third point to support your answer.]
  ]

  #block(breakable: false)[
    #prompt([7.5])[A trolley's position in metres at time $t$ seconds is $s(t)=t^2$ for $0<=t<=4$. Estimate its speed at $t=1$ using intervals of width 0.1 and 0.01 immediately before and after 1. Give the equation of the suggested tangent and use it to estimate $s(1.05)$. Check the error.]
  ]

  #block(breakable: false)[
    #prompt([7.6])[A greenhouse has 40 plants at week 0, 60 at week 2 and 90 at week 4. Compare average growth in plants per week with percentage growth over each two-week interval. Predict the week 6 count if the same percentage pattern continues. Is this interpolation?]
  ]

  #pagebreak(weak: true)
  #h2(numbered: false)[Unit synthesis]

  In the next four problems, decide first which inputs are allowed. As you draw a graph, ask whether a point between two readings has a meaning. When you calculate a rate, name the two quantities and give their units.

  #block(breakable: false)[
    #prompt([7.7])[A sensor reports only at whole seconds $n=0,1,2,3,4$. Its rule is $a_n=9-(n-2)^2$. Plot the readings and describe how the underlying curve is obtained from $y=x^2$. Give the domain and range of the recorded function. Find consecutive rates and the average rate over the full record. Can a reading of 8 determine the time?]
  ]

  #block(breakable: false)[
    #prompt([7.8])[A counter stores cumulative distance $D_n=n^2+2n$ metres at integer minutes $0<=n<=5$. Find the distances covered in successive minutes. Identify the sequence and use a sum to check $D_5$. Compare the average speed for the first five minutes with that for the final minute. Can you infer the speed at exactly 4.5 minutes?]
  ]

  #block(breakable: false)[
    #prompt([7.9])[The boat sensor records voltages $v$ and the display converts them to metres by $H(v)=50v-10$. Readings rise from 1.4 V to 3.8 V in 3 minutes. Find the average rate on each scale. Recover the voltage at 90 m. If the display is recalibrated to $H(v)+5$, which answers change?]
  ]

  #block(breakable: false)[
    #prompt([7.10])[For a final hire, take the block tariff from Section 7.6. A booked boat costs CHF 5 plus CHF 6 per started 20 minutes for $0<t<=60$. Sketch the graph with open and closed endpoints. Find the average price change per minute from 19 to 21 and from 21 to 39. Compare these with the rate from 20 to 60. Why might the last rate mislead someone planning a one-minute extension?]
  ]
]
