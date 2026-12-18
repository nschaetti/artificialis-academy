#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let green=rgb("#18654e")
#let orange=rgb("#bb5026")

// Coordinates are in plotted units. Tick labels show the original measurements.
#let plot(xt,yt,points,curve)=block(width:65mm,height:57mm,breakable:false,{
  let X(t)=(10+51*t/(xt.len() - 1))*1mm
  let Y(t)=(46 - 42*t/(yt.len() - 1))*1mm
  let seg(p,q,s)=place(top+left,line(start:p,end:q,stroke:s))
  let pen(i)=if i==0 {0.8pt+black} else {0.45pt+rgb("#bfd4ce")}
  for (i,label) in xt.enumerate() {
    seg((X(i),4mm),(X(i),46mm),pen(i))
    place(top+left,dx:X(i) - 4mm,dy:48mm,block(width:8mm,align(center,text(size:9pt,str(label)))))
  }
  for (i,label) in yt.enumerate() {
    seg((10mm,Y(i)),(61mm,Y(i)),pen(i))
    place(top+left,dy:Y(i) - 1.6mm,block(width:8mm,align(right,text(size:9pt,str(label)))))
  }
  for i in range(160) {
    let u=i*(xt.len() - 1)/160
    let v=(i+1)*(xt.len() - 1)/160
    seg((X(u),Y(curve(u))),(X(v),Y(curve(v))),1pt+green)
  }
  for (x,y) in points {
    place(top+left,dx:X(x) - 1mm,dy:Y(y) - 1mm,circle(radius:1mm,fill:orange))
  }
})

