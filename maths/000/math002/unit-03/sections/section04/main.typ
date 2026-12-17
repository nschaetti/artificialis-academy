#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#import "graphs.typ": *

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Graphs and Periodic Functions]

  Imagine a recorder that can see only the northward coordinate of the spot on the harbour wall. Its pen moves up and down while a strip of paper slides steadily past. What shape appears on the paper? Try drawing it before reading on.

  #h2[Constructing sine and cosine graphs]

  The beam starts pointing east and turns anticlockwise once every 12 seconds. The wall has radius 30 m. In Section 3 we found the position after $t$ seconds. Here we follow just one coordinate at a time.

  #align(center,table(columns:6,inset:5pt,stroke:0.45pt+ink,
    [*Time (s)*],[0],[3],[6],[9],[12],
    [Angle],[$0$],[$pi/2$],[$pi$],[$3 pi/2$],[$2 pi$],
    [North (m)],[0],[30],[0],[$-30$],[0],
    [East (m)],[30],[0],[$-30$],[0],[30]))

  #plot(0,12,-36,36,((0,[0]),(3,[3]),(6,[6]),(9,[9]),(12,[12])),(-30,0,30),((0,12,t=>30*sn(halfturn*t/6),ink),),dots:((0,0),(3,30),(6,0),(9,-30),(12,0)),axis:[$t$])

  The dots give the five northward readings. The smooth curve comes from $N(t)=30 sin(pi t/6)$. Notice the almost flat top. Near the northernmost point, most of the spot's motion is east–west. It changes its northward coordinate only slightly.

  #block(breakable: false)[
    #example("4.1", title: "Why not join the dots with straight lines?", solution: [
      Halfway from 0 to 3 seconds a straight segment gives 15 m. The beam has turned through $pi/4$, giving $30 sin(pi/4)=15 sqrt(2) approx 21.21$ m. The spot moves at constant speed around the circle, but its northward speed varies.
    ])[At $t=1.5$ s, what would a straight segment predict? Compare with the actual reading.]
  ]

  #block(breakable: false)[
    #activity([4.1])[Find the exact northward readings at 1 and 2 seconds. Compare the gains during each of the first three one-second intervals. When is the gain greatest?]
  ]

  #h3[Replacing time by angle]

  Change the horizontal scale from time to angle $x$ in radians. Divide the recorded lengths by 30 to obtain unit-circle coordinates. Plot the vertical coordinate against the angle for sine, and the horizontal coordinate against the angle for cosine.

  #plot(0,2*halfturn,-1.25,1.25,cycle,(-1,0,1),((0,2*halfturn,sn,ink),(0,2*halfturn,cs,rust)))

  The green curve is $y=sin x$. The orange curve is $y=cos x$. At $x=0$ the point on the circle is $(1,0)$, whereas the corresponding point on the sine graph is $(0,0)$. The first entry of a graph point is the angle.

  #definition("Zeros and extrema")[
    A *zero* is an input where the output is zero. A *maximum* or *minimum* is the greatest or least output attained. Sine and cosine both have domain $RR$ and range $[-1,1]$. Each reaches both endpoints of this range.
  ]

  #block(breakable: false)[
    #example("4.2", title: "Reading one revolution", solution: [
      The height is zero at $0$, $pi$ and $2 pi$. The maximum 1 occurs at $pi/2$ and the minimum $-1$ at $3 pi/2$. The first and last inputs represent the same point on the circle but different places on the graph.
    ])[List the zeros and the positions of the maximum and minimum of sine on $[0,2 pi]$.]
  ]

  #block(breakable: false)[
    #activity([4.2])[Repeat the reading for cosine on $[0,2 pi]$. Then state what happens to the sine graph if you slide it left by $pi/2$.]
  ]

  #h2[Periodicity and symmetry]

  Each full revolution returns the beam to its starting direction. Start the clock anywhere in the motion and the next twelve seconds will show the same sequence of readings as the twelve seconds just recorded.

  #definition("Period and fundamental period")[
    A positive number $T$ is a *period* of $f$ if translation by $T$ leaves its domain unchanged and $f(x+T)=f(x)$ for every input in that domain. The least positive period, when one exists, is the *fundamental period*.
  ]

  A full turn restores both coordinates, so $2 pi$ is a period of sine and cosine. Why is it the least one? The point reaches its northernmost position only once per turn. Successive maxima of sine are therefore $2 pi$ apart. The easternmost position gives the same argument for cosine.

  #plot(-halfturn,2*halfturn,-1.25,1.25,both,(-1,0,1),((-halfturn,2*halfturn,sn,ink),),dots:((-halfturn/2,-1),(3*halfturn/2,-1)))

  The two marked minima are one cycle apart. Starting at either minimum, the graph rises. When you compare two points at the same height, check which way the graph is moving too.

  #block(breakable: false)[
    #example("4.3", title: "Does a repeated zero give a period?", solution: [
      Test a different starting point. We have $sin(pi/2)=1$, whereas $sin(3 pi/2)=-1$. One failed comparison rules out $pi$. The half-turn reverses the sign of the height.
    ])[Since $sin 0=sin pi=0$, could $pi$ be a period of sine?]
  ]

  #block(breakable: false)[
    #activity([4.3])[Which of $pi$, $2 pi$, $3 pi$ and $4 pi$ are periods of cosine? Give a single input that rules out both unsuccessful candidates. Explain why a constant function has no least positive period.]
  ]

  #h3[Even and odd functions]

  Reverse the direction of rotation. The points for $x$ and $-x$ are reflections in the horizontal axis of the circle. Their horizontal coordinates agree and their vertical coordinates have opposite signs. On a graph of output against angle, these facts give two different symmetries.

  #definition("Even and odd symmetry")[
    On a domain symmetric about zero, an *even* function satisfies $f(-x)=f(x)$. Its graph is symmetric about the vertical axis. An *odd* function satisfies $f(-x)=-f(x)$. Its graph is unchanged by a half-turn about the origin.
  ]

  #plot(-halfturn,halfturn,-1.25,1.25,both.slice(0,5),(-1,0,1),((-halfturn,halfturn,sn,ink),(-halfturn,halfturn,cs,rust)))

  Fold the graph along the vertical axis. The orange cosine curve matches itself. Rotate the page through half a turn about the origin and the green sine curve matches itself. These are the graph versions of
  $ cos(-x)=cos x, quad sin(-x)=-sin x. $

  #block(breakable: false)[
    #example("4.4", title: "Reconstructing a missing point", solution: [
      The sine graph contains $(-a,-3/5)$ by odd symmetry. The cosine graph contains $(-a,-4/5)$ by even symmetry. Both input and output change sign for sine. Only the input changes sign for cosine.
    ])[Suppose $sin a=3/5$ and $cos a=-4/5$. Which points must occur on each graph at input $-a$?]
  ]

  #block(breakable: false)[
    #activity([4.4])[Decide whether $f(x)=2+sin x$ is even, odd or neither. Use $0$ and $pi/2$ to justify your answer. What symmetry does its graph retain?]
  ]

  #pagebreak(weak:true)
  #h2[The tangent graph]

  Tangent records the slope of the line through the origin and the rotating point. Begin with a ray pointing right. As it turns towards the vertical, its slope grows. Immediately after it passes the vertical, the line slopes steeply downwards from left to right.

  #align(center,table(columns:6,inset:5pt,stroke:0.45pt+ink,
    [$x$],[$-pi/3$],[$-pi/4$],[$0$],[$pi/4$],[$pi/3$],
    [$tan x$],[$-sqrt(3)$],[$-1$],[$0$],[$1$],[$sqrt(3)$]))

  #{
    let a=calc.atan(4)/1rad
    let tn(x)=sn(x)/cs(x)
    plot(-halfturn,halfturn,-4,4,both.slice(0,5),(-4,-2,0,2,4),
      ((-halfturn,-halfturn+a,tn,ink),(-a,a,tn,ink),(halfturn - a,halfturn,tn,ink)),
      poles:(-halfturn/2,halfturn/2))
  }

  The dashed verticals mark missing inputs. The green curves leave the window at heights $plus.minus 4$ and continue beyond it. They never join across a dashed line.

  #definition("Vertical asymptotes")[
    A line $x=a$ is a *vertical asymptote* if the function tends to positive or negative infinity as $x$ approaches $a$ from at least one side. For tangent these lines are $x=pi/2+k pi$, where $k in ZZ$.
  ]

  #block(breakable: false)[
    #example("4.5", title: "Reading the two sides of a gap", solution: [
      In $tan x=(sin x)/(cos x)$ the numerator is close to 1. The denominator approaches zero through positive values on the left and negative values on the right. The quotient grows without bound on the left and becomes unbounded below on the right.
    ])[Explain the signs of $tan x$ just before and just after $pi/2$.]
  ]

  #block(breakable: false)[
    #activity([4.5])[In DEG mode evaluate tangent at $89 degree$, $89.9 degree$, $90.1 degree$ and $91 degree$. Explain why averaging the middle two values cannot give the value at $90 degree$.]
  ]

  #pagebreak(weak:true)
  #h3[One branch at a time]

  On $(-pi/2,pi/2)$ the rotating ray points into the right half-plane. Extend it to meet the vertical line with horizontal coordinate 1. Its intersection height is the slope, since the horizontal run is 1. As the ray turns anticlockwise through this interval, the intersection moves steadily upwards from arbitrarily negative to arbitrarily positive heights.

  This explains why tangent is strictly increasing on this branch and takes every real value. After half a turn both coordinates change sign and their quotient stays the same. Each branch repeats with period $pi$. The zeros are $k pi$ for integers $k$. Consecutive zeros are $pi$ apart, so no smaller positive period is possible.

  #block(breakable: false)[
    #example("4.6", title: "Comparing across a break", solution: [
      The values are 1 and $-1$. The graph increases on each separate branch, but a vertical asymptote separates these two inputs. A claim of increase across the entire domain would be false.
    ])[If $a<b$, must $tan a<tan b$? Compare $a=pi/4$ and $b=3 pi/4$.]
  ]

  #block(breakable: false)[
    #activity([4.6])[Sketch the branch between $pi/2$ and $3 pi/2$. Mark the zero and the two points with outputs $-1$ and 1. Use the quotient of sine and cosine to decide whether tangent is even or odd.]
  ]

  #h2[Transformations of trigonometric functions]

  Imagine moving the harbour wall farther out while keeping the rotation rate fixed. The spot now travels along a larger circle. The extreme northward and southward readings change, but the time between successive peaks stays the same. We can separate changes of size, timing and position using the transformations from Unit 1.

  #h3[Vertical scale and midline]

  Compare $y=sin x$ with $y=2 sin x+1$. Each original output is doubled and then raised by one. Where the original curve crosses zero, the new curve crosses the horizontal line $y=1$.

  #plot(0,2*halfturn,-1.5,3.5,cycle,(-1,0,1,2,3),((0,2*halfturn,sn,rust),(0,2*halfturn,x=>2*sn(x)+1,ink)),guide:1)

  #definition("Midline and amplitude")[
    For a sinusoidal curve with maximum $M$ and minimum $m$, the *midline* lies halfway between the extremes. The *amplitude* is the distance from this line to either extreme.
    $ "Midline": y=(M+m)/2 quad "Amplitude"=(M-m)/2. $
  ]

  #block(breakable: false)[
    #example("4.7", title: "Measuring from the centre", solution: [
      The highest output is $2(1)+1=3$ and the lowest is $2(-1)+1=-1$. The midline is $y=(3-1)/2=1$ and the amplitude is $(3-(-1))/2=2$. Translating the graph raises both extremes equally, so their difference is unchanged.
    ])[Find the midline and amplitude of the green curve $y=2 sin x+1$. Does the vertical translation change its amplitude?]
  ]

  #block(breakable: false)[
    #activity([4.7])[Predict the range, midline and amplitude of $y=4-3 cos x$. At $x=0$ does the graph begin a cycle at a peak or a trough?]
  ]

  #h3[Horizontal scaling and period]

  A faster motor doubles the angle swept in any given time. Compare the orange curve $y=sin x$ and the green curve $y=sin(2x)$. Each green peak is just as high, but there are now two green cycles in the space of one orange cycle.

  #plot(0,2*halfturn,-1.25,1.25,cycle,(-1,0,1),((0,2*halfturn,sn,rust),(0,2*halfturn,x=>sn(2*x),ink)))

  For a positive multiplier $B$, one cycle is completed when the angle $B x$ advances by $2 pi$. If the input increases by $T$, the angle increases by $B T$. Thus $B T=2 pi$. A negative multiplier reverses the direction of travel. The size of the angle change still has to be $2 pi$, so
  $ T=(2 pi)/abs(B) quad (B!=0). $

  #block(breakable: false)[
    #example("4.8", title: "One quarter of a shorter cycle", solution: [
      The period is $2 pi/3$. The first maximum occurs one quarter of the way through the cycle, at $x=pi/6$. Substitution gives $sin(3 pi/6)=1$.
    ])[Find the fundamental period and the first positive maximum position of $y=sin(3x)$.]
  ]

  #block(breakable: false)[
    #activity([4.8])[Compare $y=cos(x/2)$ and $y=cos(-2x)$. Find both periods and count the complete cycles of each on $[0,4 pi]$. Why does the minus sign have no visible effect here?]
  ]

  #h3[Horizontal translation and phase]

  Delay the start of a familiar pattern by $h$ units. To obtain the old output at input 0, the new graph must reach it at input $h$. Replacing $x$ by $x-h$ achieves this. A positive $h$ shifts a graph to the right.

  The expression inside the sine or cosine is its *phase*. To read a horizontal shift from a phase $B x+C$, factor out $B$ first,
  $ B x+C=B(x+C/B)=B(x-h), quad h=-C/B. $

  #block(breakable: false)[
    #example("4.9", title: "Locating a delayed crossing", solution: [
      Solve $2x-pi/3=0$ to get $x=pi/6$. In fact $2x-pi/3=2(x-pi/6)$. The shift is $pi/6$ to the right. At the proposed $pi/3$ the output is $sin(pi/3)$, which is not zero.
    ])[A student says $sin(2x-pi/3)$ is $sin(2x)$ shifted right by $pi/3$. Test the claim by finding the rising zero that corresponds to phase zero.]
  ]

  #block(breakable: false)[
    #activity([4.9])[Rewrite $cos(3x+pi/2)$ in shifted form. Find a maximum and the next maximum to its right. Check the phase at each point.]
  ]

  #h2[General sinusoidal functions]

  A single formula now describes oscillations of different sizes, at different rates, with different starting positions. When the input is time, the units of the period are the same as those of the input.

  #definition("Sinusoidal function")[
    For real constants $A,B,C,D$ with $A!=0$ and $B!=0$, consider
    $ f(x)=A sin(B x+C)+D. $
    The amplitude is $abs(A)$, the midline is $y=D$, the fundamental period is $2 pi/abs(B)$ and one horizontal shift is $-C/B$. The same rules apply with cosine in place of sine. The range is $[D-abs(A),D+abs(A)]$.
  ]

  If either $A$ or $B$ is zero, the output is constant. The usual formula for a fundamental period then does not apply. For a non-constant sinusoid a shift is never unique. Adding any whole number of periods gives the same curve.

  #block(breakable: false)[
    #example("4.10", title: "Sketching from five points", solution: [
      The midline is $y=2$, amplitude 3 and period $2 pi/(pi/2)=4$. Start at $x=1$ with phase zero. Every unit of input adds a quarter turn. The five points are $(1,2)$, $(2,5)$, $(3,2)$, $(4,-1)$ and $(5,2)$. Join them with a smooth curve, flattening at the peak and trough.
    ])[Sketch one cycle of $f(x)=3 sin(pi (x-1)/2)+2$.]
  ]

  #plot(1,5,-1.5,5.5,((1,[1]),(2,[2]),(3,[3]),(4,[4]),(5,[5])),(-1,0,2,5),((1,5,x=>3*sn(halfturn*(x - 1)/2)+2,ink),),guide:2,dots:((1,2),(2,5),(3,2),(4,-1),(5,2)))

  #block(breakable: false)[
    #activity([4.10])[Give the five quarter-cycle points for $g(x)=-2 cos(pi x)+3$ beginning at $x=0$. Identify the range and explain the initial direction.]
  ]

  #pagebreak(weak:true)
  #h3[Recovering a rule from a graph]

  A recording gives the following smooth sinusoid. Cover the explanation and find the highest and lowest readings. Locate two consecutive peaks. Where does the curve cross its midline going upwards?

  #plot(0,12,0,9,((0,[0]),(2,[2]),(4,[4]),(6,[6]),(8,[8]),(10,[10]),(12,[12])),(0,2,5,8),((0,12,x=>5+3*cs(halfturn*(x - 2)/4),ink),),guide:5,dots:((2,8),(6,2),(10,8)))

  #block(breakable: false)[
    #example("4.11", title: "Starting at a peak", solution: [
      The extremes 8 and 2 give amplitude 3 and midline $y=5$. Peaks at 2 and 10 give $T=8$, hence $B=2 pi/8=pi/4$. A positive cosine starts at a peak, giving
      $ f(x)=5+3 cos(pi/4 (x-2)). $
      The rising midline crossing occurs one quarter-period earlier, at 0. A sine rule is therefore $f(x)=5+3 sin(pi x/4)$.
    ])[Find a cosine rule for the graph. Then describe the same graph using sine.]
  ]

  This conversion works for any sinusoid. The unit circle gives $cos u=sin(u+pi/2)$. A quarter turn in phase corresponds to a quarter of a period in the input when the phase increases at a constant positive rate.

  #block(breakable: false)[
    #activity([4.11])[A sinusoidal graph has consecutive troughs $(1,-2)$ and $(7,-2)$ with a peak at $(4,6)$. Find a cosine formula starting at the first trough and a positive sine formula starting at a rising midline crossing.]
  ]

  #pagebreak(weak:true)
  #h2[Modelling periodic phenomena]

  Return to the harbour. The motor turns at a steady rate, but the northward reading slows down, reverses and speeds up again. Which aspect of the motion determines the amplitude? Which determines the period?

  #definition("Frequency and angular frequency")[
    If one cycle takes time $T$, the *frequency* is $f=1/T$ cycles per unit time. One cycle per second is one hertz (Hz). The *angular frequency* is $omega=2 pi f=2 pi/T$ radians per unit time.
  ]

  The harbour light has $T=12$ s, $f=1/12$ Hz and $omega=pi/6$ radians per second. A radius of 30 m determines the amplitude independently of the motor speed. Changing the direction of rotation changes the way the reading starts.

  #block(breakable: false)[
    #example("4.12", title: "A moving cabin", solution: [
      The height varies from 2 to 18 m. The angular frequency is $2 pi/40=pi/20$. Start at a trough using negative cosine,
      $ h(t)=10-8 cos(pi t/20). $
      At $t=15$ the phase is $3 pi/4$, so the height is $10+4 sqrt(2) approx 15.66$ m. This lies above the centre but below the top, as expected between 10 and 20 seconds.
    ])[A wheel of radius 8 m turns once every 40 seconds. Its centre is 10 m above level ground. A cabin starts at the lowest point. Model the height of its attachment point and predict the height after 15 seconds.]
  ]

  #block(breakable: false)[
    #activity([4.12])[The wheel now turns once every 20 seconds, starting at the same point. Find the new frequency and height formula. Does doubling the speed double the height after 5 seconds?]
  ]

  #pagebreak(weak:true)
  #h3[Seasonal variation and model error]

  Suppose a gardener summarises several years of monthly temperatures with a typical high of $22 degree "C"$ in July and a low of $2 degree "C"$ in January. Let $m=0$ denote the middle of January, so $m=6$ denotes the middle of July. Treat the months as equal time steps. These are illustrative data.

  The midpoint is 12, the amplitude is 10 and the period is 12 months. Starting with a minimum gives the model
  $ F(m)=12-10 cos(pi m/6). $

  #plot(0,12,0,25,((0,[Jan]),(3,[Apr]),(6,[Jul]),(9,[Oct]),(12,[Jan])),(2,12,22),((0,12,m=>12 - 10*cs(halfturn*m/6),ink),),guide:12,axis:[$m$])

  This curve predicts exactly the same value each January. Real records fluctuate. One way to assess the model is to compute a *residual*, the observed value minus the predicted value. A positive residual means the observation lies above the curve.

  #block(breakable: false)[
    #example("4.13", title: "Checking the spring prediction", solution: [
      April corresponds to $m=3$. Since $cos(pi/2)=0$, the model predicts $12 degree "C"$. The residual is $10.5-12=-1.5$ degrees Celsius. Repeated negative values would suggest that the model consistently overestimates April temperatures.
    ])[An April reading is $10.5 degree "C"$. Find the residual. What would repeated negative April residuals suggest?]
  ]

  #block(breakable: false)[
    #activity([4.13])[Predict the values for May and September. If the observations are 15 and 19 degrees Celsius respectively, find both residuals. What assumption about the shape of the year is worth checking?]
  ]

  #pagebreak(weak:true)
  #h3[Following a wave]

  Imagine a row of floating markers. A crest reaches one marker, then the next. You could record the displacement of one marker over time or photograph the entire row at one instant. The first experiment measures a period in seconds. The second measures the distance between successive crests, the *wavelength* $lambda$.

  A simple wave of amplitude $A$ travelling towards increasing $x$ can be represented by
  $ u(x,t)=A cos(2 pi (x/lambda-t/T)). $
  Hold $t$ fixed and increase $x$ by $lambda$. The phase increases by $2 pi$. Hold $x$ fixed and increase $t$ by $T$. The phase decreases by $2 pi$. Both changes restore the original displacement.

  #block(breakable: false)[
    #example("4.14", title: "Tracking a crest", solution: [
      Follow the point with phase zero. The equation $x/8-t/4=0$ gives $x=2t$. At 1 s the crest is at 2 m. In one period it travels one wavelength, so its speed is $lambda/T=8/4=2$ metres per second.
    ])[A wave has amplitude 0.4 m, wavelength 8 m and period 4 s. The point $x=0$ is a crest at time zero. Where is that same crest one second later?]
  ]

  #plot(0,16,-0.5,0.5,((0,[0]),(2,[2]),(4,[4]),(6,[6]),(8,[8]),(10,[10]),(12,[12]),(14,[14]),(16,[16])),(-0.4,0,0.4),((0,16,x=>0.4*cs(halfturn*x/4),ink),(0,16,x=>0.4*cs(halfturn*(x - 2)/4),rust)))

  The green curve shows the initial profile and the orange curve shows the profile one second later. The crest moves to the right. A marker fixed in horizontal position moves up and down in this model.

  #block(breakable: false)[
    #activity([4.14])[For the same wave, find the displacements at $x=0$ after 0, 1, 2, 3 and 4 seconds. Find the frequency. What feature of a real wave could this model miss?]
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 4]

  A circular motion produces two coordinate graphs. Cosine records the horizontal coordinate and sine the vertical one. A shift of one quarter of a cycle relates them. The table uses radians and $k in ZZ$.

  #align(center,table(columns:4,inset:5pt,stroke:0.45pt+ink,
    table.header([*Function*],[*Least period*],[*Symmetry*],[*Zeros*]),
    [$sin x$],[$2 pi$],[Odd],[$k pi$],
    [$cos x$],[$2 pi$],[Even],[$pi/2+k pi$],
    [$tan x$],[$pi$],[Odd],[$k pi$]))

  Sine and cosine have range $[-1,1]$. Tangent is undefined at the zeros of cosine and increases from arbitrarily negative to arbitrarily positive values on each branch between consecutive vertical asymptotes.

  For $A sin(B x+C)+D$ or $A cos(B x+C)+D$ with $A B!=0$, read the amplitude $abs(A)$, midline $y=D$, fundamental period $2 pi/abs(B)$ and shift $-C/B$. To recover a rule from a graph, measure the extremes and spacing of consecutive peaks, then select a peak or a rising midline crossing as a starting point.

  Frequency counts cycles per unit time. Angular frequency counts radians per unit time. A model with fixed amplitude and period assumes the same pattern repeats indefinitely. Compare predictions with measurements to decide where this is useful.

  #h2(numbered:false)[Exercises for Section 4]

  Use radians unless stated otherwise. Label the axes and mark the key points on every sketch.

  #block(breakable: false)[
    #prompt([4.1])[Sketch sine and cosine on $[-pi,2 pi]$. List every zero of cosine there. What values does sine take at those inputs?]
  ]

  #block(breakable: false)[
    #prompt([4.2])[A student claims that $pi$ is a period of $sin x$ because $sin(pi/2)=sin(5 pi/2)$. Identify two problems with the argument. Find the fundamental period of $abs(sin x)$.]
  ]

  #block(breakable: false)[
    #prompt([4.3])[Classify $cos(3x)$, $sin(2x)$ and $1+tan x$ as even, odd or neither. Justify the last answer with specific inputs.]
  ]

  #pagebreak(weak:true)
  #block(breakable: false)[
    #prompt([4.4])[Sketch $y=tan(2x)$ on $[-pi/2,pi/2]$. Mark all zeros and vertical asymptotes. Give the fundamental period and describe the behaviour on each branch.]
  ]

  #block(breakable: false)[
    #prompt([4.5])[For $y=3-4 sin(2x-pi/2)$ find the midline, amplitude, range, period and one phase shift. Sketch one cycle beginning where the phase is zero.]
  ]

  #block(breakable: false)[
    #prompt([4.6])[A sinusoid has adjacent peaks $(2,11)$ and $(14,11)$ and a minimum value of 3. Find both cosine and sine representations. Verify the minimum between the peaks.]
  ]

  #block(breakable: false)[
    #prompt([4.7])[A rotating arm has length 0.6 m. Its pivot is 1.5 m above the floor. The tip starts directly above the pivot and makes 15 revolutions per minute. Model its height in seconds and find when it first reaches its lowest point.]
  ]

  #block(breakable: false)[
    #prompt([4.8])[A seasonal model gives daylight duration in hours as $L(m)=12-3 cos(pi m/6)$, with January at $m=0$. Find the longest and shortest predicted days. An October observation is 11.4 hours. Find its residual and describe one limitation of this model.]
  ]

  #h3(numbered:false)[A wave recorder]

  A sensor records a displacement in metres described by $u(x,t)=0.3 cos(2 pi (x/12-t/6))$, where $x$ is measured in metres and $t$ in seconds.

  #block(breakable: false)[
    #prompt([4.9])[Find the amplitude, wavelength, period, frequency and speed of a crest. Give the units of each. Where is the crest that started at the origin after 4 seconds?]
  ]

  #block(breakable: false)[
    #prompt([4.10])[A second sensor is placed 3 m beyond the first in the direction of travel. Find the time delay between the same crest reaching the sensors. When the first sensor is at a crest, what displacement does the second record? Explain why one reading at the second sensor cannot tell you whether it is rising or falling.]
  ]

]
