#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": rational, polynomial, exponential, sampling

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Systematic Analysis of Functions]
  #h2[Preliminary function analysis]

  A graphing program draws a steep line through the horizontal axis close to $x=1$. Is there a root there? Before trusting the picture, look at the function that produced it.
  $ f(x)=x^3/(x^2-1). $
  We will build its graph in stages. Leave space for three separate pieces on a sheet of paper. After each calculation, add only the features that the calculation justifies.

  #example("3.1",title:"Where can the graph go?",solution:[
    The denominator $(x-1)(x+1)$ vanishes at $-1$ and 1. The domain consists of the intervals
    $ (-infinity,-1), quad (-1,1), quad (1,infinity). $
    A zero requires $x^3=0$ and a non-zero denominator. Only zero works, and $f(0)=0$. Thus the origin is the only intercept on either axis. A crossing near 1 would contradict the formula.
  ])[Find the domain of $f$ and every intercept.]

  #activity([3.1])[For $g(x)=(x^2-x)/(x-1)$, find the domain, simplify the expression on that domain and list the intercepts. Which point would you add by mistake if you drew the simplified formula on all of $RR$?]

  #panel([First marks on the page])[
    Draw the axes and mark the origin. Place light vertical guides at the excluded inputs. Leave their status open until you have checked the limits. A missing input can give a hole, a vertical asymptote or another kind of break.
  ]

  #pagebreak(weak:true)
  #h3[Symmetry and repetition]

  A symmetry can cut the work in half. First check that the domain is unchanged when $x$ is replaced by $-x$. Then compare the two outputs.

  #definition("Even, odd and periodic functions")[
    A function is *even* if $f(-x)=f(x)$ and *odd* if $f(-x)=-f(x)$ on a domain symmetric about zero. The graphs have mirror symmetry about the vertical axis and half-turn symmetry about the origin, respectively.

    A positive number $T$ is a *period* if shifting the domain by $T$ leaves it unchanged and $f(x+T)=f(x)$ throughout the domain. The least positive period, when it exists, is the *fundamental period*.
  ]

  #example("3.2",title:"Saving half the work",solution:[
    Both excluded inputs occur as a pair. Replacing $x$ by $-x$ negates the numerator and leaves the denominator unchanged. Hence $f$ is odd. For instance, $f(2)=8/3$ gives $f(-2)=-8/3$. A positive period would repeat the zero at the origin at $T$, contradicting the unique zero found above.
  ])[Which symmetry does $f(x)=x^3/(x^2-1)$ have? Can the graph be periodic?]

  #activity([3.2])[Use $sin^2 x=(1-cos(2x))/2$ to show that $sin^2 x$ is even and has period $pi$. Use its zeros to show that no smaller positive period works. Which part of the graph suffices to reconstruct the rest by reflection and translation?]

  For our rational function it is enough to analyse positive inputs and rotate the result through half a turn. We will occasionally check the negative side directly to catch sign errors.

  #pagebreak(weak:true)
  #h2[Asymptotic behaviour]

  At a missing input, study each available side separately. A non-zero numerator divided by a quantity close to zero can produce outputs of very different signs on the two sides.

  #example("3.3",title:"Approaching the two gaps",solution:[
    Near 1, write $f(x)=(x^3/(x+1)) dot 1/(x-1)$. The first factor tends to $1/2$. Near $-1$, write $f(x)=(x^3/(x-1)) dot 1/(x+1)$. Again the first factor tends to $1/2$. Thus each sign is determined by the small denominator.
    #align(center,table(columns:5,align:center,inset:5pt,stroke:none,
      fill:(i,j)=>if j==0 {rgb("#E8F1FA")},
      [Approach],[$-1^-$],[$-1^+$],[$1^-$],[$1^+$],
      [Limit],[$-infinity$],[$+infinity$],[$-infinity$],[$+infinity$]))
    Both vertical guides are asymptotes. The middle piece comes down from arbitrarily large positive heights on the left and reaches arbitrarily large negative heights on the right.
  ])[Determine all four one-sided limits at the excluded inputs of $f$.]

  #activity([3.3])[Compare $1/(x-1)^2$, $(x^2-1)/(x-1)$ and $sqrt(x-1)$ at 1. Give every available one-sided limit and decide what to draw in each case.]

  #panel([A boundary checklist])[
    An infinite limit on just one side is enough for a vertical asymptote. A common finite limit at an excluded interior input gives a hole. At an included endpoint, plot the actual value and check the available one-sided limit.
  ]

  #pagebreak(weak:true)
  #h3[Lines that the graph approaches]

  A line $Y=m x+b$ is an asymptote at one end of the domain if the vertical difference $f(x)-(m x+b)$ tends to zero as $x$ tends to the corresponding infinity. The line is horizontal for $m=0$ and oblique for $m!=0$. Check the two ends independently.

  #example("3.4",title:"Finding the line and the side of approach",solution:[
    Divide the numerator by the denominator to obtain
    $ f(x)=x+x/(x^2-1). $
    The remainder term equals $(1/x)/(1-1/x^2)$ for $x!=0$ and tends to zero at both ends. The oblique asymptote is $Y=x$. For $x>1$ the remainder is positive, so the right branch lies above the line. For $x< -1$ it is negative, so the left branch lies below it.
  ])[Find a straight line approached by the outer branches of $f$. Decide on which side of the line each lies.]

  #activity([3.4])[Find the horizontal asymptote of $g(x)=(2x^2+x)/(x^2+1)$. Subtract the asymptote from $g(x)$ and determine whether the graph crosses it. From which side does the graph approach it at each end?]

  #h3[Why the leading term is only a start]

  The ratio $f(x)/x -> 1$ suggests a slope of 1, but it does not determine the intercept. For example, $(x+3)/x -> 1$ too. For an oblique asymptote the two limits to check, when finite, are
  $ m=lim_(x -> infinity) f(x)/x, quad b=lim_(x -> infinity) (f(x)-m x). $
  These follow by writing $f(x)=m x+b+r(x)$ with $r(x) -> 0$. The same argument works at negative infinity.

  #pagebreak(weak:true)
  #h2[First-derivative analysis]

  The outer branch on the right comes down from positive infinity and eventually follows a rising line. Where does it turn? Start with the quotient rule and factor before deciding the sign.
  $ f'(x)&=(3x^2(x^2-1)-2x dot x^3)/(x^2-1)^2 \
          &=(x^2(x^2-3))/(x^2-1)^2. $

  #example("3.5",title:"Separating critical numbers from gaps",solution:[
    The numerator vanishes at $-sqrt(3),0,sqrt(3)$. All three belong to the domain. The denominator vanishes at $-1$ and 1, both outside the domain. They split the sign table but contribute no points to the graph.

    Away from these five inputs, both $x^2$ and $(x^2-1)^2$ are positive. The sign is therefore the sign of $x^2-3$.
  ])[Which numbers must be marked in the sign table? Which are critical numbers?]

  #align(center,table(columns:4,stroke:none,align:center,inset:4pt,
    fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
    [Interval],[$x^2-3$],[$f'$],[Graph],
    [$(-infinity,-sqrt(3))$],[$+$],[$+$],[Rises],
    [$(-sqrt(3),-1)$],[$-$],[$-$],[Falls],
    [$(-1,0)$],[$-$],[$-$],[Falls],
    [$(0,1)$],[$-$],[$-$],[Falls],
    [$(1,sqrt(3))$],[$-$],[$-$],[Falls],
    [$(sqrt(3),infinity)$],[$+$],[$+$],[Rises]))

  #activity([3.5])[Explain why the two falling stretches meeting at zero can be combined into a single interval of strict decrease. Why can the falling stretches on either side of 1 not be joined in the same way?]

  #pagebreak(weak:true)
  #h3[Placing the turning points]

  Give each stationary point a height before sketching. In a rational function the denominator can change the sign or scale of the height substantially. A point at the wrong height can put an entire branch on the wrong side of an asymptote.

  #example("3.6",title:"Two turns and a stationary crossing",solution:[
    At $sqrt(3)$ the derivative changes from negative to positive. The height is
    $ f(sqrt(3))=(3sqrt(3))/(3-1)=3sqrt(3)/2 approx 2.598. $
    Thus the right branch has a local minimum. By odd symmetry the left branch has a local maximum at $(-sqrt(3),-3sqrt(3)/2)$. The derivative is negative on both sides of zero, so the origin is stationary but has no local extremum.
  ])[Classify the three stationary points of $f$ and find their coordinates.]

  #activity([3.6])[Find the range of each of the three branches of $f$. How many distinct solutions does $f(x)=3$ have? Give a reason for each intersection without solving a cubic equation.]

  #panel([A check against the asymptote])[
    At the right minimum the height above the line $Y=x$ is $3sqrt(3)/2-sqrt(3)=sqrt(3)/2>0$. The entire right branch must remain above that line, even at its lowest point.
  ]

  The central branch takes every real value by continuity and its two infinite limits. Consequently neither turning point is an absolute extremum on the full domain.

  #pagebreak(weak:true)
  #h2[Second-derivative analysis]

  How does each branch bend? The decomposition used to find the asymptote also simplifies the next differentiation. From $f(x)=x+x/(x^2-1)$ we have
  $ f'(x)=1-(x^2+1)(x^2-1)^(-2). $
  Differentiate the product and collect the terms over the same denominator.
  $ f''(x)&=-2x(x^2-1)^(-2)+4x(x^2+1)(x^2-1)^(-3) \
            &=(2x(x^2+3))/(x^2-1)^3. $

  #example("3.7",title:"Which sign changes give inflections?",solution:[
    The factor $x^2+3$ stays positive. The cube in the denominator has the sign of $x^2-1$.
    #align(center,table(columns:4,stroke:none,align:center,inset:4pt,
      fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
      [Interval],[$f''$],[Slope],[Concavity],
      [$(-infinity,-1)$],[$-$],[Decreases],[Down],
      [$(-1,0)$],[$+$],[Increases],[Up],
      [$(0,1)$],[$-$],[Decreases],[Down],
      [$(1,infinity)$],[$+$],[Increases],[Up]))
    Only the origin belongs to the graph among the three separating inputs. The curve is continuous there and changes bend. As $f'(0)=0$, it is a stationary inflection.
  ])[Find every interval of concavity and every inflection point of $f$.]

  #activity([3.7])[At each of $-sqrt(3)$ and $sqrt(3)$ evaluate $f''$ exactly. Compare the second derivative test with the classifications obtained from $f'$. What does that test alone say at zero?]

  #pagebreak(weak:true)
  #h3[Reading the graph of the derivative]

  A horizontal tangent to $f$ appears as a zero of $f'$. A change from increasing slopes to decreasing slopes appears as a local maximum of $f'$. These statements concern different graphs. They may refer to the same input but usually describe different heights.

  #example("3.8",title:"Predicting a second graph",solution:[
    On $(-1,0)$ we found $f''>0$, so $f'$ increases. On $(0,1)$ we found $f''<0$, so $f'$ decreases. Its highest value on this branch is $f'(0)=0$. From
    $ f'(x)=1-(x^2+1)/(x^2-1)^2 $
    the slope tends to $-infinity$ at both ends. The graph of $f'$ touches the horizontal axis at zero from below. The graph of $f$ crosses its own horizontal tangent there.
  ])[Describe the graph of $f'$ between the two vertical asymptotes. How does it meet the horizontal axis?]

  #activity([3.8])[Predict the graph of $f'$ for $x>1$. Give its limiting values as $x -> 1^+$ and $x -> infinity$, its direction of change and its zero. Explain why an oblique asymptote of slope 1 is consistent with these results.]

  #panel([A useful warning about limits])[
    We checked the limit of $f'$ using its formula. Knowing an asymptote of $f$ alone does not always determine a limiting slope. For $x>0$ the function $w(x)=x+sin(x^2)/x$ approaches the line $Y=x$, yet
    $ w'(x)=1+2cos(x^2)-sin(x^2)/x^2. $
    At $x=sqrt(2pi n)$ this is 3, while at $x=sqrt((2n+1)pi)$ it is $-1$ for positive integers $n$. Both sequences go to infinity.
  ]

  #pagebreak(weak:true)
  #h2[Complete curve sketching]

  Begin with the axes, excluded inputs and asymptotes. Next place the known points and mark their tangent directions. Draw each continuous piece separately, respecting both the sign of the slope and the way it changes.

  #example("3.9",title:"Putting the three pieces together",solution:[
    Draw $x=plus.minus 1$ and $Y=x$ as dashed guides. The right branch falls to $(sqrt(3),3sqrt(3)/2)$, then rises towards the oblique line from above. It bends upwards throughout. Rotate this piece about the origin to obtain the left branch.

    Between the vertical lines draw one decreasing curve from positive infinity to negative infinity. Flatten the curve at zero and change its bend there.
  ])[Sketch $f(x)=x^3/(x^2-1)$ from the preceding tables.]

  #rational
  #align(center,text(size:9pt)[The three marked points have horizontal tangents.])

  #activity([3.9])[Compare the sketch with the graph of $-f(x)$. Give the new oblique asymptote and the type and coordinates of the turning point on the right. What remains unchanged at the origin?]

  #pagebreak(weak:true)
  #h3[Polynomial curves]

  A polynomial is smooth throughout the real line. The leading term controls the two tails, while lower powers can create several turns in a small interval.

  #example("3.10",title:"How does a double root appear?",solution:[
    The function is even and tends to positive infinity at both ends. Factoring as $x^2(x^2-2)$ gives zeros $0,plus.minus sqrt(2)$. The graph stays below the axis on both sides of zero nearby.
    $ P'(x)=4x(x^2-1), quad P''(x)=12x^2-4. $
    On the positive side it falls to $(1,-1)$ then rises. Reflecting gives another minimum at $(-1,-1)$ and a local maximum at zero. Concavity is down between $-1/sqrt(3)$ and $1/sqrt(3)$ and up outside. Both inflection points have height $-5/9$.
  ])[Sketch $P(x)=x^4-2x^2$. Distinguish crossings from contact at the intercepts.]

  #polynomial

  #activity([3.10])[Move the graph up by one unit. Factor the new polynomial and locate its intercepts. Which stationary points now lie on the axis? How have the inflection points moved?]

  #pagebreak(weak:true)
  #h3[When a factor controls the tails]

  In a product containing an exponential, separate the sign of the exponential from its size. The factor $e^(-x)$ is positive everywhere, but it makes the two ends of the graph behave very differently.

  #example("3.11",title:"A peak followed by a long tail",solution:[
    The domain is $RR$ and the only zero is 0. As $x -> -infinity$, the negative factor $x$ and growing exponential give $-infinity$. As $x -> infinity$, exponential growth dominates $x$, so $x/e^x -> 0$ from above.
    $ T'(x)=(1-x)e^(-x), quad T''(x)=(x-2)e^(-x). $
    The graph rises to $(1,1/e)$ and then falls. It bends down until $(2,2e^(-2))$ and up afterwards. Its slope at zero is 1. The positive tail approaches the horizontal axis without meeting it again.
  ])[Sketch $T(x)=x e^(-x)$ on the full real line.]

  #exponential

  #activity([3.11])[A similar signal is $S(x)=x e^(-2x)$. Write it in terms of $T(2x)$. Use this relation to predict its maximum and inflection point, then verify both by differentiation.]

  #pagebreak(weak:true)
  #h3[Checking a computer-generated picture]

  A plotting routine may sample a function at equally spaced inputs and connect consecutive finite outputs by straight segments. If a gap lies between two samples, neither output need signal any problem.

  #example("3.12",title:"The crossing that never happened",solution:[
    At $x=0.88$ the numerator is positive and the denominator is negative. At $x=1.12$ both are positive. The straight segment joining the sampled points crosses the horizontal axis, yet the only zero of $f$ is 0. The interval contains $x=1$, where continuity fails. The Intermediate Value Theorem cannot be applied across this gap.
  ])[A plot connects $f(0.88)$ to $f(1.12)$. Explain the extra apparent root.]

  #sampling
  #align(center,text(size:9pt)[Horizontal coordinate $u=x-1$. Left · Joined samples. Right · Separate branches.])

  #activity([3.12])[A plot of $(x^2-1)/(x-1)$ looks like an unbroken line. Identify the missing point. Describe how to show it accurately and explain why a denser sample may still conceal it.]

  #panel([A quick audit])[
    Split the domain at known breaks. Compare the plot with exact zeros and turning points. Change the viewing window to inspect tails and narrow features. Check apparent crossings against the formula before accepting them.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  #panel([Building and checking a sketch])[
    + Record the domain, intercepts, symmetry and any period.
    + Take one-sided limits at boundaries. For a proposed line, check that the difference tends to zero at the relevant end.
    + Use $f'$ for intervals of change and turning points. Use $f''$ for changes in slope. Check continuity before marking inflections.
    + Trace each branch separately. Compare any numerical plot with the features already established.
  ]

  #h2(numbered:false)[Exercises for Section 3]

  #prompt([3.1])[Find the domain, intercepts, symmetry and holes of $(x^3-x)/(x^2-1)$. Which line describes the remaining graph?]

  #prompt([3.2])[Find the fundamental period and zeros of $1+cos(2x)$. Sketch one period and identify its maximum and minimum.]

  #prompt([3.3])[Find the vertical and oblique asymptotes of $(x^2+1)/(x-1)$. Give both one-sided limits at 1 and the side of approach to the line at each end.]

  #prompt([3.4])[For $f(x)=x^3/(x^2-1)$, determine the number of distinct solutions of $f(x)=k$ for each real $k$. Include the two turning heights.]

  #prompt([3.5])[Sketch $x^3-3x^2$. Locate the intercepts, local extrema and inflection point. Indicate the intervals of increase and concavity.]

  #prompt([3.6])[Sketch $1/(1+x^2)$. Find the asymptote, maximum, inflection points and range.]

  #prompt([3.7])[Sketch $ln(x)/x$ on its domain. Find the limits at both ends, the maximum and the inflection point.]

  #prompt([3.8])[A function has $g'(x)=x^2-4$ on $RR$ and $g(0)=1$. Find the extrema and inflection point of $g$. Recover its formula by comparing derivatives.]

  #prompt([3.9])[Sketch $sqrt(4-x^2)$, including endpoint tangents. Explain why solving $f'(x)=0$ alone misses the absolute minima.]

  #prompt([3.10])[A plot of $1/(x-0.01)$ joins samples at 0 and 0.02. Find the apparent zero of that segment. Give two independent reasons to reject it.]
]
