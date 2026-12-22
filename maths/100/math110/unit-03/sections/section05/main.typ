#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": traces, tank

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Motion and Related Rates]
  #h2[Mathematical descriptions of motion]

  A trolley starts at a mark on a straight rail. Four seconds later it is 4 metres to the right of the mark. A wheel counter reports that it has travelled 12 metres. Could both measurements be correct?

  Choose the starting mark as the origin and take rightwards as positive. Let $t$ be elapsed time in seconds. The *position function* $s$ assigns a coordinate in metres to each time. For this journey the model is
  $ s(t)=t(t-3)^2, quad 0<=t<=4. $
  Time is the independent variable. Different times can give the same position.

  #definition("Displacement and distance")[
    From $t_1$ to $t_2$ the *displacement* is $s(t_2)-s(t_1)$. It carries a sign. The *distance travelled* is the length of the path followed. For a journey with finitely many reversals, split it into stages of constant direction and add the magnitudes of their displacements.
  ]

  #example("5.1",title:"Two readings of the same journey",solution:[
    The positions at $t=0,1,3,4$ are $0,4,0,4$ metres. The successive displacements are $+4,-4,+4$ metres. Their sum is 4 metres. If the trolley moves in one direction during each stage, the distance is $4+4+4=12$ metres. We will check the directions using the derivative.
  ])[Assume the trolley reverses only at one and three seconds. Reconcile the readings.]

  #activity([5.1])[Place the new origin 2 m to the right of the original mark, then take leftwards as positive. Write the new position function and calculate the four coordinates, overall displacement and total distance.]

  #pagebreak(weak:true)
  #h3[What a pair of readings can tell us]

  If only the first and last positions are known, the shortest possible distance is the magnitude of the displacement. A reversal adds extra travel. In general, the triangle inequality gives
  $ abs(Delta s_1+Delta s_2)<=abs(Delta s_1)+abs(Delta s_2). $
  Applying it repeatedly gives the same comparison for any finite number of stages.

  #example("5.2",title:"Two averages",solution:[
    Over four seconds the average velocity is $4/4=1$ m/s. Using the wheel counter, the average speed is $12/4=3$ m/s. The first gives the rate of net progress to the right. The second gives the constant pace that would cover the same total distance in four seconds.
  ])[Find the average velocity and average speed of the trolley over the whole journey.]

  #activity([5.2])[Between $t=1$ and $t=4$ the trolley starts and ends at the same place. Assuming the stages from Example 5.1, calculate both averages for this shorter interval. Can a zero average velocity establish that an object remained at rest?]

  #panel([Choosing a coordinate convention])[
    Changing the origin adds a constant to the position function. Subtracting positions removes that constant. Reversing the positive direction changes the signs of displacement and velocity. Distance and speed stay the same.
  ]

  A position graph plots time horizontally. A descending segment means that the coordinate is decreasing. The rail itself can be perfectly level.

  #pagebreak(weak:true)
  #h2[Velocity and acceleration]

  As the time interval shrinks, the average velocity approaches the instantaneous velocity wherever the derivative exists. The rate at which this signed velocity changes is the acceleration.

  #definition("Motion on a line")[
    For position $s(t)$ the velocity, speed and acceleration are
    $ v(t)=s'(t), quad "speed"=abs(v(t)), quad a(t)=v'(t)=s''(t). $
    With position in metres and time in seconds their units are m/s, m/s and m/s² respectively.
  ]

  #example("5.3",title:"Finding the reversals",solution:[
    Expand $s(t)=t^3-6t^2+9t$. Differentiation gives
    $ v(t)=3(t-1)(t-3), quad a(t)=6(t-2). $
    The velocity is positive before 1, negative between 1 and 3 and positive after 3. Thus the position rises, falls and rises. The two zeros of velocity really are reversals. This confirms the distance calculation in Example 5.1.
  ])[Use the position model to determine when the trolley changes direction.]

  #activity([5.3])[A different trolley has position $p(t)=(t-2)^3$ metres on $[0,4]$. Find where its velocity is zero. Does it reverse there? Calculate the distance travelled.]

  #h3[Speeding up while moving left]

  Whenever $v!=0$, differentiating $abs(v)$ gives $a$ when $v>0$ and $-a$ when $v<0$. Thus speed increases when velocity and acceleration have the same sign. At $t=1.5$ our original trolley has $v=-2.25$ m/s and $a=-3$ m/s². It is moving left and gaining speed at 3 m/s².

  #pagebreak(weak:true)
  #h3[Reading three graphs together]

  The dashed guides mark the same times on each graph. Read down a guide to connect a height on one graph with a slope on another. The vertical scales differ because the three quantities have different units.

  #traces

  #example("5.4",title:"What happens at two seconds?",solution:[
    The position is 2 m and its tangent slope is $-3$ m/s. The velocity graph is at its lowest point with a horizontal tangent, so the acceleration is zero. Between the two reversals the trolley is moving fastest at this instant. The speed is 3 m/s.
  ])[Read the three graphs at $t=2$. Is the trolley at rest?]

  #activity([5.4])[On which open intervals in the four-second journey is speed increasing? At $t=1$ compare the left and right slopes of the speed graph. Does speed have a derivative there?]

  #pagebreak(weak:true)
  #h2[Related rates]

  A camera records the radius of a circular stain as it spreads. The quantity we want is the area covered per second. We know the area for a given radius and the radius is itself changing with time. Combining these relationships gives
  $ A(t)=pi (r(t))^2. $
  The chain rule gives
  $ (dif A)/(dif t)=(dif A)/(dif r) (dif r)/(dif t)=2pi r (dif r)/(dif t). $
  The factor $2pi r$ is the circumference. A thin ring of a given width covers more area when it surrounds a larger circle.

  #example("5.5",title:"The same radial rate at two sizes",solution:[
    At $r=3$ cm the area rate is $2pi dot 3 dot 0.4=2.4pi$ cm²/s. At $r=6$ cm it is $4.8pi$ cm²/s. Doubling the radius doubles the instantaneous area rate when the radial rate is unchanged.
  ])[The radius increases at 0.4 cm/s. Compare the rates of area growth at radii 3 cm and 6 cm.]

  #activity([5.5])[Suppose instead that area increases at a constant $12pi$ cm²/s. Find the radial rates at radii 3 cm and 6 cm. Explain why the edge slows down.]

  #definition("Related rates")[
    When two or more quantities depend on a common variable, an equation linking their values can often be differentiated to link their rates. All values and rates in the resulting equation must refer to the same instant.
  ]

  The units give a check. The factor $2pi r$ has units of length and $dif r/dif t$ has units of length per time. Their product has units of area per time.

  #pagebreak(weak:true)
  #h3[A constraint that holds throughout the motion]

  Two sliders are connected by a rigid rod of length 5 m. One moves along the positive horizontal axis at $(x,0)$ and the other along the positive vertical axis at $(0,y)$. The rod length gives
  $ x(t)^2+y(t)^2=25. $
  We could solve for $y$, but implicit differentiation keeps both coordinates visible. From now on a dot denotes differentiation with respect to time, so $dot(x)=dif x/dif t$.

  #example("5.6",title:"One slider pulls the other",solution:[
    Differentiating the constraint gives
    $ 2x dot(x)+2y dot(y)=0, quad dot(y)=-x/y dot(x) quad (y>0). $
    At $x=3$ the other coordinate is $sqrt(25-9)=4$. Hence $dot(y)=-(3/4)(0.8)=-0.6$ m/s. The vertical slider descends. A horizontal move away from the origin leaves less vertical reach for the rod.
  ])[The horizontal slider moves outwards at 0.8 m/s. Find the vertical velocity when $x=3$ m.]

  #activity([5.6])[At $x=4$ m the horizontal slider is moving towards the origin at 0.6 m/s. Find $y$ and its rate of change. Check by substituting both rates into the differentiated constraint.]

  #panel([Differentiate before inserting a snapshot])[
    Substituting $x=3$ directly into the original relation leaves $9+y^2=25$. This describes a single configuration. Treating it as an identity in time would incorrectly set the horizontal contribution to zero. Constants such as the fixed rod length can be inserted at the start.
  ]

  #pagebreak(weak:true)
  #h2[Solving related-rates problems]

  Water enters an inverted conical tank at $0.12$ m³/min. The full tank is 4 m deep with top radius 2 m. How fast is the water level rising when the water is 2 m deep?

  #tank

  #example("5.7",title:"Eliminating a moving radius",solution:[
    Similar triangles give $r=h/2$ throughout filling. Write the volume using only the water depth.
    $ V=1/3 pi r^2 h=pi h^3/12, quad dot(V)=(pi h^2)/4 dot(h). $
    At $h=2$ the cross-sectional area is $pi$ m². Thus $dot(h)=0.12/pi approx 0.0382$ m/min, about 3.82 cm/min. The sign is positive because the net inflow is positive.
  ])[Find the rate at the specified depth. Assume the water surface is horizontal and no water escapes.]

  #activity([5.7])[With the same inflow, determine the rate at depth 1 m. Explain the factor relating it to the rate at depth 2 m using the areas of the two water surfaces.]

  #pagebreak(weak:true)
  #h3[Checking an answer against the physical model]

  The tank formula says that $dot(h)$ is the net inflow divided by the area of the water surface. Dividing m³/min by m² gives m/min. It also explains why the water rises more slowly as it reaches the wider part of the tank.

  #example("5.8",title:"Two rates with opposite effects",solution:[
    The inflow adds $0.12$ m³/min. The pump removes $0.15$ m³/min, giving the signed net rate $dot(V)=-0.03$ m³/min. At $h=2$,
    $ dot(h)=(-0.03)/pi "m/min" approx -0.955 "cm/min". $
    The depth decreases even though water continues to enter.
  ])[A pump starts removing 150 litres per minute while the original inflow continues. What is the depth rate at 2 m? Use 1000 litres per cubic metre.]

  #activity([5.8])[At depth 3 m the level is rising at 1 cm/min while a pump removes 60 litres/min. Find the incoming flow in litres/min. Which rate does the changing depth measure directly?]

  #panel([A reusable method])[
    + Sketch the changing configuration. Label constants and time-dependent quantities separately.
    + Record the requested rate and the signed rates supplied.
    + Write an equation true throughout the motion. Remove extra variables using fixed constraints where possible.
    + Differentiate with respect to time. Insert values for the chosen instant and solve.
    + Check dimensions, sign and the range in which the model makes sense.
  ]

  At $h=0$ the formula for $dot(h)$ would divide by zero. The ideal cone has no bottom area there. The prediction for positive depths cannot give a finite initial rate at the tip.

  #pagebreak(weak:true)
  #h2[Applications to scientific models]

  Two instruments move along parallel tracks. A range sensor records their separation along the direction of travel. Can the separation be decreasing while both coordinates increase?

  #example("5.9",title:"Relative motion along a line",solution:[
    The signed gap is $g(t)=x_B(t)-x_A(t)=12-3t$ metres. Its derivative is $-3$ m/s. The distance along the track direction is $D=abs(g)$, so
    $ D(t)=cases(12-3t & quad "if" 0<=t<=4, 3t-12 & quad "if" t>4). $
    The distance decreases at 3 m/s until the instruments draw level. After four seconds it increases at 3 m/s. At the meeting time the signed gap still has a derivative but the distance has a corner.
  ])[Suppose $x_A(t)=5t$ and $x_B(t)=12+2t$ in metres for $t>=0$ seconds. Find the rate of change of the longitudinal distance before and after the instruments draw level.]

  #activity([5.9])[Suppose the tracks are separated sideways by 4 m. Write the straight-line distance $R$ between the instruments in terms of $g$. Find $dot(R)$ at three and four seconds. Why is there no longer a corner?]

  #panel([What exactly is measured?])[
    The signed gap records which instrument leads. Its absolute value records the size of the longitudinal separation. A sensor measuring direct range also includes the lateral separation. All three quantities describe the same motion, but their rates need not agree.
  ]

  #pagebreak(weak:true)
  #h3[Motion on perpendicular paths]

  An observer at a crossing tracks two vehicles. One approaches from the east while the other travels north away from the crossing. Their speeds alone cannot tell us whether the vehicles are drawing closer. The current positions matter too.

  #example("5.10",title:"Approaching or separating?",solution:[
    Take $x$ positive eastwards and $y$ positive northwards, both measured from the crossing. The separation satisfies $D^2=x^2+y^2$. Differentiating and dividing by $2D$ gives
    $ dot(D)=(x dot(x)+y dot(y))/D quad (D>0). $
    At this instant $D=500$ m, $dot(x)=-12$ m/s and $dot(y)=5$ m/s. Hence
    $ dot(D)=(300(-12)+400(5))/500=-3.2 "m/s". $
    The separation is shrinking. The eastward coordinate contributes a larger decrease than the northward coordinate contributes an increase.
  ])[The first vehicle is 300 m east of the crossing and approaches at 12 m/s. The other is 400 m north and moves north at 5 m/s. Find the rate of change of their distance.]

  #activity([5.10])[Suppose both velocities remain constant. Write $D^2$ as a function of elapsed time and find the instant of closest approach for $t>=0$. Does either vehicle have to stop at that instant?]

  #h3[Checking a stationarity condition]

  For positive $D$, the derivative of $D^2$ has the same sign as $dot(D)$. We may therefore minimise the squared distance instead of the square root. As in Section 4, verify a minimum by checking the change of sign or completing the square.

  #pagebreak(weak:true)
  #h3[Growth and decay in the same experiment]

  A culture contains $N(t)$ cells in $V(t)$ millilitres of liquid. The concentration $C=N/V$ is measured in cells per millilitre. Introducing more liquid can lower the concentration even if the cell count increases.

  #example("5.11",title:"A growing population with falling concentration",solution:[
    By the quotient rule,
    $ dot(C)=(dot(N)V-N dot(V))/V^2
             =C (dot(N)/N-dot(V)/V). $
    At the stated instant $C=600$ cells/mL. The two relative rates are $0.04$ and $0.06$ per hour. Thus
    $ dot(C)=600(0.04-0.06)=-12 $
    cells per millilitre per hour. The liquid volume is growing proportionally faster than the cell count.
  ])[At one instant a culture has 30 000 cells in 50 mL. The count increases by 1200 cells per hour and volume by 3 mL per hour. Find the concentration rate at that instant.]

  #activity([5.11])[Suppose the two relative rates in Example 5.11 remain constant. Write exponential models for $N$, $V$ and $C$, taking the observation time as zero. How long does it take for concentration to halve?]

  #panel([A rate at one time and a law for all times])[
    The calculation in the example needs only simultaneous readings. The activity adds a modelling assumption about future rates. Constant *relative* growth of the volume makes the required inflow grow as the vessel fills. A pump delivering a fixed number of millilitres per hour would give a different model.
  ]

  #pagebreak(weak:true)
  #h3[How sensitive is a rate to a measurement?]

  Return to the inverted cone. We infer the depth rate from the net flow $Q$ and the measured depth $h$. The result depends on two readings. To examine the effect of a depth error, hold $Q$ fixed and write the estimated rate as a function of depth.
  $ w(h)=dot(h)=(4Q)/(pi h^2), quad 0<h<4. $

  #example("5.12",title:"A biased depth sensor",solution:[
    Differentiating with respect to depth at fixed flow gives
    $ w'(h)=(-8Q)/(pi h^3), quad (dif w)/w=-2 (dif h)/h. $
    A depth reading 1% too high produces an estimated rate about 2% too low. The exact ratio of reported rate to true rate is
    $ w(1.01h)/w(h)=1/(1.01)^2 approx 0.98030. $
    The actual underestimate is about 1.97%. The sign agrees with the geometry. A larger measured depth implies a larger surface over which the same flow spreads.
  ])[With a positive fixed flow, a sensor reports 2.02 m when the true depth is 2 m. Estimate the relative error in the inferred rate and check it exactly.]

  #activity([5.12])[A sensor overstates the depth by 1 cm. Estimate the percentage error in the reported rate at true depths of 0.5 m and 2 m. At which depth does this sensor need more careful calibration?]

  #panel([Check the independent variable])[
    The rate $dot(h)$ has units of m/min. The sensitivity $w'(h)$ has units of (m/min) per metre. To recover the rate of change of $w$ with respect to time under constant flow, the chain rule gives $dot(w)=w'(h)dot(h)$ in m/min².
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  Displacement uses the endpoints. Distance counts every stage of travel. Velocity is the slope of position, speed is its magnitude and acceleration is the slope of velocity. For related rates, differentiate a constraint valid throughout the motion before inserting simultaneous readings. Check the sign, units and modelling assumptions.

  #h2(numbered:false)[Exercises for Section 5]

  #prompt([5.1])[For $s(t)=t^2-6t+5$ metres on $[0,5]$ seconds, find the reversal time, displacement, distance, average velocity and average speed.]

  #prompt([5.2])[A particle has velocity $v(t)=(t-2)(t-5)$ m/s on $[0,6]$ seconds. Where is it moving left? On which open intervals does speed increase?]

  #prompt([5.3])[A particle has position $s(t)=3cos(2t)$ metres. Find its velocity and acceleration at $t=pi/4$ seconds. When is it first at rest after zero?]

  #prompt([5.4])[A sphere shrinks at a radial rate of 0.2 cm/s. At radius 5 cm find the signed rates of change of its volume and surface area.]

  #prompt([5.5])[A 10 m ladder rests against a vertical wall. Its foot moves away at 0.5 m/s. When the foot is 6 m from the wall, how fast is the top descending?]

  #prompt([5.6])[A cone of height 6 m and top radius 2 m stands tip down. At depth 3 m the water level falls at 2 cm/min. Find the net volume rate in litres/min.]

  #prompt([5.7])[A camera is 20 m from a straight rail. A trolley moves away from the nearest point at 4 m/s. Find the angular rate from the perpendicular when the trolley is 15 m along the rail.]

  #prompt([5.8])[Two boats leave the same point, one east at 6 km/h and one north at 8 km/h. Find their separation rate after half an hour. What happens at departure?]

  #prompt([5.9])[A sample has mass $M(t)=80e^(-0.1t)$ grams after $t$ hours. Find its mass rate when 20 g remain and the time when this occurs.]

  #prompt([5.10])[A sensor estimates speed by $v=d/t$ for a fixed distance. If it overstates elapsed time by 2%, estimate the relative speed error and check it exactly.]
]
