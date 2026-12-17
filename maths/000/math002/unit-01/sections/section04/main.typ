#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "../section02/graph.typ": graph

// Keep the original trace visible while moving its four marked points.
#let trace = ((-2,0), (0,1), (2,4), (4,0))
#let compare(xs, ys, transform, height: 52mm) = {
  graph(xs, ys, [$x$], [$y$], height: height, (path, dot, label) => {
    for (p,q) in trace.slice(0,-1).zip(trace.slice(1)) {
      path((p,q), dashed: true)
    }
    let moved = trace.map(p => transform(..p))
    path(moved)
    for p in moved { dot(..p) }
  })
}

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[#show regex("Properties and Transformations of Functions"): it => context text(size: calc.min(18pt, text.size), it)
    Properties and Transformations of Functions]

  A gauge records a wave passing the jetty. A second gauge farther along the shore records a similar wave three seconds later. If the first trace has its peak at time 2, you expect the second peak at time 5. Which rule would you try for the second trace, $f(t+3)$ or $f(t-3)$?

  Keep your prediction. We shall follow the peak from one graph to the other and use its coordinates to settle the sign. First we need to describe what a trace does between its marked points.

  #h2[Increasing and decreasing functions]

  The graph below is a simplified record. Time zero is the instant the observer pressed a button. The instrument also saved the preceding two seconds. The heights are relative to the undisturbed water. We take the straight segments as part of the model.

  #graph((-2,4,1),(0,5,1),[Time relative to the signal (s)],[Height (cm)],height:43mm,(path,dot,label)=>{
    path(trace)
    for (p,name) in trace.zip(("A","B","C","D")) {
      dot(..p)
      label(..p,name,offset:(3mm,-3mm))
    }
  })

  The rise becomes steeper at B. Does this split the rise into two separate intervals of increase? Pick any earlier and later times between A and C, even on opposite sides of B. The later height is always greater. We can describe the entire rise in one interval.

  #block(breakable: false)[
    #definition("Monotonicity on an interval")[
      Choose any two inputs $u<v$ in the interval. If $f(u)<=f(v)$ for every such pair, $f$ is *non-decreasing*. If $f(u)>=f(v)$ throughout, it is *non-increasing*. Either property makes the function *monotonic* there. Replacing $<=$ by $<$ or $>=$ by $>$ gives *strict* increase or decrease respectively.
    ]
  ]

  #block(breakable: false)[
    #example("4.1", title: "Which points belong to the rise?", solution: [
      The height increases strictly from A to C, so the interval is $-2<=t<=2$. It decreases strictly for $2<=t<=4$. The peak belongs to both intervals. On the first it is the last and highest point. On the second it is the first and highest point.
    ])[Find the longest intervals of strict increase and decrease on the gauge record. Where does C belong?]
  ]

  #block(breakable: false)[
    #activity([4.1])[Imagine replacing the part from B to C by a horizontal segment at height 1 followed by a straight rise from $(1,1)$ to C. Classify the behaviour from A to C. Give two times that rule out strict increase and list the longest intervals of strict increase.]
  ]

  #h3[What can a few readings establish?]

  Suppose you are given only the readings below. Cover the graph above if it is visible. Which features could you reconstruct with confidence?

  #align(center)[#data-table(columns:5,
    [Time (s)],[$-2$],[0],[2],[4],
    [Height (cm)],[0],[1],[4],[0],
  )]

  #block(breakable: false)[
    #example("4.2", title: "A hidden dip", solution: [
      Insert a reading of 0.5 cm at time 1 and join consecutive points with straight segments. The trace now falls between times 0 and 1. It still agrees with all four entries. A decrease at just one pair of times disproves non-decrease, whereas the four readings leave infinitely many intermediate times untested.
    ])[Could another trace through all four readings fall somewhere between times 0 and 2?]
  ]

  #block(breakable: false)[
    #activity([4.2])[A table gives $p(0)=4$, $p(1)=4$ and $p(2)=7$. Which of the four monotonicity conditions on the full interval from 0 to 2 can you rule out? Sketch one monotonic and one non-monotonic graph fitting the entries.]
  ]

  #h3[Comparing two arbitrary inputs]

  An algebraic rule lets us go beyond sampling. Start with $u<v$ and examine the sign of $f(v)-f(u)$. A positive difference means the later height is greater. Factoring often makes the sign visible.

  #block(breakable: false)[
    #example("4.3", title: "A proof on each side of a vertex", solution: [
      Subtract and factor the difference of squares,
      $ q(v)-q(u)=(v-2)^2-(u-2)^2=(v-u)(v+u-4). $
      The first factor is positive. If $2<=u<v$, then $u+v>4$, so the product is positive. If $u<v<=2$, then $u+v<4$, so the product is negative. The function decreases strictly up to 2 and increases strictly from 2 onwards.
    ])[Show algebraically where $q(x)=(x-2)^2$ increases and decreases.]
  ]

  #block(breakable: false)[
    #activity([4.3])[Use two arbitrary inputs to show that $r(x)=1/x$ decreases strictly on the positive inputs and also on the negative inputs. Does the same comparison hold across zero? Try $u=-1$ and $v=1$.]
  ]

  #h2[Symmetry and parity]

  Imagine folding a graph along the vertical axis. The point $(3,2)$ would land on $(-3,2)$. A half-turn about the origin would take it to $(-3,-2)$ instead. These two movements give us different ways of predicting an entire half of a graph from the other half.

  #block(breakable: false)[
    #definition("Even and odd functions")[
      First check that whenever $x$ belongs to the domain, $-x$ does too. On such a domain a function is *even* if $f(-x)=f(x)$ for every input. Its graph has reflection symmetry about the vertical axis. It is *odd* if $f(-x)=-f(x)$ for every input. Its graph has half-turn symmetry about the origin.
    ]
  ]

  #grid(columns:(1fr,1fr), gutter:2mm,
    graph((-2,2,1),(0,4,1),[$x$],[$y=x^2$],width:49mm,height:46mm,(path,dot,label)=>{
      path(range(-40,41).map(i => (i/20,(i/20)*(i/20))))
      dot(-1,1)
      dot(1,1)
    }),
    graph((-2,2,1),(-8,8,4),[$x$],[$y=x^3$],width:49mm,height:46mm,(path,dot,label)=>{
      path(range(-40,41).map(i => (i/20,(i/20)*(i/20)*(i/20))))
      dot(-1,-1)
      dot(1,1)
    }),
  )

  #block(breakable: false)[
    #example("4.4", title: "Using one point twice", solution: [
      For an even function the companion point is $(-3,2)$. For an odd function it is $(-3,-2)$. If an odd function is defined at zero, its rule gives $f(0)=-f(0)$. Adding $f(0)$ gives $2f(0)=0$, so its graph passes through the origin.
    ])[A graph contains $(3,2)$. Predict the point at input $-3$ under each symmetry. What must happen at zero for an odd function defined there?]
  ]

  #block(breakable: false)[
    #activity([4.4])[You know $f(2)=-5$ and $f(0)=3$. Could $f$ be odd? If it is even, find $f(-2)$. Give an example of an odd function whose domain excludes zero.]
  ]

  #h3[Testing a formula]

  Replace every occurrence of $x$ by $(-x)$ and simplify. Compare the result with the original expression and with its complete negative. A minus sign in front of a bracket changes every term inside it.

  #block(breakable: false)[
    #example("4.5", title: "Three possible outcomes", solution: [
      For $p$ we get $(-x)^4-3(-x)^2+2=x^4-3x^2+2$, so $p$ is even. For $q$ we get $-x^3+2x=-(x^3-2x)$, so $q$ is odd. For $r$, the values $r(1)=2$ and $r(-1)=0$ are neither equal nor opposite. This single pair rules out both symmetries.
    ])[Classify $p(x)=x^4-3x^2+2$, $q(x)=x^3-2x$ and $r(x)=x^2+x$ on the real numbers.]
  ]

  A graph can have another axis of symmetry. The parabola $(x-2)^2$ folds onto itself along $x=2$. For example, the inputs 1 and 3 lie equally far from 2 and give the same height. Its values at $-1$ and 1 are 9 and 1, so this symmetry does not make it even.

  #block(breakable: false)[
    #activity([4.5])[Classify $x/(1+x^2)$ on the real line, $x^2$ restricted to $0<=x<=3$, and the zero function on the real line. Can a function be both even and odd without being zero everywhere on its domain?]
  ]

  #h2[Graph translations]

  Return to the wave. One observer measures heights from a mark 2 cm below the original reference level. Every reading increases by 2 cm, while the time of each reading stays the same. In the diagrams that follow, the dashed trace is the original and the solid trace is the transformed graph.

  #compare((-2,4,1),(0,6,1),(x,y)=>(x,y+2))

  #block(breakable: false)[
    #definition("Vertical translation")[
      For $g(x)=f(x)+k$, each point $(u,v)$ moves to $(u,v+k)$. Positive $k$ moves the graph up and negative $k$ moves it down. The domain stays the same and every value in the range is shifted by $k$.
    ]
  ]

  #block(breakable: false)[
    #example("4.6", title: "Changing the reference mark", solution: [
      The point $(2,4)$ becomes $(2,6)$. The old zeros at $-2$ and 4 now have height 2. All original heights lay between 0 and 4, so the new range is $2<=y<=6$. There are no zeros.
    ])[Find the peak and zeros of the trace measured from the lower mark.]
  ]

  #block(breakable: false)[
    #activity([4.6])[Sketch $g(x)=f(x)-1$ for the original wave. Give the new range and find the two zeros. On the falling segment the original height drops 2 cm per second.]
  ]

  #h3[Why does a delay use a minus sign?]

  Look at the clock when the second gauge reaches its peak. It reads 5 seconds. Which entry should we retrieve from the first record? We want the old reading at 2. The instruction is to subtract 3 from the new time. The same reasoning applies at every point of the trace.

  #compare((-2,7,1),(0,5,1),(x,y)=>(x+3,y))

  #block(breakable: false)[
    #definition("Horizontal translation")[
      For $g(x)=f(x-h)$, the original input $u$ is reached when $x-h=u$. Solving gives $x=u+h$. Thus $(u,v)$ moves to $(u+h,v)$. Each input in the domain shifts by $h$ and the range stays the same.
    ]
  ]

  #block(breakable: false)[
    #example("4.7", title: "Checking the sign at the peak", solution: [
      With $g(t)=f(t-3)$ we obtain $g(5)=f(2)=4$. The recording begins at $-2+3=1$ and ends at $4+3=7$. The alternative $f(t+3)$ would peak when $t+3=2$, at time $-1$. It describes an earlier wave.
    ])[Choose the correct rule for the delayed gauge and find its recording interval.]
  ]

  #block(breakable: false)[
    #activity([4.7])[A third gauge records the wave two seconds earlier and reads 1 cm higher throughout. Write its rule in terms of $f$. Map all four points and give the new domain and range.]
  ]

  #block(breakable: false)[
    #example("4.8", title: "A translated square root", solution: [
      The point $(0,0)$ moves to $(3,-2)$. The new formula is $g(x)=sqrt(x-3)-2$. It requires $x>=3$ and gives $y>=-2$. Setting $g(x)=0$ yields $sqrt(x-3)=2$, so $x=7$. This agrees with moving the original point $(4,2)$ to $(7,0)$.
    ])[Move $y=sqrt(x)$ three units right and two down. Find the new endpoint, domain, range and zero.]
  ]

  #block(breakable: false)[
    #activity([4.8])[Move $y=1/x$ four units left and three up. Write the rule and give both asymptotes. Check your answer by tracking $(1,1)$.]
  ]

  #h2[Scaling and reflections]

  Suppose the second gauge has been set to double every reading. A small ripple and a large wave will now move by different amounts on the graph. In particular, zero stays at zero. Compare this with adding 2 to every reading.

  #compare((-2,4,1),(0,8,2),(x,y)=>(x,2*y))

  #block(breakable: false)[
    #definition("Vertical scaling")[
      For $g(x)=a f(x)$, the point $(u,v)$ becomes $(u,a v)$. When $a>1$ the vertical distances from the horizontal axis grow by the factor $a$. When $0<a<1$ they shrink. A negative factor also reflects the graph across the horizontal axis.
    ]
  ]

  #block(breakable: false)[
    #example("4.9", title: "Distinguishing addition from multiplication", solution: [
      At B the old height is 1, so the two proposed readings are 2 and 3. At C the height is 4, so the readings are 8 and 6. For the two rules to agree we need $2f(x)=f(x)+2$, or $f(x)=2$. A single reading at this height could conceal the calibration error.
    ])[Compare $2f(x)$ and $f(x)+2$ at B and C. At what original height would both changes give the same reading?]
  ]

  #block(breakable: false)[
    #activity([4.9])[Sketch $y=-f(x)/2$. Locate its minimum, give its range and identify the points that stay fixed. What would a multiplier of zero do instead?]
  ]

  #h3[Playing a recording at twice the speed]

  At playback time 1 a player running at double speed has reached time 2 in the original recording. At time 2 it has reached the end at 4. Time zero is the shared reference point. Even the part recorded before zero takes half as long to play.

  #compare((-2,4,1),(0,5,1),(x,y)=>(x/2,y))

  #block(breakable: false)[
    #definition("Horizontal scaling")[
      For $g(x)=f(b x)$, with $b!=0$, solve $b x=u$ to find the new position of the old point $(u,v)$. The point moves to $(u/b,v)$. Horizontal distances from the vertical axis are multiplied by $1/abs(b)$. A negative $b$ also reflects the graph across the vertical axis.
    ]
  ]

  #block(breakable: false)[
    #example("4.10", title: "How wide is the new trace?", solution: [
      For $f(2x)$ the endpoints move to $-1$ and 2. The duration is 3 seconds. The peak moves to $(1,4)$. For $f(x/2)$ we solve $x/2=u$, giving $x=2u$. The endpoints move to $-4$ and 8. The duration is 12 seconds and the peak is at $(4,4)$.
    ])[Compare the durations and peaks of $f(2x)$ and $f(x/2)$.]
  ]

  #block(breakable: false)[
    #activity([4.10])[The recording is played three times as slowly, keeping time zero fixed. Write the rule, locate the peak and give the full recording interval. Check the time corresponding to the original input $-1$.]
  ]

  #h3[Which axis is the mirror?]

  The name of the mirror tells you which points stay fixed. Across the vertical axis, every point with $x=0$ stays where it is. Across the horizontal axis, every point with $y=0$ stays where it is. The following two panels use the same original trace.

  #grid(columns:(1fr,1fr),gutter:2mm,
    graph((-4,4,2),(0,5,1),[$x$],[$y=f(-x)$],width:49mm,height:48mm,(path,dot,label)=>{
      for (p,q) in trace.slice(0,-1).zip(trace.slice(1)) { path((p,q),dashed:true) }
      path(trace.map(p => (-p.first(),p.last())))
      dot(-2,4)
    }),
    graph((-2,4,1),(-4,4,2),[$x$],[$y=-f(x)$],width:49mm,height:48mm,(path,dot,label)=>{
      for (p,q) in trace.slice(0,-1).zip(trace.slice(1)) { path((p,q),dashed:true) }
      path(trace.map(p => (p.first(),-p.last())))
      dot(2,-4)
    }),
  )

  #block(breakable: false)[
    #example("4.11", title: "Reversing and rescaling a trace", solution: [
      Solve $-2x=u$ for the new horizontal coordinate and multiply the old height by $-3$. Thus $(u,v)$ becomes $(-u/2,-3v)$. The peak $(2,4)$ becomes a trough at $(-1,-12)$. The old right endpoint at 4 becomes the new left endpoint at $-2$. The old left endpoint at $-2$ moves to 1.
    ])[Describe $g(x)=-3f(-2x)$ and find its domain and lowest point.]
  ]

  #block(breakable: false)[
    #activity([4.11])[Starting with the original wave, draw $y=-f(-x)$. List the vertices from left to right. What single movement carries the old graph onto the new one? For which parity would the graph stay unchanged?]
  ]

  #h2[Combining transformations]

  Two technicians agree that a trace needs a vertical stretch by a factor of 2 and an upward shift of 3. One adds 3 first. The other doubles first. Before simplifying either expression, try a point at height zero. Where does it end up?

  #block(breakable: false)[
    #example("4.12", title: "Does the order matter?", solution: [
      Adding first gives $2(f(x)+3)=2f(x)+6$. Doubling first gives $2f(x)+3$. At a zero the new heights are 6 and 3 respectively. The first technician has doubled the correction as well as the reading. To achieve the second result by shifting first, add 1.5 and then double.
    ])[Write both technicians’ rules. Can a different initial shift make the first procedure give the second result?]
  ]

  #block(breakable: false)[
    #activity([4.12])[Take the original peak $(2,4)$. Move the graph right by 3 and then double all horizontal coordinates. Now do these operations in reverse order. Give both peak positions and write both functions.]
  ]

  #h3[One rule for tracking a point]

  Suppose the original graph contains $(u,v)$, so $f(u)=v$. In a transformed formula look for the argument supplied to $f$. Make it equal to $u$. Once you have recovered the old value $v$, apply the remaining instructions to the height.

  #block(breakable: false)[
    #definition("Combined transformation")[
      For $g(x)=a f(b(x-h))+k$ with $a!=0$ and $b!=0$, solve $b(x-h)=u$. The point rule is
      $ (u,v) arrow.r (h+u/b, k+a v). $
      Scale and, where necessary, reflect about the axes first. Then translate by $h$ horizontally and by $k$ vertically.
    ]
  ]

  #block(breakable: false)[
    #example("4.13", title: "Rebuilding a graph from four points", solution: [
      The old input is $u=2(x-1)$, so $x=1+u/2$. The new height is $3-v$. For example, C moves from $(2,4)$ to $(2,-1)$. Applying both rules gives the table below.
      #align(center)[#data-table(columns:5,
        [Old point],[$(-2,0)$],[$(0,1)$],[$(2,4)$],[$(4,0)$],
        [New point],[$(0,3)$],[$(1,2)$],[$(2,-1)$],[$(3,3)$],
      )]
      The domain is $0<=x<=3$ and the range is $-1<=y<=3$. Straight segments remain straight under these operations, so joining the four new points completes the graph.
    ])[Construct $g(x)=3-f(2(x-1))$ from the gauge trace. Find its domain and range.]
  ]

  #compare((-2,4,1),(-2,5,1),(x,y)=>(1+x/2,3-y),height:57mm)

  Check the new right endpoint directly. At $x=3$ the argument is $2(3-1)=4$, so $g(3)=3-f(4)=3$. This check uses the original function, independently of the drawing.

  #block(breakable: false)[
    #activity([4.13])[Map the four original points under $H(x)=2f(4-2x)-1$. List them in increasing order of the new input. Find the domain and range, then verify the peak by direct substitution.]
  ]

  #h3[Working backwards from a graph]

  A trace has been rescaled and shifted. The operator has lost the settings, but you have both graphs. Look for features that can be matched reliably. The two endpoints tell you the width. The peak tells you which way the trace runs. A second height lets you separate a vertical scale factor from a shift.

  #compare((-2,9,1),(-1,5,1),(x,y)=>(2*x+1,y/2+2),height:53mm)

  #block(breakable: false)[
    #example("4.14", title: "Recovering the settings", solution: [
      The old endpoints $-2$ and 4 have become $-3$ and 9. The width doubles from 6 to 12. The old input 0 moves to 1, so the new horizontal coordinate is $1+2u$. Solving for $u$ gives $(x-1)/2$.
  
      The original height 0 becomes 2. The peak rises from the new baseline 2 to 4, a height difference of 2 compared with the original 4. Thus the height multiplier is $1/2$. Together these give
      $ g(x)=1/2 f((x-1)/2)+2. $
      As a check, $g(5)=1/2 f(2)+2=4$, as shown.
    ])[The solid trace preserves the left-to-right order of the marked points. Recover a formula for it in terms of the dashed trace.]
  ]

  #block(breakable: false)[
    #activity([4.14])[Another trace preserves the same order. Its endpoints are $(0,1)$ and $(3,1)$ and its peak is $(2,9)$. Recover the formula and predict the image of B. Explain how the peak checks both scale factors.]
  ]

  #h3[Can two descriptions give the same graph?]

  With a familiar base function, algebra may allow different sequences of transformations to produce exactly the same graph. The marked points can travel along different paths even when the final sets of points coincide.

  #block(breakable: false)[
    #example("4.15", title: "Two ways to narrow a parabola", solution: [
      For $f(x)=x^2$, horizontal compression gives $f(2x)=(2x)^2=4x^2$. Vertical stretching gives $4f(x)=4x^2$. Both domains are the whole real line. The original point $(1,1)$ goes to $(1/2,1)$ in the first construction and $(1,4)$ in the second. Both new points lie on the same parabola.
    ])[Compare $f(2x)$ and $4f(x)$ for the square function. Track $(1,1)$ in each construction.]
  ]

  #block(breakable: false)[
    #activity([4.15])[For $f(x)=abs(x)$ find a positive $a$ such that $f(-3(x-2))=a f(x-2)$ for all real inputs. Repeat for $f(x)=x^3$, allowing a negative multiplier. Why does the sign matter in only one case?]
  ]

  #h2(numbered: false)[Summary of Section 4]

  To test monotonicity, compare two arbitrary inputs in the proposed interval. A single counterexample can disprove a claim. For parity, first check the domain, then compare $f(-x)$ with $f(x)$ and $-f(x)$.

  #align(center)[#data-table(columns:(1fr,1fr,1.4fr),
    [New rule], [Image of $(u,v)$], [Effect],
    [$f(x)+k$], [$(u,v+k)$], [Shift vertically],
    [$f(x-h)$], [$(u+h,v)$], [Shift horizontally],
    [$a f(x)$], [$(u,a v)$], [Scale heights],
    [$f(b x)$], [$(u/b,v)$], [Scale widths by $1/abs(b)$],
    [$-f(x)$], [$(u,-v)$], [Reflect across the $x$-axis],
    [$f(-x)$], [$(-u,v)$], [Reflect across the $y$-axis],
  )]

  For a combined transformation, set the new argument equal to the old input and solve. Apply the outside operations to the old height. Check an endpoint and a turning point in the resulting formula. If the horizontal factor is negative, remember to read the transformed points in reverse order.

  #h2(numbered: false)[Exercises for Section 4]

  #block(breakable: false)[
    #prompt([4.1])[A graph joins $(-4,3)$, $(-2,1)$, $(0,1)$, $(2,5)$ and $(5,2)$ by straight segments. Give the longest intervals of strict increase, strict decrease, non-increase and non-decrease. Where is it constant?]
  ]

  #block(breakable: false)[
    #prompt([4.2])[For $q(x)=6x-x^2$ factor $q(v)-q(u)$. Use its sign to prove the intervals of strict increase and decrease. Check your answer by writing the function in vertex form.]
  ]

  #block(breakable: false)[
    #prompt([4.3])[Classify each rule on its natural real domain as even, odd, both or neither. Justify your answers.
      + $p(x)=x^2/(1+x^4)$
      + $q(x)=x-1/x$
      + $r(x)=sqrt(x+1)$
      + $s(x)=(x+1)^2-2x-1$]
  ]

  #block(breakable: false)[
    #prompt([4.4])[A graph of $y=sqrt(x)$ is reflected across the horizontal axis, stretched vertically by 3, shifted two units left and raised by 6. Write the rule. Mark the endpoint and both axis intercepts. Give the domain and range.]
  ]

  #block(breakable: false)[
    #prompt([4.5])[The graph of $p$ joins $(-1,2)$, $(1,-2)$ and $(4,1)$ by straight segments. Sketch $y=-2p(3-x)+1$. Give the domain, range and all zeros. Verify one zero directly using the original segments.]
  ]

  #block(breakable: false)[
    #prompt([4.6])[Starting with $f$, compare a shift left by 4 followed by reflection across the vertical axis with the same operations in reverse order. Write the two rules. Track $(2,5)$ in both cases and decide which shift after reflection reproduces the first outcome.]
  ]

  #block(breakable: false)[
    #prompt([4.7])[A parabola has vertex $(3,-2)$ and passes through $(5,10)$. Recover $a$ in $a(x-3)^2-2$ and find the zeros. Give a second construction using horizontal scaling of $f(x)=x^2$ in place of vertical scaling.]
  ]

  #block(breakable: false)[
    #prompt([4.8])[The original wave has vertices $(-2,0)$, $(0,1)$, $(2,4)$ and $(4,0)$. A second trace has vertices $(-1,2)$, $(3,-6)$, $(7,0)$ and $(11,2)$ in that order. The operator reversed time. Recover $a,b,h,k$ in $g(x)=a f(b(x-h))+k$. Check both interior points.]
  ]
]