// Both paths start on the positive horizontal axis. Mark quarter turns.
#let path-view(spiral)=block(width:65mm,height:56mm,breakable:false,{
  let point(t)={
    let r=if spiral {24*calc.pow(2,-2*t)} else {24}
    let a=360deg*t
    ((32+r*calc.cos(a))*1mm,(28 - r*calc.sin(a))*1mm)
  }
  let seg(p,q,s)=place(top+left,line(start:p,end:q,stroke:s))
  seg((4mm,28mm),(60mm,28mm),0.6pt+rgb("#879991"))
  seg((32mm,1mm),(32mm,55mm),0.6pt+rgb("#879991"))
  let turns=if spiral {2} else {1}
  for i in range(240*turns) {
    seg(point(i/240),point((i+1)/240),1pt+green)
  }
  for i in range(4*turns+1) {
    let (x,y)=point(i/4)
    place(top+left,dx:x - 0.85mm,dy:y - 0.85mm,circle(radius:0.85mm,fill:orange))
  }
})

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[#show regex("Growth, Decay and Mathematical Modelling"): it => context text(size:calc.min(16pt,text.size),it)
    Growth, Decay and Mathematical Modelling]

  The harbour technician must decide when to replace the camera drive. She has two readings, 100 GB and 120 GB one month apart. In Section 1 two forecasts fitted both readings. What would you measure next to decide which forecast to use?

  #h2[Exponential growth models]

  Suppose the next two readings are 144 GB and 172.8 GB. The gains are 20, 24 and 28.8 GB. Each gain is 20% of the preceding balance. The ratios give a simple rule even though the differences keep changing.

  #panel([From a rate to a forecast])[
    Choose a time unit. With initial value $Q_0>0$ and a constant fractional increase $r>0$ per unit, the multiplier is $q=1+r$. At whole steps,
    $ Q_(n+1)=q Q_n, quad Q_n=Q_0 q^n. $
    If equal time intervals have equal factors even within a step, use $Q(t)=Q_0 e^(k t)$ with $k=ln q$ when time is measured in those units.
  ]

  #block(breakable: false)[
    #example("7.1", title: "Planning the next check", solution: [
      Starting at zero gives $100(1.2)^5=248.832$ GB. Starting at month 3 gives $172.8(1.2)^2=248.832$ GB. The two computations agree because the factors multiply. A fresh measurement is still needed to test the prediction.
    ])[Predict the size at month 5 from the first observation and again from month 3. What does the agreement establish?]
  ]

  #block(breakable: false)[
    #activity([7.1])[A digital archive holds 400 files. A scheduled task increases the count by 5% at each of two weekly updates. Find the two counts. What would a continuous model predict halfway to the first update?]
  ]

  #pagebreak(weak:true)
  #h3[Estimating a rate from observations]

  Often the starting time is a choice. Suppose the first available value is $Q_1$ at time $t_1$ and a second value is $Q_2$ at $t_2>t_1$. The subscripts label observations. They need not give their times.

  Dividing the later equation by the earlier one removes the unknown initial value. For positive measurements,
  $ Q_2/Q_1=e^(k(t_2-t_1)), quad k=(ln(Q_2/Q_1))/(t_2-t_1). $
  Use the first reading as a reference to obtain $Q(t)=Q_1 e^(k(t-t_1))$. An equivalent multiplier per unit time is $q=(Q_2/Q_1)^(1/(t_2-t_1))$.

  #block(breakable: false)[
    #example("7.2", title: "A clock that starts before the first reading", solution: [
      In three hours the multiplier is $270/80=27/8$. Its cube root is $3/2$. The model is $80(1.5)^(t-2)$, with $k=ln(1.5) approx 0.4055$ per hour. At zero it gives $80/1.5^2 approx 35.56$ units. One hour after the last reading it gives $270 times 1.5=405$ units.
    ])[At hours 2 and 5 a counter reports 80 and 270 units. Assuming continuous exponential growth, find the hourly multiplier, estimate the reading at hour 0 and predict the value at hour 6.]
  ]

  #block(breakable: false)[
    #activity([7.2])[A quantity rises from 50 to 72 units over two days. Find the daily percentage gain and the continuous coefficient per day. A colleague divides the total percentage gain by two. Test that proposal.]
  ]

  The calculation estimates a rate under a particular assumption. Any pair of positive readings at distinct times fits some exponential model. A third reading can challenge that assumption.

  #pagebreak(weak:true)
  #h2[Exponential decay models]

  If a quantity loses a fraction $d$ of its current value each period, the retained fraction is $q=1-d$. For $0<d<1$ this lies between zero and one. At whole steps the value is $Q_0(1-d)^n$. For a continuous model the coefficient $k=ln(1-d)$ is negative.

  #block(breakable: false)[
    #example("7.3", title: "Depreciation over several years", solution: [
      Multiply by 0.8 at each review to obtain 2000, 1600 and 1280 francs. The reductions are 500, 400 and 320 francs. The value $2500(0.8)^n$ stays positive for every finite $n$, although it approaches zero. A resale market may impose a minimum value or make the camera unsaleable earlier.
    ])[A camera originally valued at 2500 francs loses 20% of its current value at each annual review. Find the first three valuations. Does the model ever predict zero?]
  ]

  #block(breakable: false)[
    #activity([7.3])[Another camera falls from 1600 francs to 900 francs over two years. Assume equal annual retention factors. Find the percentage loss each year and predict its value after a third year.]
  ]

  #panel([Reading the sign])[
    In $Q(t)=Q_0 e^(-lambda t)$ the decay constant $lambda$ is positive. The signed coefficient of time is $k=-lambda$. A positive initial quantity stays positive because $e^(-lambda t)>0$. The horizontal axis is an asymptote.
  ]

  #block(breakable: false)[
    #activity([7.4])[For $Q(t)=120e^(-0.4t)$ with time in hours, estimate the fraction left after one hour. Explain why a loss of 40% per hour is a different model.]
  ]

  #pagebreak(weak:true)
  #h3[Decay above a background level]

  Radioactive decay provides a useful example of the difference between a model and an observation. An individual nucleus decays at an unpredictable time. For many nuclei of one isotope, a constant probability of decay per surviving nucleus over equal intervals leads to exponential decay of the expected number remaining.

  A detector also records background events. If the background rate is constant at $B$ and the initial rate due to the source is $S_0$, a simple model for the expected total rate is
  $ R(t)=B+S_0 e^(-lambda t). $
  It is the excess above $B$ that has a constant multiplier. The graph approaches $y=B$.

  #block(breakable: false)[
    #example("7.4", title: "Subtract before dividing", solution: [
      The source contributions are $180-20=160$ and $100-20=80$ counts per minute. The four-hour factor is $80/160=1/2$. After another four hours the source contributes 40, so the total rate is $20+40=60$ counts per minute. The raw ratio $100/180$ would treat the background as if it also decayed.
    ])[A detector has a background of 20 counts per minute. Its modelled total rate drops from 180 to 100 counts per minute in four hours. Predict the total rate after another four hours.]
  ]

  #block(breakable: false)[
    #activity([7.5])[Under this model, find the expected total rate at hour 12 and the signed coefficient per hour. Would a single observed count of 18 in a minute necessarily contradict the model?]
  ]

  #pagebreak(weak:true)
  #h2[Doubling times and half-lives]

  Suppose two archives grow at the same proportional rate but one starts ten times larger. Which takes longer to double? Divide the later value by the earlier one to remove the starting size.
  $ (Q(t+T))/(Q(t))=e^(k T). $
  The initial size and starting time have both disappeared.

  #definition("Doubling time and half-life")[
    The *doubling time* is the time needed to multiply by 2. For $k>0$, solving $e^(k D)=2$ gives $D=(ln 2)/k$.

    The *half-life* is the time needed to multiply by one half. For $k<0$, solving $e^(k H)=1/2$ gives $H=(ln 2)/abs(k)$.
  ]

  #block(breakable: false)[
    #example("7.5", title: "Two clocks for the same archive", solution: [
      The coefficient is $ln 1.2$ per month. Thus $D=(ln 2)/(ln 1.2) approx 3.802$ months. At three months the factor is 1.728 and at four it is 2.0736. The first check is month 4 regardless of initial size, provided the same growth rule still applies.
    ])[The archive grows by a factor of 1.2 per month. Find its doubling time and the first monthly check when it has at least doubled. Would these answers change if it started at 500 GB?]
  ]

  #block(breakable: false)[
    #activity([7.6])[The signal from Section 6 follows $80e^(-0.15t)$ with time in hours. Find its half-life. Use the number of halvings to check the time at which it reaches 10 units.]
  ]

  #pagebreak(weak:true)
  #h3[Comparing processes on the same time axis]

  Given a doubling time $D$ or a half-life $H$, count the periods directly. At time $t$ the two rules are
  $ Q(t)=Q_0 2^(t/D) quad "or" quad Q(t)=Q_0 (1/2)^(t/H). $
  Make the units agree before comparing the exponents. The initial value tells us which curve starts higher. The time scale tells us how rapidly its height changes in proportion to that value.

  #block(breakable: false)[
    #example("7.6", title: "A head start and a shorter half-life", solution: [
      The ratio is $(160 times 2^(-t/2))/(80 times 2^(-t/4))=2^(1-t/4)$. It equals 1 when $1-t/4=0$, so $t=4$ hours. Both readings are then 40. After that the ratio is less than 1, so B is stronger.
    ])[Signal A starts at 160 units and halves every two hours. Signal B starts at 80 and halves every four hours. When do they agree?]
  ]

  #block(breakable: false)[
    #activity([7.7])[A recording doubles in size every 90 minutes. Another doubles every two hours. Both start at 12 MB. Compare their sizes after six hours and find the factor for the faster one over just 45 minutes.]
  ]

  A stated half-life need not describe the entire measured quantity. In the detector example the source contribution halves in four hours, while the total drops from 180 to 100. Identifying the quantity that halves is part of choosing the model.

  #pagebreak(weak:true)
  #h2[Logarithmic scales]

  Imagine placing files of 1, 10, 100, 1000 and 10 000 MB on a line 10 cm long. On a linear scale starting at zero, the first two marks would be only 0.09 mm apart. On a base-ten logarithmic scale the five marks can be equally spaced.

  #definition("Logarithmic coordinate")[
    For a positive quantity $Q$ and a positive reference $Q_"ref"$ of the same kind, use
    $ L=log_10 (Q/Q_"ref"), quad Q=Q_"ref" times 10^L. $
    The ratio has no units. A move of one unit on this scale multiplies the quantity by ten, a change of one *order of magnitude*.
  ]

  #align(center,table(columns:6,stroke:0.45pt+green,inset:5pt,
    [*Size (MB)*],[1],[10],[100],[1000],[10000],
    [*$L$ for 1 MB*],[0],[1],[2],[3],[4]))

  #block(breakable: false)[
    #example("7.7", title: "Halfway between marks", solution: [
      The midpoint of the coordinates 1 and 2 is 1.5. The size is $10^1.5 approx 31.62$ MB. Multiplying 10 by $sqrt(10)$ takes us to the midpoint. Multiplying by the same factor again takes us to 100.
    ])[What file size belongs halfway between 10 MB and 100 MB on the logarithmic scale?]
  ]

  #block(breakable: false)[
    #activity([7.8])[A file has size 250 MB. Find its coordinate relative to 1 MB and relative to 10 MB. What happens to the distance between two file marks when the reference is changed?]
  ]

  #pagebreak(weak:true)
  #h3[Sound intensity and acidity]

  Two conventions illustrate why it matters to read the label on a logarithmic scale. A sound intensity level in decibels uses
  $ L=10 log_10 (I/I_0), $
  where $I$ is the sound intensity and $I_0$ is a reference intensity. For the calculations here take $I_0=10^(-12)$ watts per square metre. The factor of 10 means that a tenfold increase in intensity adds 10 dB.

  #block(breakable: false)[
    #example("7.8", title: "Comparing sound intensities", solution: [
      Subtract to get $20=10 log_10 (I_2/I_1)$. The logarithm of the ratio is 2, so the intensity ratio is $10^2=100$. This calculation concerns physical intensity. It does not measure how loud the sound seems to a listener.
    ])[Two intensity levels are 50 dB and 70 dB relative to the same reference. Find the ratio of intensities.]
  ]

  #block(breakable: false)[
    #activity([7.9])[Find the level for intensity $10^(-7)$ watts per square metre. How many decibels does doubling the intensity add?]
  ]

  In chemistry the pH scale uses the dimensionless hydrogen ion activity $a$ and a minus sign. The rule is $"pH"=-log_10 a$. Larger activities therefore give smaller pH values.

  #block(breakable: false)[
    #example("7.9", title: "Reading a reversed scale", solution: [
      The activities are $10^(-4)$ and $10^(-6)$. The activity at pH 4 is 100 times that at pH 6.
    ])[Compare the hydrogen ion activities at pH 4 and pH 6.]
  ]

  #block(breakable: false)[
    #activity([7.10])[If the activity falls by a factor of 1000 from an initial pH of 3.5, what is the final pH?]
  ]

  #pagebreak(weak:true)
  #h2[Semi-logarithmic and log-log representations]

  A logarithmic axis places equal ratios at equal distances. Tick labels can still show the original values. On a *semi-logarithmic plot* only one axis is logarithmic. Below, the horizontal axis measures time in hours. The vertical axis shows a modelled quantity, first with linear spacing and then with logarithmic spacing.

  #align(center,grid(columns:(65mm,65mm),gutter:3mm,
    align(center)[*Linear axes*],align(center)[*Logarithmic count axis*],
    plot((0,1,2,3,4),(0,4,8,12,16),((0,0.25),(1,0.5),(2,1),(3,2),(4,4)),t=>calc.pow(2,t)/4),
    plot((0,1,2,3,4),(1,2,4,8,16),((0,0),(1,1),(2,2),(3,3),(4,4)),t=>t)))

  Both plots show $Q(t)=2^t$. On the right, each hour moves the count up one doubling. In general, taking natural logarithms of the numerical values in fixed units gives
  $ ln Q=ln Q_0+k t quad "when" quad Q=Q_0 e^(k t). $
  The slope in these transformed coordinates is $k$. The vertical intercept is $ln Q_0$. With base 2 instead, the slope is $k/(ln 2)$.

  #block(breakable: false)[
    #example("7.10", title: "Reconstructing a growth law", solution: [
      The slope is $(5-3)/4=1/2$. Thus $log_2 Q=3+t/2$ and $Q=8 times 2^(t/2)$. The initial value is 8 and the doubling time is two time units.
    ])[A line in coordinates $(t,log_2 Q)$ passes through $(0,3)$ and $(4,5)$. Find the original rule.]
  ]

  #block(breakable: false)[
    #activity([7.11])[A line obeys $ln Q=ln 50-0.2t$. Find the initial value and the factor over five time units. Can the logarithmic axis display an observed value of zero?]
  ]

  #pagebreak(weak:true)
  #h3[Recognising a power law]

  For a square of side $x>0$, its area is $y=x^2$. Doubling the side quadruples the area wherever we start. This time equal ratios on the horizontal axis lead to equal ratios on the vertical axis. A *log-log plot* uses logarithmic spacing on both.

  #align(center,grid(columns:(65mm,65mm),gutter:3mm,
    align(center)[*Linear axes*],align(center)[*Both axes logarithmic*],
    plot((0,2,4,6,8),(0,16,32,48,64),((0.5,0.0625),(1,0.25),(2,1),(4,4)),t=>t*t/4),
    plot((1,2,4,8),(1,4,16,64),((0,0),(1,1),(2,2),(3,3)),t=>t)))

  Using the same logarithm base for both coordinates, a power law $y=C x^p$ with $C>0$ becomes
  $ log_2 y=log_2 C+p log_2 x. $
  Here $p=2$. Each horizontal tick increases $log_2 x$ by 1 and each vertical tick increases $log_2 y$ by 2. The visible angle of a line depends on the plotting scales. Calculate the slope from the coordinates.

  #block(breakable: false)[
    #example("7.11", title: "Finding the exponent", solution: [
      The input factor is 4 and the output factor is 16. Thus $4^p=16$, so $p=2$. Substituting gives $12=C times 4$, hence $C=3$. The log-log intercept in base 2 is $log_2 3$, reached when $x=1$.
    ])[A power law passes through $(2,12)$ and $(8,192)$ in the original units. Find $p$ and $C$.]
  ]

  #block(breakable: false)[
    #activity([7.12])[At inputs 1, 2, 3, 4, one series gives 3, 12, 27, 48 and another gives 3, 6, 12, 24. Which plot would straighten each series?]
  ]

  #pagebreak(weak:true)
  #h2[Constructing mathematical models]

  Start with the question the model must answer. Record the units, the interval over which the data were collected and what could change outside that interval. Then compare simple rules on the same observations.

  #align(center,table(columns:(43mm,85mm),inset:5pt,stroke:0.45pt+green,
    [*Candidate*],[*Evidence to look for*],
    [Affine],[Similar differences over equal steps.],
    [Quadratic],[Similar second differences over equal steps.],
    [Exponential],[Similar ratios over equal steps.],
    [Periodic],[A pattern that returns after a fixed interval.]))

  #block(breakable: false)[
    #example("7.12", title: "An expanding square", solution: [
      The differences are 5, 7 and 9. The second differences are both 2, suggesting a quadratic. Taking square roots reveals side lengths 2, 3, 4 and 5. If the side grows by one per stage, the area at stage $n$ is $(n+2)^2$. This predicts 36 at stage 4.
    ])[At stages 0, 1, 2 and 3 a square mosaic has areas 4, 9, 16 and 25 square units. Select a model and explain it geometrically.]
  ]

  #block(breakable: false)[
    #activity([7.13])[A water level measured every three hours reads 5, 7, 5, 3, 5, 7, 5, 3, 5 metres. Suggest a sinusoidal model with time in hours. What would you check before predicting next week's levels?]
  ]

  A polynomial of high degree can pass through every point in a short table. A simpler model may be more useful if it also explains how the measurements arise and predicts new observations accurately.

  #pagebreak(weak:true)
  #h3[Testing a forecast against a new observation]

  Return to the archive. Suppose the technician uses only months 0 and 1 to fit two models. She then sets aside three later measurements to test them. The following trial data are illustrative.

  #align(center,table(columns:6,inset:5pt,stroke:0.45pt+green,
    [*Month*],[0],[1],[2],[3],[4],
    [*Observed GB*],[100],[120],[143],[174],[204],
    [*Affine GB*],[100],[120],[140],[160],[180],
    [*Exponential GB*],[100],[120],[144],[172.8],[207.36]))

  #definition("Residual")[
    A residual is the observed value minus the model prediction. A positive residual means the model predicted too little. The mean of the absolute residuals measures typical error in the original units without cancelling errors of opposite signs.
  ]

  #block(breakable: false)[
    #example("7.13", title: "Choosing between two forecasts", solution: [
      For $100+20t$ the residuals are 3, 14 and 24 GB, giving $41/3 approx 13.67$ GB. For $100(1.2)^t$ they are $-1$, 1.2 and $-3.36$ GB, giving $5.56/3 approx 1.85$ GB. The exponential has smaller errors here. Its next prediction is about 249 GB.
    ])[Compare the mean absolute errors over the three later observations. Which model would you use for the next check?]
  ]

  #block(breakable: false)[
    #activity([7.14])[Estimate the size at month 2.5 and at month 8 using the exponential rule. Which is interpolation and which is extrapolation? How does the 300 GB drive affect the interpretation?]
  ]

  The technician should check whether the recording policy is stable, how often files are deleted and whether uploads occur in batches. These details matter when deciding how early to install a replacement.

  #pagebreak(weak:true)
  #h2[Course synthesis]

  A light moves at constant speed anticlockwise around a circular track of radius 3 metres centred at $(4,5)$. It starts at the rightmost point and completes a turn every 12 seconds. Its brightness halves every 24 seconds. What will a camera see?

  The angle in radians after $t$ seconds is $theta=2 pi t/12$. The unit circle gives a direction. Scaling by 3 and translating by the centre gives the position
  $ P(t)=(4+3 cos theta,5+3 sin theta). $
  The displacement from the centre has squared length $9 cos^2 theta+9 sin^2 theta=9$. The trigonometric identity confirms the geometry. Brightness follows a different rule, $B(t)=B_0 2^(-t/24)$.

  #block(breakable: false)[
    #example("7.14", title: "What repeats after one turn?", solution: [
      At 3 seconds the angle is $pi/2$ and at 15 it is $5pi/2$. Both positions are $(4,8)$. Brightness relative to the initial value is $2^(-1/8)$ and $2^(-5/8)$ respectively. The second is $1/sqrt(2)$ times the first. Position repeats, so it has no unique inverse over all nonnegative times. Brightness decreases strictly and can distinguish the two visits.
    ])[Find the position and relative brightness at 3 and 15 seconds. Can position alone tell us the elapsed time?]
  ]

  #block(breakable: false)[
    #activity([7.15])[The camera takes one image every six seconds, starting at zero. Which positions appear in the first five images? Give a formula for the brightness in image $n$, numbering from zero. What can the images alone fail to reveal?]
  ]

  #pagebreak(weak:true)
  #h3[Rates, vectors and inverse questions]

  Treat the horizontal and vertical coordinates as two functions of time. Over an interval, subtract the initial position from the final position to obtain the displacement vector. Dividing it by the elapsed time gives an average velocity. Distance travelled divided by elapsed time gives average speed.

  #block(breakable: false)[
    #example("7.15", title: "A chord and an arc", solution: [
      The position changes from $(7,5)$ to $(4,8)$, giving displacement $(-3,3)$ metres and average velocity $(-1,1)$ metres per second. Its magnitude is $sqrt(2)$ metres per second. The path is a quarter circle of length $3pi/2$ metres, so average speed is $pi/2$ metres per second. The arc is longer than the straight chord.
    ])[For the first three seconds, find the displacement, average velocity and average speed of the light. Why does the length of the average velocity differ from the average speed?]
  ]

  #block(breakable: false)[
    #activity([7.16])[The brightness sensor reports one quarter of the initial brightness. Recover the time using the inverse of the brightness function. Find the position and the average velocity since the start. Has the light been stationary?]
  ]

  #panel([Two directions for further study])[
    In calculus we will use shorter time intervals to investigate the direction and speed of the light at one instant. In linear algebra we will study how rotations and changes of scale act on vectors. Both questions begin with the same choice of coordinates and the same functions of time.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 7]

  *Choose the quantity first.* State the time unit, the reference value and the domain. A process observed at regular intervals gives a sequence. A continuous model makes an additional claim about the times between observations.

  #align(center,table(columns:2,inset:5pt,stroke:0.45pt+green,
    [*Question*],[*Calculation*],
    [Factor per time unit],[$q=e^k$],
    [Coefficient from two values],[$k=(ln(Q_2/Q_1))/(t_2-t_1)$],
    [Doubling time for $k>0$],[$D=(ln 2)/k$],
    [Half-life for $k<0$],[$H=(ln 2)/abs(k)$],
    [Change on a base-ten scale],[$log_10 (Q_2/Q_1)$]))

  *Choose a graph that tests the rule.* Constant differences suggest an affine model. A straight line on semi-logarithmic axes with logarithmic output suggests exponential change. A straight line on log-log axes suggests a power law. A repeating pattern suggests a periodic model.

  *Check a prediction independently.* Compare predicted and observed values in the original units. Look for a pattern in the residuals. An extrapolation beyond the observed interval relies on the assumption that the mechanism continues.

  *Connect the representations.* A rotating point has a geometric path, two periodic coordinate functions and a sequence of sampled positions. A second measurement such as brightness can help resolve an inverse question when the first measurement repeats.

  #panel([Finishing MATH002])[
    In the final two problems, draw a diagram before calculating. Label the quantities that change, the quantities held fixed and the units. After solving, check whether a different time or position could have produced the same observation.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 7]

  #block(breakable: false)[
    #prompt([7.1])[A store holds 200 GB and grows by 10% each month. Give a recurrence, a direct formula and the size after four months. What assumption lets you use the formula at month 1.5?]
  ]

  #block(breakable: false)[
    #prompt([7.2])[A quantity grows exponentially from 18 units at hour 2 to 72 units at hour 8. Find the doubling time and the value at hour 5. Is this interpolation?]
  ]

  #block(breakable: false)[
    #prompt([7.3])[A machine loses 15% of its value each year. What fraction remains after five years? At which annual review does the value first fall below half?]
  ]

  #block(breakable: false)[
    #prompt([7.4])[A detector records modelled rates of 105 and 30 counts per minute six hours apart. The background is 5 counts per minute. Find the source half-life and predict the total rate three hours later.]
  ]

  #block(breakable: false)[
    #prompt([7.5])[Compare the doubling time for $Q(t)=20e^(0.08t)$ with the half-life for $R(t)=800e^(-0.08t)$. Time is in days.]
  ]

  #block(breakable: false)[
    #prompt([7.6])[Two sound intensity levels differ by 15 dB. Find the larger intensity as a multiple of the smaller. What is the corresponding length of the interval on a base-ten logarithmic axis of intensity ratios?]
  ]

  #block(breakable: false)[
    #prompt([7.7])[A solution changes from pH 5.2 to pH 4.7. Find the factor by which hydrogen ion activity changes.]
  ]

  #block(breakable: false)[
    #prompt([7.8])[A graph of $log_10 Q$ against $t$ has equation $log_10 Q=2-0.3t$. Find the original rule, its initial value and the factor over two time units.]
  ]

  #block(breakable: false)[
    #prompt([7.9])[A straight log-log graph passes through the transformed points $(0,1)$ and $(2,4)$, using base 10 on both axes. Find $y$ as a function of $x$ and predict $y$ at $x=4$.]
  ]

  #block(breakable: false)[
    #prompt([7.10])[At times 0, 1, 2 and 3 a sensor gives 10, 15, 22 and 35. Fit an affine and an exponential model to the first two points. Compare their mean absolute errors at the other two times.]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Course synthesis problems]

  #block(breakable: false)[
    #prompt([7.11])[*A rotating harbour camera.* A camera at the origin follows a buoy on a circle of radius 10 m centred at the origin. The buoy starts at $(10,0)$ and moves anticlockwise at constant speed, completing a turn in 40 s. Its beacon starts at 96 units and halves every 60 s. (a) Give the position and brightness functions for $t>=0$. (b) Find the two times in the first revolution at which the vertical coordinate is 5 m. Give the horizontal coordinate at each time. (c) Find the distance between the two positions and the ratio of the later brightness to the earlier one. (d) Could the same vertical coordinate and brightness occur together on the next revolution?]
  ]

  #block(breakable: false)[
    #prompt([7.12])[*A shrinking spiral.* A point starts at $(8,0)$ on a centimetre grid. Its distance from the origin halves every four seconds while it turns anticlockwise through a right angle every two seconds at constant angular speed. Assume continuous exponential decay of the radius. (a) Give the radius, angle in radians and Cartesian coordinates as functions of time. (b) Find the first three positions sampled two seconds apart, starting at zero. Find the average velocity over the first four seconds. (c) Find the area of the triangle made by the origin and the first two sampled positions. How does the area change for each successive pair? (d) Find when the radius first reaches 1 cm. Is the position function periodic?]
  ]

  #align(center,grid(columns:(65mm,65mm),gutter:3mm,
    align(center)[*Buoy, one turn*],align(center)[*Spiral, two turns*],
    path-view(false),path-view(true)))

  #panel([A final comparison])[
    In the first problem the position repeats while the light fades. In the second, the changing quantity is itself a distance. The same exponential law now changes the shape of the path. After one turn the buoy returns to $(10,0)$, whereas the spiral reaches $(2,0)$ on the same ray as its starting point.
  ]

]
